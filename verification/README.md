# 有限域契约验证

- 实现提交 `98d8cb3611dab4a98ada6e44fd7d37122a732fbe`，工具 `k v0.8.5 (runtime 05df1a2ae2ee)`
- [端到端程序](../tests/e2e.k) 通过。验证范围为规则驱动命名实体识别器（NER），提取大写专名（PER/ORG）、@账号（HANDLE）与数字实体（NUM）及其精确字节起止位置。
- [独立判据及枚举](model.k) 生成 10 个观察值，期望为真的有 6 个，为假的有 4 个。
- 输入边界为最大实体上限与多类型实体文本共 24 组状态，保证所有返回跨度严格在文本范围内。
- 契约文件 SHA-256 为 `5684aa439d895e1b8ac5d7dc37e13488f4d94da75db4a4957d5f5deb3b323e99`。

## 结果

```text
states: 19 generated, 10 distinct, 0 left on queue, depth 2
actions (times enabled): Done=9 Evaluate=9
VERDICT: PASS
states: 21 generated, 11 distinct, 0 left on queue, depth 2
actions (times enabled): Done=10 Evaluate=10
VERDICT: PASS
```

TLC 穷举前 N−1 和全部 N 个观察值。每个编号由 K 测试程序的循环确定。每行包含编号、独立预期、实际判定与后置条件。模型校验判定相符且后置条件成立。检查对象是实际 K 代码在有限域内的结果表，不覆盖未枚举输入、真实并发交错、编译器正确性或外部服务行为。

## 反例

在临时副本把 `    if max_entities < 1 || max_entities > 16 {` 改为 `    if max_entities < 1 || max_entities >= 16 {` 后，第 6 号观察值出现反例。预期 1，实际 0，后置条件 0。模型中反转 Observed 判断也触发 ContractHolds 违规。原始源码未被更改。

## 复核

运行 `k run tests/e2e.k` 和 `k run verification/model.k`。正式复核使用 kense 主仓库的 [验证脚本](https://github.com/kense-labs/kense/blob/main/ecosystem/verify.py) 和 dmoka/skills 的 model-check-design 工具。
