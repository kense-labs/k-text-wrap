# 段落折行接口草案

建议导入名为 `text_wrap`。以下为讨论用伪签名，未承诺 K ABI。

```text
wrap_lines(input, options) -> Result
wrap_diagnostic(error) -> Diagnostic
```

| 契约 | 含义 |
| --- | --- |
| 输入 | 文本与字符偏移，首个夹具使用「为段落折行构造最小有效文本与字符偏移，调用 wrap_lines。对照组覆盖ASCII、汉字、组合音标与空串」 |
| 成功 | 返回文本结果与位置映射，可按[验收用例](ACCEPTANCE.md)复核 |
| 失败 | 保留错误分类和出错上下文。无效序列返回首个错误的字节位置 |
| 生命周期 | 调用方持有输入。跨调用保存的数据须显式复制或转移所有权 |
