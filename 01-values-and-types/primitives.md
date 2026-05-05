# Primitive And Basic Types

## 学习目标

从基础类型入手，理解四门语言如何表达“值”，以及这些表达背后的工程取舍。

## 基础类型对照

| 概念 | Java | Python | Rust | TypeScript |
|---|---|---|---|---|
| 整数 | `byte`、`short`、`int`、`long` | `int` 任意精度 | `i8` 到 `i128`、`isize` | `number`，也有 `bigint` |
| 浮点数 | `float`、`double` | `float` | `f32`、`f64` | `number` |
| 布尔 | `boolean` | `bool` | `bool` | `boolean` |
| 字符 | `char` | 长度为 1 的 `str` | `char` 是 Unicode scalar value | 没有独立字符类型，通常用 `string` |
| 字符串 | `String` | `str` | `String` / `&str` | `string` |
| 空值 | `null` | `None` | 无裸空值，用 `Option<T>` | `null` / `undefined` |

## 设计痛点

### Java

Java 区分 primitive type 和 reference type。这样做能提高基础值的性能，也保留面向对象模型。但它带来装箱、拆箱、`null`、泛型不能直接使用 primitive 等复杂度。

读 Java 代码时，要注意：

- `int` 和 `Integer` 不一样。
- `String` 是引用类型。
- `null` 可能出现在任何引用类型上。

### Python

Python 倾向把一切都作为对象处理，表达简洁，适合快速开发。但类型错误常常推迟到运行时。

读 Python 代码时，要注意：

- 变量名不等于固定类型。
- 类型注解是辅助信息，不是语言运行时的强制边界。
- `None` 的语义要靠上下文判断。

### Rust

Rust 的基础类型显式区分位宽和符号，避免隐藏成本。字符串分为拥有所有权的 `String` 和借用视图 `&str`，这直接服务于内存安全和零成本抽象。

读 Rust 代码时，要注意：

- `i32`、`usize` 这类类型选择通常和边界、索引、平台有关。
- `String` 到 `&str` 往往意味着所有权和借用关系。
- 没有裸 `null`，失败和缺失通常进入 `Option` 或 `Result`。

### TypeScript

TypeScript 给 JavaScript 增加类型系统，但运行时仍然是 JavaScript。类型能帮助开发和阅读，却不能自动保证外部输入一定符合声明。

读 TypeScript 代码时，要注意：

- `number` 同时覆盖整数和浮点。
- `undefined` 常常来自缺失属性或未初始化。
- API 返回值需要运行时校验时，不能只相信 interface。

## 阅读练习

针对同一个业务字段：用户年龄 `age`。

- Java：应该用 `int`、`Integer`，还是 value object？
- Python：是否允许 `None`？是否需要类型注解？
- Rust：应该用 `u8`、`u16`、`usize`，还是自定义类型？
- TypeScript：应该用 `number`，还是品牌类型、schema 校验？

复盘问题：如果 `age` 来自外部 API，四门语言分别在哪里最容易出错？

