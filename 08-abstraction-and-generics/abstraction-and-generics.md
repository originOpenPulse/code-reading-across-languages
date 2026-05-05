# Abstraction And Generics

## 学习目标

理解四门语言如何表达抽象、复用和多态。读真实项目时，复杂度经常藏在 class、interface、trait、protocol、generic、decorator、type alias 和条件类型里。

## 总览对照

| 维度 | Java | Python | Rust | TypeScript |
|---|---|---|---|---|
| 主要抽象 | class、interface、abstract class | class、duck typing、Protocol、ABC | trait、impl、enum、generic | interface、type、class、generic |
| 泛型 | 类型擦除 | 类型注解为主，运行时不强制 | 单态化为主 | 类型层能力强，运行时擦除 |
| 多态 | interface / inheritance | duck typing / inheritance | trait bound / trait object | structural typing |
| 分发方式 | 动态分发常见 | 动态分发 | 静态分发常见，也支持动态分发 | 编译期结构检查，运行时 JS 调用 |
| 常见风险 | 继承层级过深、泛型擦除 | 隐式协议、运行时属性错误 | trait bound 难读、生命周期叠加 | `any`、过度类型体操、运行时不校验 |

## Java 怎么读

Java 抽象常通过 interface、class 和 generic 表达。读 Java 工程时，interface 往往比实现类更能说明模块边界。

```java
public interface Repository<T, ID> {
    Optional<T> findById(ID id);
    void save(T entity);
}
```

阅读重点：

- `T` 和 `ID` 是类型参数，表达可复用的仓储接口。
- `Optional<T>` 表示可能找不到，而不是直接返回 `null`。
- 实际运行时泛型会类型擦除，反射和序列化场景要特别注意。
- abstract class 通常复用部分实现，interface 通常表达能力边界。

常见误读：只看实现类，不看 interface，导致看不到调用方真正依赖的是哪个抽象。

## Python 怎么读

Python 的抽象更依赖“对象能做什么”。类型注解、Protocol 和 ABC 能增强可读性，但默认不改变运行时行为。

```python
from typing import Protocol

class Repository(Protocol):
    def find_by_id(self, user_id: str) -> User | None:
        ...
```

阅读重点：

- Protocol 表达结构化能力：只要对象有对应方法，就可被认为满足协议。
- ABC 更偏显式继承和运行时约束。
- decorator 可能改变函数、类或方法的行为。
- 类型注解帮助阅读，但需要 mypy、pyright 等工具才会静态检查。

常见误读：以为类型注解会自动阻止错误入参。Python 默认不会。

## Rust 怎么读

Rust 用 trait 表达共享行为，用 generic 和 trait bound 表达能力约束。

```rust
trait Repository<T> {
    fn find_by_id(&self, id: UserId) -> Result<Option<T>, AppError>;
}

fn load_user<R>(repo: &R, id: UserId) -> Result<User, AppError>
where
    R: Repository<User>,
{
    repo.find_by_id(id)?.ok_or(AppError::UserNotFound(id))
}
```

阅读重点：

- `R: Repository<User>` 表示泛型参数必须实现这个 trait。
- `where` 子句常用于复杂类型约束。
- `impl Trait` 通常隐藏具体类型，但保留静态分发。
- `dyn Trait` 表示 trait object，通常涉及动态分发。
- associated type、lifetime bound 会让抽象更强，但阅读成本更高。

常见误读：把 trait 当成 Java interface 的完全等价物。Rust trait 还参与泛型约束、静态分发和类型系统推导。

## TypeScript 怎么读

TypeScript 主要用结构类型表达抽象。对象只要形状匹配，就能满足 interface 或 type。

```ts
interface Repository<T, ID> {
  findById(id: ID): Promise<T | null>
  save(entity: T): Promise<void>
}
```

阅读重点：

- interface 描述形状，不生成运行时代码。
- `T | null` 要在调用点收窄。
- `type` 可以表达 union、intersection、mapped type、conditional type。
- `any` 会破坏类型系统，`unknown` 需要显式收窄。
- class 同时有类型意义和运行时代码意义。

常见误读：以为 interface 是运行时实体。它编译后不存在。

## 泛型签名怎么读

读复杂泛型时，按顺序拆：

1. 找类型参数：`T`、`ID`、`E` 代表什么。
2. 找约束：`extends`、`where`、`bound`、Protocol。
3. 找输入输出：函数真正消费什么，返回什么。
4. 找错误和空值：`Optional`、`None`、`Option`、`Result`、`null`。
5. 找分发方式：静态分发、动态分发，还是运行时 duck typing。

## 常见抽象味道

| 味道 | 表现 | 阅读风险 |
|---|---|---|
| 过度继承 | 多层 base class / abstract class | 行为分散，调用链难追 |
| 过宽 interface | 方法太多 | 实现类被迫依赖无关能力 |
| 隐式协议 | Python 对象靠约定满足能力 | 调用点难知道真实要求 |
| trait bound 过长 | `where` 子句复杂 | 先读能力要求，不要急着读实现 |
| 类型体操 | TS conditional/mapped type 很深 | 可能只是为 API 形状服务，不一定有运行时逻辑 |

## 阅读练习

同一需求：定义一个可以读取用户的仓储抽象。

```java
interface UserRepository {
    Optional<User> findById(UserId id);
}
```

```python
class UserRepository(Protocol):
    def find_by_id(self, user_id: UserId) -> User | None:
        ...
```

```rust
trait UserRepository {
    fn find_by_id(&self, id: UserId) -> Result<Option<User>, AppError>;
}
```

```ts
interface UserRepository {
  findById(id: UserId): Promise<User | null>
}
```

复盘问题：

- 哪些抽象会出现在运行时？
- 哪些抽象只存在于类型检查或编译期？
- 哪些返回值同时表达了异步、错误和空结果？
- 调用方真正依赖的是具体实现，还是抽象能力？

