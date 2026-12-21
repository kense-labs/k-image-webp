# 有限域契约验证

- 实现提交 `0ad6844af8dda2f92703fe1e06fe7e69a903923b`，工具 `k v0.8.5 (runtime 05df1a2ae2ee)`
- [端到端程序](../tests/e2e.k) 通过。验证范围为纯 K RIFF/WebP 容器与 VP8L/VP8X 头解析器，提取画布宽高、透明与动画标志，校验 RIFF 负载长度与 24 位尺寸边界。
- [独立判据及枚举](model.k) 生成 32 个观察值，期望为真的有 4 个，为假的有 28 个。
- 输入边界为RIFF 魔数、块类型(VP8L/VP8X/非法)、尺寸与透明标志共 32 组 WebP 容器验证。
- 契约文件 SHA-256 为 `f0e4536135107e131b8001e093df25908696b5eeecec8def634efa6cc0974725`。

## 结果

```text
states: 63 generated, 32 distinct, 0 left on queue, depth 2
actions (times enabled): Done=31 Evaluate=31
VERDICT: PASS
states: 65 generated, 33 distinct, 0 left on queue, depth 2
actions (times enabled): Done=32 Evaluate=32
VERDICT: PASS
```

TLC 穷举前 N−1 和全部 N 个观察值。每个编号由 K 测试程序的循环确定。每行包含编号、独立预期、实际判定与后置条件。模型校验判定相符且后置条件成立。检查对象是实际 K 代码在有限域内的结果表，不覆盖未枚举输入、真实并发交错、编译器正确性或外部服务行为。

## 反例

在临时副本把 `    if riff_size + 8 > data.len {` 改为 `    if riff_size + 8 > data.len + 32 {` 后，第 2 号观察值出现反例。预期 0，实际 1，后置条件 0。模型中反转 Observed 判断也触发 ContractHolds 违规。原始源码未被更改。

## 复核

运行 `k run tests/e2e.k` 和 `k run verification/model.k`。正式复核使用 kense 主仓库的 [验证脚本](https://github.com/kense-labs/kense/blob/main/ecosystem/verify.py) 和 dmoka/skills 的 model-check-design 工具。
