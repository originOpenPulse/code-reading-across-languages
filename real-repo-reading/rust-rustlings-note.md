# Rust Rustlings Reading Note

项目：[rust-lang/rustlings](https://github.com/rust-lang/rustlings)

语言：Rust

阅读目标：通过练习型仓库理解 Cargo 工程、exercise 组织、所有权、错误处理和编译器反馈如何共同塑造代码。

## 仓库定位

rustlings 是 Rust 入门练习项目。它特别适合代码阅读训练，因为很多练习故意留下编译错误，让读者通过错误信息理解语言约束。

## 工程入口

- 构建工具：Cargo。
- 依赖声明：`Cargo.toml`。
- 核心源码：`src/`。
- 练习目录：`exercises/`。
- 参考答案：`solutions/`。

## 阅读路径

1. 先读 `README.md`，理解练习工作流。
2. 看 `Cargo.toml`，确认 crate 和依赖。
3. 选择 `exercises/` 下一个主题，例如 ownership、errors、traits。
4. 先读失败代码，再读编译器提示。
5. 对比 `solutions/`，理解最小修复。

## 类型观察

- `String`、`&str`、`Vec<T>`、`Option<T>`、`Result<T, E>` 是高频阅读对象。
- `&T` 和 `&mut T` 直接表达借用和修改权限。
- 很多练习的重点不是语法，而是类型系统为什么拒绝某种写法。

## 控制流和错误流

- `?` 是错误传播的关键符号。
- `unwrap` / `expect` 体现强假设，适合练习但真实项目要谨慎。
- `match` 经常用于穷尽处理 `Option` 和 `Result`。

## 抽象边界

- trait 练习能帮助理解 Rust 的能力约束。
- `impl` 块区分类型方法和 trait 实现。
- macro 和 attribute 出现时，要先判断它们是测试、派生，还是框架机制。

## 运行时代价

- `clone()` 是显式复制信号。
- move 会转移所有权，不是隐式复制。
- borrow checker 的限制通常是为了避免悬垂引用和数据竞争。

## 跨语言可对照发现

Rust 把很多 Java/Python/TypeScript 运行时问题提前到编译期：空值用 `Option`，失败用 `Result`，共享修改用借用规则或同步类型表达。

## 仍然不确定的问题

- 练习代码为了教学可能简化真实工程场景。
- 真实项目中错误类型和 trait bound 会比练习复杂得多。

