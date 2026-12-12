# k-text-wrap

K0030 · 段落折行 · **实验性实现** · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

按 Unicode 标量显示列宽折行，可优先在 ASCII 空格后换行。保留原换行，插入换行映射到下一行原文起点，失败不追加。单个超宽字符允许独占一行。拒绝制表符等控制字符，不含完整字素簇分段和语言断词。

## 使用与验证

在消费项目运行 `k add kense-labs/k-text-wrap` 和 `k lock`，然后在源码中使用 `import text_wrap;`。

[实现](text_wrap.k) · [端到端示例](tests/e2e.k) · [验证记录与反例](verification/README.md)

~~~sh
k install --locked --offline
k test --locked --offline
k verify
k build --locked --offline
~~~

四种宽度样本两两组合、列宽 0–5、三种尾部，独立检查硬折行文本、所有字节映射、失败位置及输出隔离。端到端另测按词换行、空串、组合标记与 CRLF。

[设计](DESIGN.md)、[接口草案](API.md)和[验收规划](ACCEPTANCE.md)保留立项时的约定。已验证边界以当前证据为准。
