# k-render-framebuffer

K1474 · 离屏绘制目标 · **v0.1.1** · K `>=0.8.5` · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

纯 K 离屏帧缓冲附件管理器，强制所有颜色与深度附件具有一致的分辨率与采样数并限制最大附件数(<=8)。

## 架构与安装

根门面 [`render_framebuffer.k`](render_framebuffer.k) 暴露公开类型与 API，核心实现隔离在 [`internal/`](internal/) 目录。

在消费项目运行以下命令安装并锁定兼容版本，随后在源码中 `import render_framebuffer;`：

```sh
k add kense-labs/k-render-framebuffer --version "^0.1.1"
k lock
k audit
```

## 本地验证与版本演进

[实现](render_framebuffer.k) · [端到端测试](tests/e2e.k) · [形式化验证与反例](verification/README.md) · [变更日志](CHANGELOG.md)

```sh
k task ci
# 或分步执行：
k install --locked --offline
k test --locked --offline
k verify
k build --locked --offline
k publish --dry-run
```

验证域：附件尺寸匹配、采样匹配与附件数上限共 24 组帧缓冲验证。

[设计](DESIGN.md)、[接口草案](API.md)与[验收规划](ACCEPTANCE.md)保留立项约定；版本演进遵循 [SemVer 2.0.0](https://github.com/kense-labs/kense/blob/main/ecosystem/VERSIONING.md)。
