# 有限域契约验证

- 实现提交 `92c04da783ffaaed53c47cd23bd77f89a9da2cea`，工具 `k v0.4.1-65-gaa152f5 (runtime ad0b647c1a57)`
- [端到端程序](../tests/e2e.k) 通过。验证范围为按 Unicode 标量显示列宽折行，可优先在 ASCII 空格后换行。保留原换行，插入换行映射到下一行原文起点，失败不追加。单个超宽字符允许独占一行。拒绝制表符等控制字符，不含完整字素簇分段和语言断词。
- [独立判据及枚举](model.k) 生成 288 个观察值，期望为真的有 80 个，为假的有 208 个。
- 输入边界为四种宽度样本两两组合、列宽 0–5、三种尾部，独立检查硬折行文本、所有字节映射、失败位置及输出隔离。端到端另测按词换行、空串、组合标记与 CRLF。
- 契约文件 SHA-256 为 `4346be22767871bfbd4e05fe145f5858d9fc7056ed33e5226f92be3a2db17110`。

## 结果

```text
states: 575 generated, 288 distinct, 0 left on queue, depth 2
actions (times enabled): Done=287 Evaluate=287
VERDICT: PASS
states: 577 generated, 289 distinct, 0 left on queue, depth 2
actions (times enabled): Done=288 Evaluate=288
VERDICT: PASS
```

TLC 穷举前 N−1 和全部 N 个观察值。每个编号由 K 测试程序的循环确定。每行包含编号、独立预期、实际判定与后置条件。模型校验判定相符且后置条件成立。检查对象是实际 K 代码在有限域内的结果表，不覆盖未枚举输入、真实并发交错、编译器正确性或外部服务行为。

## 反例

在临时副本把 `col + w > limit` 改为 `col + w >= limit` 后，第 6 号观察值出现反例。预期 1，实际 1，后置条件 0。模型中反转 Observed 判断也触发 ContractHolds 违规。原始源码未被更改。

## 复核

运行 `k run tests/e2e.k` 和 `k run verification/model.k`。正式复核使用 kense 主仓库的 [验证脚本](https://github.com/kense-labs/kense/blob/main/ecosystem/verify.py) 和 dmoka/skills 的 model-check-design 工具。
