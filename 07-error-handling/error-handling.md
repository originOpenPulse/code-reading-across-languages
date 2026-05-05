# Error Handling

## 学习目标

理解四门语言如何表达失败、传播失败、恢复失败，以及读代码时如何判断错误会在哪里被吞掉、转换、记录或向上传播。

错误处理是代码阅读的核心，因为真实系统的大部分复杂度都不在 happy path，而在输入非法、网络失败、超时、权限不足、数据缺失和依赖异常时。

## 总览对照

| 维度 | Java | Python | Rust | TypeScript |
|---|---|---|---|---|
| 主要机制 | exception | exception | `Result<T, E>`、`Option<T>`、`panic!` | exception、Promise rejection、union type |
| 是否强制处理 | checked exception 会强制 | 默认不强制 | `Result` / `Option` 通常必须处理 | `Promise` 和异常默认不完全强制 |
| 空值失败 | `null` / `Optional<T>` | `None` | `Option<T>` | `null` / `undefined` / optional |
| 异步错误 | `Future` / `CompletableFuture` 包装 | task exception | `JoinError` + 业务 error | rejected `Promise` |
| 常见风险 | catch 后吞错、过宽异常类型 | 裸 `except`、运行时才暴露 | 滥用 `unwrap`、错误类型过宽 | 忘记 `await` / `catch`、类型不覆盖运行时 |

## Java 怎么读

Java 使用异常作为主要错误传播机制。读 Java 代码时，要区分 checked exception、unchecked exception、业务异常和空值。

```java
try {
    User user = userService.findById(id);
    mailer.send(user.email());
} catch (UserNotFoundException e) {
    return Response.notFound();
} catch (Exception e) {
    log.error("send mail failed", e);
    return Response.error();
}
```

阅读重点：

- `catch (Exception e)` 是否过宽，是否掩盖了真正错误。
- checked exception 是否被转换成业务异常或运行时异常。
- `finally`、try-with-resources 是否负责释放资源。
- `Optional<T>` 是表达缺失，还是被当作异常替代品。
- 异步代码中 `CompletableFuture.exceptionally`、`handle`、`join` 如何处理异常。

常见误读：看到 `catch` 就以为错误被正确处理。实际上错误可能只是被记录、吞掉或转成更模糊的错误。

## Python 怎么读

Python 也使用异常，但类型检查和异常声明都不强制。读 Python 代码要特别关注异常范围和资源管理。

```python
try:
    user = user_service.find_by_id(user_id)
    send_email(user.email)
except UserNotFoundError:
    return {"status": 404}
except Exception as exc:
    logger.exception("send mail failed")
    return {"status": 500}
```

阅读重点：

- `except Exception` 是否过宽。
- 是否存在裸 `except:`。
- `with` 是否用于文件、连接、锁等资源释放。
- 函数返回 `None` 是正常空结果，还是失败信号。
- `asyncio.gather`、task cancellation、timeout 的错误策略。

常见误读：把 `None` 当成无害缺省值。真实项目里，`None` 常常是错误被弱化后的信号。

## Rust 怎么读

Rust 倾向用类型显式表达失败。`Result<T, E>` 表示成功或失败，`Option<T>` 表示有值或无值，`panic!` 表示不可恢复或程序 bug。

```rust
fn load_user(id: UserId) -> Result<User, AppError> {
    let user = repository.find_by_id(id)?;
    let email = user.email.ok_or(AppError::MissingEmail)?;
    Ok(user)
}
```

阅读重点：

- `?` 会把错误向上传播，并可能通过 `From` 转换错误类型。
- `ok_or` / `ok_or_else` 常把 `Option` 转成 `Result`。
- `unwrap` / `expect` 是强假设，失败会 panic。
- 错误 enum 是否区分了业务错误、IO 错误、解析错误。
- 异步任务中可能同时有 join error 和业务 error。

常见误读：看到 `?` 以为错误消失了。它只是把错误交给调用者处理。

## TypeScript 怎么读

TypeScript 的运行时是 JavaScript，错误既可能通过 `throw`，也可能通过 rejected `Promise`，还可能被建模为 union type。

```ts
async function loadUser(id: string): Promise<User> {
  const response = await fetch(`/users/${id}`)
  if (!response.ok) {
    throw new Error(`load user failed: ${response.status}`)
  }
  return await response.json() as User
}
```

阅读重点：

- `async` 函数抛出的错误会变成 rejected Promise。
- `try/catch` 是否包住了 `await`。
- `Promise.all` 中一个失败会导致整体失败。
- `as User` 不是运行时校验。
- union type 如 `{ ok: true, value } | { ok: false, error }` 是否被完整收窄。

常见误读：以为函数标注 `Promise<User>` 就一定成功返回 `User`。它还可能 rejected。

## 错误边界怎么读

| 边界 | 阅读问题 |
|---|---|
| API 入口 | 外部输入错误如何变成响应？ |
| 业务层 | 业务失败和系统失败是否区分？ |
| 数据层 | 数据不存在、连接失败、超时如何表达？ |
| 异步任务 | 子任务失败是否会影响整体任务？ |
| 资源释放 | 出错时文件、连接、锁是否释放？ |
| 日志 | 错误上下文是否足够定位问题？ |

## 常见误读

- 只读 happy path，不读 catch / except / Err 分支。
- 把空值当成普通值，而不追踪它来自哪里。
- 忽略错误类型转换，导致不知道原始错误被谁隐藏。
- 忽略异步错误回收，任务失败后无人观察。
- 在 Rust 里滥信 `unwrap`，在 TypeScript 里滥信 `as`。

## 阅读练习

同一需求：根据用户 ID 读取用户，找不到时返回明确错误。

```java
User user = repository.findById(id)
    .orElseThrow(() -> new UserNotFoundException(id));
```

```python
user = repository.find_by_id(user_id)
if user is None:
    raise UserNotFoundError(user_id)
```

```rust
let user = repository.find_by_id(id)?
    .ok_or(AppError::UserNotFound(id))?;
```

```ts
const user = await repository.findById(id)
if (!user) {
  throw new UserNotFoundError(id)
}
```

复盘问题：

- 哪些语言把“找不到”建模为空值？
- 哪些语言把错误写进函数返回类型？
- 哪些代码会立即抛错，哪些代码只是构造错误值？
- 如果这是 HTTP API，错误在哪里转换成状态码？

