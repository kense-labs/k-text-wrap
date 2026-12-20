# k-text-wrap

K0030 · 段落折行 · **v0.2.0** · K `>=0.8.5` · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

按 Unicode 标量显示列宽折行，可优先在 ASCII 空格后换行。保留原换行，插入换行映射到下一行原文起点，失败不追加。单个超宽字符允许独占一行。拒绝制表符等控制字符，不含完整字素簇分段和语言断词。

## 架构与安装

根门面 [`text_wrap.k`](text_wrap.k) 暴露公开类型与 API，核心实现隔离在 [`internal/`](internal/) 目录。

在消费项目运行以下命令安装并锁定兼容版本，随后在源码中 `import text_wrap;`：

```sh
k add kense-labs/k-text-wrap --version "^0.2.0"
k lock
k audit
```

## 本地验证与版本演进

[实现](text_wrap.k) · [端到端测试](tests/e2e.k) · [形式化验证与反例](verification/README.md) · [变更日志](CHANGELOG.md)

```sh
k task ci
# 或分步执行：
k install --locked --offline
k test --locked --offline
k verify
k build --locked --offline
k publish --dry-run
```

验证域：四种宽度样本两两组合、列宽 0–5、三种尾部，独立检查硬折行文本、所有字节映射、失败位置及输出隔离。端到端另测按词换行、空串、组合标记与 CRLF。

[设计](DESIGN.md)、[接口草案](API.md)与[验收规划](ACCEPTANCE.md)保留立项约定；版本演进遵循 [SemVer 2.0.0](https://github.com/kense-labs/kense/blob/main/ecosystem/VERSIONING.md)。
