# Type System Map

## 四语言类型系统定位

| 维度 | Java | Python | Rust | TypeScript |
|---|---|---|---|---|
| 类型检查时机 | 编译期为主 | 运行时为主 | 编译期强约束 | 编译期静态分析，运行时是 JS |
| 类型风格 | 名义类型为主 | 动态类型、鸭子类型 | 静态类型、trait、多态 | 结构类型、渐进式类型 |
| 空值表达 | `null` | `None` | `Option<T>` | `null` / `undefined` / 可选属性 |
| 错误表达 | 异常 | 异常 | `Result<T, E>` + panic | 异常 / Promise rejection / union 类型 |
| 泛型 | 类型擦除 | 类型提示为主 | 单态化为主 | 类型层能力很强 |
| 内存模型 | JVM GC | 引用计数 + GC | 所有权 + 借用 | JS 引擎 GC |

## 读代码时的类型问题

### Java

关注点：

- 类和接口边界。
- 泛型参数是否只是容器类型，还是表达领域约束。
- `null` 是否可能传入。
- checked exception 和 unchecked exception 的传播边界。

### Python

关注点：

- 变量实际运行时类型。
- 类型注解是否完整，是否被工具检查。
- 字典、列表、对象属性是否隐含数据结构。
- `None` 是否被当作缺省值、失败值或空结果。

### Rust

关注点：

- 所有权在哪里移动。
- 借用是可变还是不可变。
- `Option` 和 `Result` 是否被完整处理。
- trait bound 是否表达了真正的抽象约束。

### TypeScript

关注点：

- 类型是否能覆盖运行时数据。
- `any`、`unknown`、类型断言是否绕过了检查。
- union 类型是否被收窄。
- interface/type 是领域模型，还是只是 API 形状。

