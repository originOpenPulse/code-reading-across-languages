# Reference And Object Types

## 学习目标

理解四门语言如何表达“一个值被谁拥有、谁可以访问、谁可以修改、是否可能为空”。引用类型是代码阅读的关键，因为真实工程里的数据大多不是孤立基础值，而是对象、集合、结构体、接口、借用和外部数据模型。

## 引用类型对照

| 概念 | Java | Python | Rust | TypeScript |
|---|---|---|---|---|
| 对象 | class instance | object instance | struct / enum value | object literal / class instance |
| 引用表达 | 引用类型变量保存对象引用 | 变量名绑定对象引用 | `&T`、`&mut T`、智能指针 | 对象值通过引用语义访问 |
| 空引用 | `null` | `None` | 无裸空引用，用 `Option<&T>` 或 `Option<T>` | `null` / `undefined` |
| 可变性 | 引用本身和对象状态要分开看 | 名字可重新绑定，对象可变性由对象类型决定 | 默认不可变，`mut` 和借用规则显式控制 | `const` 限制绑定，不限制对象内部属性 |
| 集合 | `List<T>`、`Map<K,V>`、数组 | `list`、`dict`、`set`、`tuple` | `Vec<T>`、`HashMap<K,V>`、slice | `Array<T>`、`Map<K,V>`、`Set<T>`、tuple |
| 抽象边界 | class / interface | class / protocol / duck typing | trait / impl | interface / type / class |
| 生命周期 | JVM GC | 引用计数 + GC | 编译期生命周期和所有权 | JS 引擎 GC |

## 设计痛点

### Java

Java 的大多数工程类型都是引用类型。变量保存的是对象引用，不是对象本身。这样适合大型面向对象工程，但也带来 `null`、共享可变对象、别名修改等问题。

读 Java 代码时，要注意：

- `User user` 可能是 `null`。
- `final User user` 只表示变量不能重新指向别的对象，不表示 `user` 内部字段不可变。
- 集合里保存的是对象引用，多个地方可能共享同一个对象。
- interface 往往表达模块边界，而不只是语法类型。

最小样例：

```java
final User user = repository.findById(id);
user.setName("Alice");
```

阅读重点：`final` 没有阻止对象内部状态变化；还要追踪 `repository.findById` 是否可能返回 `null`。

### Python

Python 中变量名是对象绑定。赋值通常不是复制对象，而是让另一个名字绑定到同一个对象。动态类型让表达很灵活，但阅读时必须靠上下文、类型注解、测试和调用链推断真实对象形状。

读 Python 代码时，要注意：

- `a = b` 通常不是深拷贝。
- `list`、`dict` 是可变对象，函数内部修改会影响外部持有者。
- 类型注解能帮助阅读，但运行时默认不强制。
- duck typing 让“对象能做什么”比“对象声明是什么类”更重要。

最小样例：

```python
def add_tag(user: dict[str, list[str]]) -> None:
    user["tags"].append("new")
```

阅读重点：这个函数没有返回值，但它修改了传入对象内部的列表。

### Rust

Rust 把“拥有值”和“借用值”分得很清楚。`T`、`&T`、`&mut T`、`Box<T>`、`Rc<T>`、`Arc<T>` 不只是写法不同，而是表达所有权、共享、可变性和线程安全边界。

读 Rust 代码时，要注意：

- `T` 通常表示值被移动或拥有。
- `&T` 表示不可变借用。
- `&mut T` 表示独占可变借用。
- `Option<&T>` 表示可能没有引用，而不是裸空指针。
- `Rc` / `Arc` 往往意味着共享所有权，`RefCell` / `Mutex` 往往意味着运行时可变性控制。

最小样例：

```rust
fn rename(user: &mut User, name: String) {
    user.name = name;
}
```

阅读重点：调用者仍拥有 `User`，但函数在调用期间获得独占修改权。

### TypeScript

TypeScript 的对象类型多是结构类型：只要形状匹配，就可以被当作对应类型使用。它非常适合描述 JSON、前端状态和 API 数据，但类型信息会在运行时消失。

读 TypeScript 代码时，要注意：

- `interface User` 只是编译期形状约束，不是运行时校验。
- `const user = ...` 不代表对象属性不可变。
- 可选属性 `name?: string` 实际意味着读取时可能得到 `undefined`。
- `as User` 可能绕过真实检查。

最小样例：

```ts
interface User {
  id: string
  name?: string
}

const user = payload as User
```

阅读重点：`payload as User` 不会验证 `payload` 真的有 `id`，外部输入仍需要运行时校验。

## 关键阅读问题

- 这个变量持有的是值本身、对象引用，还是借用视图？
- 这个对象是否可能为空？
- 这个对象是否会被多个地方共享？
- 当前代码是否会修改对象内部状态？
- 类型声明能否覆盖运行时真实数据？
- 抽象边界是 class、interface、trait、protocol，还是普通对象形状？

## 常见误读

- 把 Java 的 `final` 误读成对象不可变。
- 把 Python 的赋值误读成复制。
- 把 Rust 的 `&T` 误读成普通指针，而忽略借用规则。
- 把 TypeScript 的 interface 误读成运行时对象保证。
- 只看函数返回值，忽略传入对象被原地修改。

## 阅读练习

针对同一个业务对象：用户 `User`。

- Java：`User` 是 mutable entity、immutable value object，还是 DTO？
- Python：`User` 是 `dict`、`dataclass`、Pydantic model，还是普通 class？
- Rust：函数接收 `User`、`&User`、`&mut User`，还是 `Arc<User>`？
- TypeScript：`User` 是 API response shape、domain model，还是 UI state？

复盘问题：当一个函数修改用户名称时，四门语言分别如何暴露“谁拥有对象、谁能修改对象、调用者是否会感知修改”？
