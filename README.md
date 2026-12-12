# k-fs-temp

K 语言的临时资源管理库。**实验性实现** · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

在可信目录创建随机命名空文件并显式释放。标准库未提供独占创建，避免在不可信共享目录使用。未模拟断电、权限切换或并发路径替换。

## 使用

```k
import fs_temp from "kense-labs/k-fs-temp@main";
```

[实际接口](fs_temp.k) · [端到端调用示例](tests/e2e.k) · [有限域验证与反例](verification/README.md)

```sh
k run tests/e2e.k
k run verification/model.k
```

验证域为0 至 34 字节的前缀，检查创建后清理、无效前缀不改变返回缓冲区。 [原始设计](DESIGN.md)、[接口提案](API.md)与[验收规划](ACCEPTANCE.md)用于追踪后续工作，未覆盖的能力不计为已实现。
