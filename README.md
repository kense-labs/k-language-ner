# k-language-ner

K1752 · 命名实体识别 · **v0.1.0** · K `>=0.8.5` · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

规则驱动命名实体识别器（NER），提取大写专名（PER/ORG）、@账号（HANDLE）与数字实体（NUM）及其精确字节起止位置。

## 架构与安装

根门面 [`language_ner.k`](language_ner.k) 暴露公开类型与 API，核心实现隔离在 [`internal/`](internal/) 目录。

在消费项目运行以下命令安装并锁定兼容版本，随后在源码中 `import language_ner;`：

```sh
k add kense-labs/k-language-ner --version "^0.1.0"
k lock
k audit
```

## 本地验证与版本演进

[实现](language_ner.k) · [端到端测试](tests/e2e.k) · [形式化验证与反例](verification/README.md) · [变更日志](CHANGELOG.md)

```sh
k task ci
# 或分步执行：
k install --locked --offline
k test --locked --offline
k verify
k build --locked --offline
k publish --dry-run
```

验证域：最大实体上限与多类型实体文本共 24 组状态，保证所有返回跨度严格在文本范围内。

[设计](DESIGN.md)、[接口草案](API.md)与[验收规划](ACCEPTANCE.md)保留立项约定；版本演进遵循 [SemVer 2.0.0](https://github.com/kense-labs/kense/blob/main/ecosystem/VERSIONING.md)。
