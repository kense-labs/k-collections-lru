# 有限域契约验证

- 实现提交 `694b4a6aa657911a9406c31f13bc6c57b5a40122`，工具 `k v0.8.5 (runtime 05df1a2ae2ee)`
- [端到端程序](../tests/e2e.k) 通过。验证范围为有界最近最少使用(LRU)缓存，按单调访问序号追踪活跃度，淘汰时精确移除最久未访问项并更新计数。
- [独立判据及枚举](model.k) 生成 11 个观察值，期望为真的有 9 个，为假的有 2 个。
- 输入边界为缓存条数 0..4 及不同访问顺序下执行淘汰，核对空表拒绝、淘汰键为最小访问戳与剩余条目完整。
- 契约文件 SHA-256 为 `ce83856031b6112f4a7d12ab86e3adcb3b68c3075879e8084328e882e44b36e5`。

## 结果

```text
states: 21 generated, 11 distinct, 0 left on queue, depth 2
actions (times enabled): Done=10 Evaluate=10
VERDICT: PASS
states: 23 generated, 12 distinct, 0 left on queue, depth 2
actions (times enabled): Done=11 Evaluate=11
VERDICT: PASS
```

TLC 穷举前 N−1 和全部 N 个观察值。每个编号由 K 测试程序的循环确定。每行包含编号、独立预期、实际判定与后置条件。模型校验判定相符且后置条件成立。检查对象是实际 K 代码在有限域内的结果表，不覆盖未枚举输入、真实并发交错、编译器正确性或外部服务行为。

## 反例

在临时副本把 `if c.count == 0 { return 2; }` 改为 `if c.count <= 1 { return 2; }` 后，第 2 号观察值出现反例。预期 1，实际 0，后置条件 0。模型中反转 Observed 判断也触发 ContractHolds 违规。原始源码未被更改。

## 复核

运行 `k run tests/e2e.k` 和 `k run verification/model.k`。正式复核使用 kense 主仓库的 [验证脚本](https://github.com/kense-labs/kense/blob/main/ecosystem/verify.py) 和 dmoka/skills 的 model-check-design 工具。
