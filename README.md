# k-json-jsonl

K 语言的逐行记录库。**实验性实现** · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

逐行读取完整 JSON 值，支持 CRLF、无尾换行和行长度限制。坏行返回行号，显式跳过后继续。

## 使用

```k
import json_jsonl from "kense-labs/k-json-jsonl@main";
```

[实际接口](json_jsonl.k) · [端到端调用示例](tests/e2e.k) · [有限域验证与反例](verification/README.md)

```sh
k run tests/e2e.k
k run verification/model.k
```

验证域为0 至 15 字节预算和 1 至 8 位数字，检查位置与未消费行。 [原始设计](DESIGN.md)、[接口提案](API.md)与[验收规划](ACCEPTANCE.md)用于追踪后续工作，未覆盖的能力不计为已实现。
