# Standard Library And Idioms

## 学习目标

提升对标准库、集合 API 和惯用写法的识别速度。读代码慢，很多时候不是因为业务难，而是每看到一个 `map`、`stream`、`iter`、`filter`、`reduce` 都要重新理解。

## 总览对照

| 意图 | Java | Python | Rust | TypeScript |
|---|---|---|---|---|
| 顺序集合 | `List<T>` | `list[T]` | `Vec<T>` | `T[]` / `Array<T>` |
| 键值映射 | `Map<K,V>` | `dict[K,V]` | `HashMap<K,V>` | `Map<K,V>` / `Record<K,V>` |
| 唯一集合 | `Set<T>` | `set[T]` | `HashSet<T>` | `Set<T>` |
| 遍历转换 | `stream().map(...)` | list comprehension / `map` | `iter().map(...)` | `array.map(...)` |
| 筛选 | `filter` | list comprehension / `filter` | `filter` | `filter` |
| 聚合 | `reduce` / collector | `sum` / `functools.reduce` | `fold` / `sum` | `reduce` |
| 可选值 | `Optional<T>` | `None` / `T | None` | `Option<T>` | `T | undefined` / `T | null` |

## 集合怎么读

### Java

```java
List<String> activeNames = users.stream()
    .filter(User::active)
    .map(User::name)
    .toList();
```

阅读重点：

- `stream()` 创建流水线。
- `filter` 保留满足条件的元素。
- `map` 转换元素形状。
- `toList` 收集结果。
- method reference `User::name` 是方法引用。

### Python

```python
active_names = [user.name for user in users if user.active]
```

阅读重点：

- list comprehension 同时表达遍历、筛选和转换。
- `user.name` 是动态属性访问。
- 如果 users 是 generator，遍历可能只能消费一次。

### Rust

```rust
let active_names: Vec<String> = users.iter()
    .filter(|user| user.active)
    .map(|user| user.name.clone())
    .collect();
```

阅读重点：

- `iter()` 借用元素。
- `into_iter()` 可能移动元素。
- `clone()` 是显式复制成本。
- `collect()` 决定最终集合类型。

### TypeScript

```ts
const activeNames = users
  .filter(user => user.active)
  .map(user => user.name)
```

阅读重点：

- `filter` 和 `map` 立刻创建新数组。
- 回调函数常用箭头函数。
- 类型收窄要看 predicate 是否足够明确。

## 字符串怎么读

| 意图 | Java | Python | Rust | TypeScript |
|---|---|---|---|---|
| 拼接 | `+` / `StringBuilder` | `+` / f-string / join | `format!` / `push_str` | template literal / `+` |
| 格式化 | `String.format` | f-string | `format!` | template literal |
| 分割 | `split` | `split` | `split` | `split` |
| 包含 | `contains` | `in` | `contains` | `includes` |

阅读重点：

- 循环中大量字符串拼接要看是否有额外分配。
- Rust 的 `String` / `&str` 会暴露所有权和借用。
- TypeScript 字符串运行时是 JS 字符串，类型层没有独立 char。

## 时间和路径怎么读

| 意图 | Java | Python | Rust | TypeScript |
|---|---|---|---|---|
| 当前时间 | `Instant` / `LocalDateTime` | `datetime` / `time` | `Instant` / `SystemTime` | `Date.now()` / `Date` |
| 路径 | `Path` | `pathlib.Path` | `Path` / `PathBuf` | Node `path` |
| 文件读取 | `Files.readString` | `Path.read_text` | `std::fs::read_to_string` | `fs.readFile` |

阅读重点：

- `Instant` 更适合测耗时，日期时间更适合业务时间。
- 路径对象通常比字符串路径更安全。
- 同步文件 IO 和异步文件 IO 会影响并发模型。

## JSON 怎么读

| 语言 | 常见方式 | 阅读重点 |
|---|---|---|
| Java | Jackson、Gson | class/record 字段、annotation、null 策略 |
| Python | `json`、Pydantic | dict 和 model 的边界，运行时校验 |
| Rust | serde | derive、字段重命名、`Result` 错误 |
| TypeScript | `JSON.parse`、schema library | `unknown` 到 domain type 的校验 |

JSON 是类型失真的高发区。读代码时要问：外部数据什么时候从 untrusted data 变成 trusted domain object？

## 常见惯用写法

| 意图 | Java | Python | Rust | TypeScript |
|---|---|---|---|---|
| 缺失时默认 | `orElse` | `x or default` / `dict.get` | `unwrap_or` | `??` |
| 早返回错误 | throw | raise | `?` | throw / rejected Promise |
| 遍历索引 | for loop / IntStream | `enumerate` | `enumerate` | `entries()` |
| 资源释放 | try-with-resources | `with` | RAII / Drop | `try/finally` / using proposals |
| 不可变倾向 | `final` / immutable collection | tuple / frozen dataclass | default immutable binding | `const` / readonly |

## 读标准库调用的顺序

1. 先判断数据结构：list、map、set、iterator、stream。
2. 再判断操作意图：筛选、转换、聚合、排序、分组。
3. 再判断是否创建新集合。
4. 再判断是否修改原对象。
5. 最后判断错误、空值和性能成本。

## 常见误读

- 把 Java Stream 当成异步流。多数 Stream 只是同步集合流水线。
- 把 Python list comprehension 忽略成普通赋值，实际它创建新列表。
- 忽略 Rust `iter`、`iter_mut`、`into_iter` 的所有权差异。
- 把 TypeScript `map` 当成惰性操作，实际数组 `map` 立即执行。
- 看到 `JSON.parse` 后就相信数据类型正确。

## 阅读练习

同一需求：取出 active 用户名。

```java
users.stream().filter(User::active).map(User::name).toList();
```

```python
[user.name for user in users if user.active]
```

```rust
users.iter().filter(|user| user.active).map(|user| user.name.clone()).collect::<Vec<_>>();
```

```ts
users.filter(user => user.active).map(user => user.name)
```

复盘问题：

- 哪些写法创建新集合？
- 哪些写法复制了字符串？
- 哪些写法可能修改原集合？
- 哪些写法是惰性的，哪些是立即执行的？

