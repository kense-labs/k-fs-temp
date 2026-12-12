# 有限域契约验证

- 实现提交 `2ca7fe0de8b7bafa629b7efa4f72b97768ebe0d0`，工具 `k v0.2.2-1-gad64ed9-dirty (runtime 2f7840622c2e)`
- [端到端程序](../tests/e2e.k) 通过。验证范围为在可信目录创建随机命名空文件并显式释放。标准库未提供独占创建，避免在不可信共享目录使用。未模拟断电、权限切换或并发路径替换。
- [独立判据及枚举](model.k) 生成 35 个观察值，期望为真的有 32 个，为假的有 3 个。
- 输入边界为0 至 34 字节的前缀，检查创建后清理、无效前缀不改变返回缓冲区。
- 契约文件 SHA-256 为 `75c2a4ee2d83be9d6c86b6e0b61b4685afacb4c0c2a03cf71202994f9bf6682c`。

## 结果

```text
states: 69 generated, 35 distinct, 0 left on queue, depth 2
actions (times enabled): Done=34 Evaluate=34
VERDICT: PASS
states: 71 generated, 36 distinct, 0 left on queue, depth 2
actions (times enabled): Done=35 Evaluate=35
VERDICT: PASS
```

TLC 穷举前 N−1 和全部 N 个观察值。每个编号由 K 测试程序的循环确定。每行包含编号、独立预期、实际判定与后置条件。模型校验判定相符且后置条件成立。检查对象是实际 K 代码在有限域内的结果表，不覆盖未枚举输入、真实并发交错、编译器正确性或外部服务行为。

## 反例

在临时副本把 `    if prefix.len == 0 || prefix.len > 32 { return "invalid length"; }` 改为 `    if prefix.len == 0 || prefix.len >= 32 { return "invalid length"; }` 后，第 32 号观察值出现反例。预期 1，实际 0，后置条件 1。模型中反转 Observed 判断也触发 ContractHolds 违规。原始源码未被更改。

## 复核

运行 `k run tests/e2e.k` 和 `k run verification/model.k`。正式复核使用 kense 主仓库的 [验证脚本](https://github.com/kense-labs/kense/blob/main/ecosystem/verify.py) 和 dmoka/skills 的 model-check-design 工具。
