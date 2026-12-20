# k-audio-tags

K1551 · 曲目信息读取 · **v0.1.0** · K `>=0.8.5` · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

纯 K ID3v2 音频标签头解析器，校验 ID3 魔数、版本(2..4)、28 位同步安全整数(每字节 MSB==0)与标签总长边界。

## 架构与安装

根门面 [`audio_tags.k`](audio_tags.k) 暴露公开类型与 API，核心实现隔离在 [`internal/`](internal/) 目录。

在消费项目运行以下命令安装并锁定兼容版本，随后在源码中 `import audio_tags;`：

```sh
k add kense-labs/k-audio-tags --version "^0.1.0"
k lock
k audit
```

## 本地验证与版本演进

[实现](audio_tags.k) · [端到端测试](tests/e2e.k) · [形式化验证与反例](verification/README.md) · [变更日志](CHANGELOG.md)

```sh
k task ci
# 或分步执行：
k install --locked --offline
k test --locked --offline
k verify
k build --locked --offline
k publish --dry-run
```

验证域：同步安全字节合法性、版本号与负载截断共 24 组 ID3v2 验证。

[设计](DESIGN.md)、[接口草案](API.md)与[验收规划](ACCEPTANCE.md)保留立项约定；版本演进遵循 [SemVer 2.0.0](https://github.com/kense-labs/kense/blob/main/ecosystem/VERSIONING.md)。
