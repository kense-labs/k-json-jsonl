# k-json-jsonl

K0225 · 逐行记录 · **v0.2.0** · K `>=0.8.5` · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

逐行读取完整 JSON 值，支持 CRLF、无尾换行和行长度限制。坏行返回行号，显式跳过后继续。

## 架构与安装

公开接口与实现位于 [`json_jsonl.k`](json_jsonl.k)。

在消费项目运行以下命令安装并锁定兼容版本，随后在源码中 `import json_jsonl;`：

```sh
k add kense-labs/k-json-jsonl --version "^0.2.0"
k lock
k audit
```

## 本地验证与版本演进

[实现](json_jsonl.k) · [端到端测试](tests/e2e.k) · [形式化验证与反例](verification/README.md) · [变更日志](CHANGELOG.md)

```sh
k task ci
# 或分步执行：
k install --locked --offline
k test --locked --offline
k verify
k build --locked --offline
k publish --dry-run
```

验证域：0 至 15 字节预算和 1 至 8 位数字，检查位置与未消费行。

[设计](DESIGN.md)、[接口草案](API.md)与[验收规划](ACCEPTANCE.md)保留立项约定；版本演进遵循 [SemVer 2.0.0](https://github.com/kense-labs/kense/blob/main/ecosystem/VERSIONING.md)。
