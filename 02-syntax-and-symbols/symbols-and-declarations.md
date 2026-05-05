# Symbols And Declarations

## 学习目标

建立“看到符号就能先猜代码结构”的能力。读代码时，很多障碍不是概念太深，而是还没形成对括号、点号、箭头、变量声明、对象创建方式的快速识别。

## 常见符号速查

| 符号 | Java | Python | Rust | TypeScript |
|---|---|---|---|---|
| `()` | 方法/函数调用、参数列表、分组 | 函数调用、参数列表、tuple、分组 | 函数调用、参数列表、tuple、分组 | 函数调用、参数列表、分组 |
| `[]` | 数组类型、数组访问、泛型通配很少用此符号 | list、索引、切片、类型参数 | 数组、slice、索引、属性宏 | Array、tuple、索引、类型访问 |
| `{}` | 代码块、class/method body、初始化块 | dict、set、f-string 占位 | 代码块、struct 初始化、format 占位 | 代码块、object literal、解构、类型体 |
| `<>` | 泛型类型参数 | 比较运算符，不用于泛型声明 | 泛型类型参数，常配合 `::<>` | 泛型类型参数、JSX 中也可能是标签 |
| `.` | 对象成员访问、包路径 | 属性访问、模块成员访问 | 字段/方法访问 | 属性/方法访问 |
| `::` | 方法引用、构造器引用 | 不常用 | 路径、关联函数、关联类型 | 不常用 |
| `->` | lambda 参数到表达式 | 函数返回类型注解 | 函数返回类型 | 不常用 |
| `=>` | 不常用 | 不常用 | match arm | arrow function、类型映射里也常见 |
| `:` | label、三元表达式的一部分 | 类型注解、dict key/value | 类型注解、match arm 相关 | 类型注解、对象属性、label |
| `;` | 语句结束 | 通常不用 | 表达式是否返回值的重要边界 | 语句结束，可省略但常见 |

## 变量声明对照

| 目标 | Java | Python | Rust | TypeScript |
|---|---|---|---|---|
| 可变变量 | `int age = 18;` | `age = 18` | `let mut age = 18;` | `let age = 18` |
| 不可重新赋值 | `final int age = 18;` | 无内置强制，约定用大写常量 | `let age = 18;` | `const age = 18` |
| 显式类型 | `String name = "A";` | `name: str = "A"` | `let name: String = String::from("A");` | `let name: string = "A"` |
| 类型推断 | `var name = "A";` | 默认动态绑定 | `let name = String::from("A");` | `let name = "A"` |
| 可能为空 | `String name = null;` | `name: str \| None = None` | `let name: Option<String> = None;` | `let name: string \| null = null` |

## 对象创建和 new

| 语言 | 常见创建方式 | 代码样例 | 阅读重点 |
|---|---|---|---|
| Java | 多数 class instance 用 `new` | `User user = new User("A");` | `new` 通常表示堆上对象由 GC 管理，变量保存引用 |
| Python | 调用类对象，不写 `new` | `user = User("A")` | 看起来像函数调用，实际是创建对象并初始化 |
| Rust | 没有通用 `new` 关键字，常用关联函数或 struct literal | `let user = User::new("A");` / `User { name }` | `new` 只是约定的函数名，不是语言关键字 |
| TypeScript | class 用 `new`，普通对象常用字面量 | `const user = new User("A")` / `{ name: "A" }` | `interface` 不能 `new`，对象字面量更常见 |

## 集合和对象字面量

### Java

```java
List<String> names = new ArrayList<>();
Map<String, Integer> scores = new HashMap<>();
String first = names.get(0);
```

阅读重点：泛型在 `<>` 中；集合访问通常通过方法，不是 `names[0]`。

### Python

```python
names = ["A", "B"]
scores = {"A": 100}
first = names[0]
```

阅读重点：`[]` 可能是 list，也可能是索引；`{}` 可能是 dict，也可能是 set。

### Rust

```rust
let names = vec!["A", "B"];
let first = names[0];
let user = User { name: String::from("A") };
```

阅读重点：`vec![]` 是宏；`User { ... }` 是 struct 初始化；索引可能 panic。

### TypeScript

```ts
const names: string[] = ["A", "B"]
const scores: Record<string, number> = { A: 100 }
const first = names[0]
```

阅读重点：`{}` 既可能是运行时对象，也可能出现在类型声明里。

## 函数、方法和箭头

| 语言 | 函数/方法形态 | 样例 | 阅读重点 |
|---|---|---|---|
| Java | 方法通常在 class 内 | `user.rename("A");` | `.` 是对象方法调用；lambda 用 `->` |
| Python | 函数和方法都常见 | `user.rename("A")` | 第一个参数 `self` 在调用时不显式传入 |
| Rust | 函数、方法、关联函数分开看 | `user.rename("A");` / `User::new("A")` | `.` 多是实例方法，`::` 多是类型路径或关联函数 |
| TypeScript | 函数、方法、箭头函数都常见 | `const f = (x: number) => x + 1` | `=>` 常表示函数值，回调里很常见 |

## 固定声明变量：const、final、let

| 语言 | 固定绑定 | 是否保证对象内部不可变 |
|---|---|---|
| Java | `final` | 不保证。`final List<T>` 仍可 `add` |
| Python | 无语言级常量，常用 `UPPER_CASE` 约定 | 不保证 |
| Rust | `let` 默认不可重新绑定；`const` 是编译期常量 | 默认更严格，但内部可变性类型例外 |
| TypeScript | `const` | 不保证。`const obj` 的属性仍可改 |

## 读代码时的符号顺序

1. 先看变量声明：类型写在左边、右边、冒号后，还是完全推断？
2. 再看创建方式：`new`、字面量、工厂函数、关联函数。
3. 再看括号：当前 `[]` / `{}` 是值、类型，还是访问操作？
4. 最后看箭头和点号：这是函数传递、方法调用，还是路径访问？

## 阅读练习

给定“创建一个用户，并把名字改成 Alice”：

```java
User user = new User("Bob");
user.setName("Alice");
```

```python
user = User("Bob")
user.name = "Alice"
```

```rust
let mut user = User::new("Bob");
user.name = String::from("Alice");
```

```ts
const user: User = { name: "Bob" }
user.name = "Alice"
```

复盘问题：

- 哪些语言显式写了类型？
- 哪些语言用了 `new`？
- 哪些语言的固定绑定不等于对象不可变？
- 哪些语法符号在不同语言里长得一样，但含义不同？
