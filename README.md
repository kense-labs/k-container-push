# k-container-push

K0978 · 镜像推送计划 · **v0.1.1** · K `>=0.8.5` · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

OCI 镜像推送计划器，跳过远端已存在层（位掩码去重），按层先于 manifest 顺序规划上传字节数并强制仓库名与引用合法性。

## 架构与安装

根门面 [`container_push.k`](container_push.k) 暴露公开类型与 API，核心实现隔离在 [`internal/`](internal/) 目录。

在消费项目运行以下命令安装并锁定兼容版本，随后在源码中 `import container_push;`：

```sh
k add kense-labs/k-container-push --version "^0.1.1"
k lock
k audit
```

## 本地验证与版本演进

[实现](container_push.k) · [端到端测试](tests/e2e.k) · [形式化验证与反例](verification/README.md) · [变更日志](CHANGELOG.md)

```sh
k task ci
# 或分步执行：
k install --locked --offline
k test --locked --offline
k verify
k build --locked --offline
k publish --dry-run
```

验证域：层数 0..4、远端已存在层掩码 0..7 与引用合法性共 32 组推送规划验证。

[设计](DESIGN.md)、[接口草案](API.md)与[验收规划](ACCEPTANCE.md)保留立项约定；版本演进遵循 [SemVer 2.0.0](https://github.com/kense-labs/kense/blob/main/ecosystem/VERSIONING.md)。
