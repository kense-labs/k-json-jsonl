# 有限域契约验证

- 实现提交 `ed342f8f951f7d7b0d55cf52a97cc4ae185bf9f5`，工具 `k v0.2.2-1-gad64ed9-dirty (runtime 2f7840622c2e)`
- [端到端程序](../tests/e2e.k) 通过。验证范围为逐行读取完整 JSON 值，支持 CRLF、无尾换行和行长度限制。坏行返回行号，显式跳过后继续。
- [独立判据及枚举](model.k) 生成 128 个观察值，期望为真的有 92 个，为假的有 36 个。
- 输入边界为0 至 15 字节预算和 1 至 8 位数字，检查位置与未消费行。
- 契约文件 SHA-256 为 `89861e8543f763838316a7ea06e3c570fb26eb1586e5b1420371a40dfb55b4f2`。

## 结果

```text
states: 255 generated, 128 distinct, 0 left on queue, depth 2
actions (times enabled): Done=127 Evaluate=127
VERDICT: PASS
states: 257 generated, 129 distinct, 0 left on queue, depth 2
actions (times enabled): Done=128 Evaluate=128
VERDICT: PASS
```

TLC 穷举前 N−1 和全部 N 个观察值。每个编号由 K 测试程序的循环确定。每行包含编号、独立预期、实际判定与后置条件。模型校验判定相符且后置条件成立。检查对象是实际 K 代码在有限域内的结果表，不覆盖未枚举输入、真实并发交错、编译器正确性或外部服务行为。

## 反例

在临时副本把 `    if line.len > limit { return false; }` 改为 `    if line.len >= limit { return false; }` 后，第 8 号观察值出现反例。预期 1，实际 0，后置条件 1。模型中反转 Observed 判断也触发 ContractHolds 违规。原始源码未被更改。

## 复核

运行 `k run tests/e2e.k` 和 `k run verification/model.k`。正式复核使用 kense 主仓库的 [验证脚本](https://github.com/kense-labs/kense/blob/main/ecosystem/verify.py) 和 dmoka/skills 的 model-check-design 工具。
