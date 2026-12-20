# k-collections-lru

K0095 · 最近使用缓存 · **v0.1.1** · K `>=0.8.5` · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

有界最近最少使用(LRU)缓存，按单调访问序号追踪活跃度，淘汰时精确移除最久未访问项并更新计数。

## 架构与安装

根门面 [`collections_lru.k`](collections_lru.k) 暴露公开类型与 API，核心实现隔离在 [`internal/`](internal/) 目录。

在消费项目运行以下命令安装并锁定兼容版本，随后在源码中 `import collections_lru;`：

```sh
k add kense-labs/k-collections-lru --version "^0.1.1"
k lock
k audit
```

## 本地验证与版本演进

[实现](collections_lru.k) · [端到端测试](tests/e2e.k) · [形式化验证与反例](verification/README.md) · [变更日志](CHANGELOG.md)

```sh
k task ci
# 或分步执行：
k install --locked --offline
k test --locked --offline
k verify
k build --locked --offline
k publish --dry-run
```

验证域：缓存条数 0..4 及不同访问顺序下执行淘汰，核对空表拒绝、淘汰键为最小访问戳与剩余条目完整。

[设计](DESIGN.md)、[接口草案](API.md)与[验收规划](ACCEPTANCE.md)保留立项约定；版本演进遵循 [SemVer 2.0.0](https://github.com/kense-labs/kense/blob/main/ecosystem/VERSIONING.md)。
