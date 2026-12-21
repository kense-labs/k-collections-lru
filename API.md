# 最近使用缓存接口草案

建议导入名为 `collections_lru`。以下为讨论用伪签名，未承诺 K ABI。

```text
put_item(c: LruCache&, key: i64, val: i64) -> i64
get_item(c: LruCache&, key: i64, out_val: i64&) -> i64
peek_item(c: LruCache&, key: i64, out_val: i64&) -> i64
contains_key(c: LruCache&, key: i64) -> bool
remove_item(c: LruCache&, key: i64) -> i64
evict_oldest(c: LruCache&, evicted: LruEntry&) -> i64
clear(c: LruCache&)
len(c: LruCache&) -> i64
is_empty(c: LruCache&) -> bool
lru_diagnostic(rc: i64) -> const u8[:]
```

| 契约 | 含义 |
| --- | --- |
| 输入 | 元素序列与操作，首个夹具使用「为最近使用缓存构造最小有效元素序列与操作，调用 evict_oldest。对照组覆盖空集、重复键与相同哈希」 |
| 成功 | 返回查询结果和容器状态，可按[验收用例](ACCEPTANCE.md)复核 |
| 失败 | 保留错误分类和出错上下文。非法操作不得破坏已有元素 |
| 生命周期 | 调用方持有输入。跨调用保存的数据须显式复制或转移所有权 |
