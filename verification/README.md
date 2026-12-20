# 有限域契约验证

- 实现提交 `0544e2f0327b3e37e64b8147594bf513e6501c0b`，工具 `k v0.8.5 (runtime 05df1a2ae2ee)`
- [端到端程序](../tests/e2e.k) 通过。验证范围为关闭前排空状态机，在进入排空态后拒绝新入队，并按截止配额排空在途事件判断是否完全清空。
- [独立判据及枚举](model.k) 生成 25 个观察值，期望为真的有 14 个，为假的有 11 个。
- 输入边界为在途事件数 0..5 与排空最大步数 0..5 共 36 组关闭排空校验。
- 契约文件 SHA-256 为 `5f7925d1ed8ca8b5330e57760f447cb1ed093620d079498b437b7bf80100dce3`。

## 结果

```text
states: 49 generated, 25 distinct, 0 left on queue, depth 2
actions (times enabled): Done=24 Evaluate=24
VERDICT: PASS
states: 51 generated, 26 distinct, 0 left on queue, depth 2
actions (times enabled): Done=25 Evaluate=25
VERDICT: PASS
```

TLC 穷举前 N−1 和全部 N 个观察值。每个编号由 K 测试程序的循环确定。每行包含编号、独立预期、实际判定与后置条件。模型校验判定相符且后置条件成立。检查对象是实际 K 代码在有限域内的结果表，不覆盖未枚举输入、真实并发交错、编译器正确性或外部服务行为。

## 反例

在临时副本把 `    if d.pending <= max_steps {` 改为 `    if d.pending < max_steps {` 后，第 6 号观察值出现反例。预期 1，实际 0，后置条件 0。模型中反转 Observed 判断也触发 ContractHolds 违规。原始源码未被更改。

## 复核

运行 `k run tests/e2e.k` 和 `k run verification/model.k`。正式复核使用 kense 主仓库的 [验证脚本](https://github.com/kense-labs/kense/blob/main/ecosystem/verify.py) 和 dmoka/skills 的 model-check-design 工具。
