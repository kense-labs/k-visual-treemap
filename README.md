# k-visual-treemap

K1370 · 矩形树图 · **v0.1.1** · K `>=0.8.5` · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

矩形树图（Treemap）长边切片布局器，沿宽/高较长边按面积权重二分父矩形，保证面积守恒无重叠。

## 架构与安装

根门面 [`visual_treemap.k`](visual_treemap.k) 暴露公开类型与 API，核心实现隔离在 [`internal/`](internal/) 目录。

在消费项目运行以下命令安装并锁定兼容版本，随后在源码中 `import visual_treemap;`：

```sh
k add kense-labs/k-visual-treemap --version "^0.1.1"
k lock
k audit
```

## 本地验证与版本演进

[实现](visual_treemap.k) · [端到端测试](tests/e2e.k) · [形式化验证与反例](verification/README.md) · [变更日志](CHANGELOG.md)

```sh
k task ci
# 或分步执行：
k install --locked --offline
k test --locked --offline
k verify
k build --locked --offline
k publish --dry-run
```

验证域：父矩形宽高与两部分正权重共 48 组矩形树图切分验证。

[设计](DESIGN.md)、[接口草案](API.md)与[验收规划](ACCEPTANCE.md)保留立项约定；版本演进遵循 [SemVer 2.0.0](https://github.com/kense-labs/kense/blob/main/ecosystem/VERSIONING.md)。
