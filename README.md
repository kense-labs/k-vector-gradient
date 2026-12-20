# k-vector-gradient

K1447 · 渐变采样 · **v0.1.1** · K `>=0.8.5` · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

纯 K 线性渐变色标采样器，支持 Pad/Reflect/Repeat 三种扩展模式与定点线性插值，拒绝非法色标与扩展模式。

## 架构与安装

根门面 [`vector_gradient.k`](vector_gradient.k) 暴露公开类型与 API，核心实现隔离在 [`internal/`](internal/) 目录。

在消费项目运行以下命令安装并锁定兼容版本，随后在源码中 `import vector_gradient;`：

```sh
k add kense-labs/k-vector-gradient --version "^0.1.1"
k lock
k audit
```

## 本地验证与版本演进

[实现](vector_gradient.k) · [端到端测试](tests/e2e.k) · [形式化验证与反例](verification/README.md) · [变更日志](CHANGELOG.md)

```sh
k task ci
# 或分步执行：
k install --locked --offline
k test --locked --offline
k verify
k build --locked --offline
k publish --dry-run
```

验证域：扩展模式(0..3)、采样位置(-500..1500)与色标值共 24 组渐变采样验证。

[设计](DESIGN.md)、[接口草案](API.md)与[验收规划](ACCEPTANCE.md)保留立项约定；版本演进遵循 [SemVer 2.0.0](https://github.com/kense-labs/kense/blob/main/ecosystem/VERSIONING.md)。
