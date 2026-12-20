# k-cache-clock

K0688 · 时钟淘汰 · **v0.1.0** · K `>=0.8.5` · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

二次机会 CLOCK 时钟淘汰算法，指针环形扫描清零引用位并选出首个 ref==0 槽位作为受害者并推进指针。

## 架构与安装

根门面 [`cache_clock.k`](cache_clock.k) 暴露公开类型与 API，核心实现隔离在 [`internal/`](internal/) 目录。

在消费项目运行以下命令安装并锁定兼容版本，随后在源码中 `import cache_clock;`：

```sh
k add kense-labs/k-cache-clock --version "^0.1.0"
k lock
k audit
```

## 本地验证与版本演进

[实现](cache_clock.k) · [端到端测试](tests/e2e.k) · [形式化验证与反例](verification/README.md) · [变更日志](CHANGELOG.md)

```sh
k task ci
# 或分步执行：
k install --locked --offline
k test --locked --offline
k verify
k build --locked --offline
k publish --dry-run
```

验证域：容量 1..4、初始指针位置 0..3 与引用位掩码 0..7 共 48 组时钟扫描。

[设计](DESIGN.md)、[接口草案](API.md)与[验收规划](ACCEPTANCE.md)保留立项约定；版本演进遵循 [SemVer 2.0.0](https://github.com/kense-labs/kense/blob/main/ecosystem/VERSIONING.md)。
