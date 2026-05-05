# Runtime And Memory Model

## 学习目标

理解四门语言的代码在运行时如何管理对象、内存、复制、释放和生命周期。读代码时，运行时模型能帮助判断性能成本、共享状态风险和 bug 可能出现的位置。

## 总览对照

| 维度 | Java | Python | Rust | TypeScript |
|---|---|---|---|---|
| 主要运行环境 | JVM | CPython 为主 | native binary | JS engine、Node、browser |
| 内存释放 | GC | 引用计数 + GC | 所有权 + Drop | GC |
| 对象位置 | 对象通常在 heap | 对象通常在 heap | stack/heap 由类型和使用方式决定 | 对象通常由引擎管理 |
| 复制语义 | 引用复制常见 | 名字绑定和引用复制常见 | move 默认，`Copy` 类型可复制 | 对象引用复制，primitive 值复制 |
| 空值风险 | `null` | `None` | 无裸空值 | `null` / `undefined` |
| 性能关注 | GC、装箱、反射、线程 | 动态分派、GIL、对象开销 | clone、allocation、borrow、lock | event loop、GC、隐藏类、序列化 |

## Java 怎么读

Java 代码里，变量如果是引用类型，通常保存对象引用。对象生命周期由 JVM GC 管理。

```java
User a = new User("A");
User b = a;
b.setName("B");
```

阅读重点：

- `a` 和 `b` 指向同一个对象。
- `new` 创建对象，释放由 GC 决定。
- `final User a` 只固定引用绑定，不固定对象内部状态。
- 大量短生命周期对象可能带来 GC 压力。
- `Integer`、`Long` 等包装类型可能引入装箱和空值风险。

## Python 怎么读

Python 中变量名绑定对象。赋值通常让多个名字绑定同一个对象，而不是复制对象。

```python
items = []
other = items
other.append("A")
```

阅读重点：

- `items` 和 `other` 看到的是同一个 list。
- 可变对象传入函数后，函数内部修改会影响外部。
- CPython 主要靠引用计数释放对象，循环引用由 GC 处理。
- 动态对象和字典属性带来灵活性，也带来运行时成本。
- `copy` 和 `deepcopy` 要特别看，因为它们改变共享关系。

## Rust 怎么读

Rust 把所有权、借用和释放规则提前到编译期。读 Rust 时，要优先看值是 moved、borrowed，还是 cloned。

```rust
let a = String::from("A");
let b = a;
// println!("{}", a); // a 已经被 move
```

阅读重点：

- `String` 默认 move，不是隐式深拷贝。
- `clone()` 通常意味着显式复制成本。
- `&T` 是不可变借用，`&mut T` 是独占可变借用。
- `Box<T>` 表示 heap 分配和单一所有权。
- `Rc<T>` / `Arc<T>` 表示共享所有权。
- `Drop` 发生在所有者离开作用域时。

## TypeScript 怎么读

TypeScript 的运行时是 JavaScript。类型在编译后消失，对象由 JS 引擎管理。

```ts
const a = { name: "A" }
const b = a
b.name = "B"
```

阅读重点：

- `a` 和 `b` 指向同一个对象。
- `const` 固定变量绑定，不冻结对象属性。
- `interface` 不会在运行时保留。
- 大对象、闭包、缓存、全局引用可能导致内存长期无法释放。
- 浏览器和 Node 的运行环境差异会影响 API 和事件循环。

## Copy、Move、Clone 和 Reference

| 概念 | Java | Python | Rust | TypeScript |
|---|---|---|---|---|
| 复制基础值 | primitive 值复制 | 不可变对象可安全共享 | `Copy` 类型按位复制 | primitive 值复制 |
| 复制对象 | 常见是引用复制 | 常见是绑定同一对象 | 默认 move，显式 `clone` | 常见是引用复制 |
| 深拷贝 | 手写或库支持 | `copy.deepcopy` | `clone` 是否深取决于实现 | `structuredClone` 或库 |
| 引用/借用 | 普通对象引用 | 名字绑定对象引用 | `&T` / `&mut T` | 对象引用 |

## 运行时代价阅读清单

- 这里是否创建了新对象？
- 这里是复制值、复制引用，还是移动所有权？
- 这里是否有隐藏的 heap allocation？
- 这里是否可能触发 GC 压力？
- 这里是否有显式 `clone`、深拷贝、序列化或反序列化？
- 这里是否有长期持有引用导致对象无法释放？
- 这里是否有锁、线程、任务或事件循环相关成本？

## 阅读练习

同一问题：把一个用户对象赋值给另一个变量，然后修改名字。

```java
User b = a;
b.setName("Alice");
```

```python
b = a
b.name = "Alice"
```

```rust
let mut b = a;
b.name = String::from("Alice");
```

```ts
const b = a
b.name = "Alice"
```

复盘问题：

- 哪些语言里 `a` 和 `b` 仍指向同一个对象？
- Rust 中 `a` 之后还能不能继续使用？
- 哪些语言需要主动关心 GC？
- 哪些代码修改会被其他持有者观察到？

