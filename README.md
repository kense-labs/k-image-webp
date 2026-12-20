# k-image-webp

K1404 · 网页图片 · **v0.1.0** · K `>=0.8.5` · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

纯 K RIFF/WebP 容器与 VP8L/VP8X 头解析器，提取画布宽高、透明与动画标志，校验 RIFF 负载长度与 24 位尺寸边界。

## 架构与安装

根门面 [`image_webp.k`](image_webp.k) 暴露公开类型与 API，核心实现隔离在 [`internal/`](internal/) 目录。

在消费项目运行以下命令安装并锁定兼容版本，随后在源码中 `import image_webp;`：

```sh
k add kense-labs/k-image-webp --version "^0.1.0"
k lock
k audit
```

## 本地验证与版本演进

[实现](image_webp.k) · [端到端测试](tests/e2e.k) · [形式化验证与反例](verification/README.md) · [变更日志](CHANGELOG.md)

```sh
k task ci
# 或分步执行：
k install --locked --offline
k test --locked --offline
k verify
k build --locked --offline
k publish --dry-run
```

验证域：RIFF 魔数、块类型(VP8L/VP8X/非法)、尺寸与透明标志共 32 组 WebP 容器验证。

[设计](DESIGN.md)、[接口草案](API.md)与[验收规划](ACCEPTANCE.md)保留立项约定；版本演进遵循 [SemVer 2.0.0](https://github.com/kense-labs/kense/blob/main/ecosystem/VERSIONING.md)。
