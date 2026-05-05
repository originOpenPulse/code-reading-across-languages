# Async, Sync And Concurrency

## 学习目标

理解同步调用、异步调用、并发和并行的区别，并能在 Java、Python、Rust、TypeScript 代码中识别它们的实现方式、错误传播方式和共享状态风险。

## 核心概念

| 概念 | 关注点 | 读代码时要问 |
|---|---|---|
| 同步调用 | 调用者等待结果返回 | 当前线程/调用栈是否被阻塞？ |
| 异步调用 | 先返回任务句柄，结果未来完成 | 结果在哪里 await/get/then？错误在哪里处理？ |
| 并发 | 多个任务在同一时间段推进 | 任务之间是否共享状态？如何协调？ |
| 并行 | 多个任务在同一时刻真正运行 | 是否使用多线程、多进程、多核？ |
| 阻塞 IO | 等待 IO 时占住线程 | 线程池是否会被耗尽？ |
| 非阻塞 IO | 等待 IO 时释放执行资源 | 是否依赖事件循环或 async runtime？ |

一句话区分：异步是调用方式，并发是任务组织方式，并行是执行能力。异步不一定并行，并发也不一定并行。

## 四语言并发模型概览

| 维度 | Java | Python | Rust | TypeScript |
|---|---|---|---|---|
| 常见同步调用 | 普通方法调用 | 普通函数调用 | 普通函数调用 | 普通函数调用 |
| 常见异步抽象 | `CompletableFuture`、Reactive、virtual threads | `asyncio` coroutine、`Future` | `Future`、`async fn`、Tokio | `Promise`、`async/await` |
| 常见并发手段 | Thread、ExecutorService、virtual threads | threading、multiprocessing、asyncio | thread、channel、Tokio task | event loop、Web Worker、Node worker_threads |
| 共享状态保护 | synchronized、Lock、ConcurrentHashMap | Lock、Queue、进程隔离 | ownership、Mutex、RwLock、Arc、channel | 单线程事件循环为主，worker 间消息传递 |
| 典型风险 | 线程泄漏、死锁、阻塞线程池 | GIL、阻塞事件循环、协程未 await | 生命周期、锁、Send/Sync 边界 | Promise 未处理、事件循环阻塞、竞态状态 |

## 同步调用怎么读

同步调用的特点是：当前代码会等待结果。

### Java

```java
User user = userService.findById(id);
sendEmail(user);
```

阅读重点：`sendEmail` 只有在 `findById` 返回后才执行。如果 `findById` 是阻塞数据库调用，当前线程会等待。

### Python

```python
user = user_service.find_by_id(user_id)
send_email(user)
```

阅读重点：普通函数调用默认同步。要追踪是否有网络、磁盘、数据库等阻塞 IO。

### Rust

```rust
let user = user_service.find_by_id(id)?;
send_email(&user)?;
```

阅读重点：`?` 会提前返回错误；这仍然是同步控制流，除非函数本身是 `async fn` 并且内部 `.await`。

### TypeScript

```ts
const user = findUser(id)
sendEmail(user)
```

阅读重点：如果 `findUser` 返回普通值，这是同步；如果返回 `Promise<User>`，调用点必须 `await` 或 `.then`。

## 异步调用怎么读

异步调用的特点是：调用后通常先得到一个任务、Future、Promise 或 coroutine，真正结果稍后完成。

### Java

```java
CompletableFuture<User> future = userService.findByIdAsync(id);
future.thenApply(user -> user.name()).exceptionally(error -> "unknown");
```

阅读重点：找 `thenApply`、`thenCompose`、`exceptionally`、`join`、`get`。`get` / `join` 会重新变成等待点。

### Python

```python
async def load_user(user_id: str) -> User:
    user = await user_service.find_by_id(user_id)
    return user
```

阅读重点：`async def` 调用后得到 coroutine；只有 `await`、`asyncio.run` 或任务调度后才会执行。

### Rust

```rust
async fn load_user(id: UserId) -> Result<User, Error> {
    let user = user_service.find_by_id(id).await?;
    Ok(user)
}
```

阅读重点：Rust 的 future 通常是惰性的，要被 runtime poll 才推进；`.await?` 同时表示等待和错误传播。

### TypeScript

```ts
async function loadUser(id: string): Promise<User> {
  const user = await userService.findById(id)
  return user
}
```

阅读重点：`async` 函数总是返回 `Promise`；错误会变成 rejected Promise。

## 并发怎么实现

### Java

常见方式：

- `Thread`：直接创建线程。
- `ExecutorService`：线程池管理任务。
- `CompletableFuture`：异步组合。
- virtual threads：让阻塞式代码以更低线程成本并发执行。

```java
ExecutorService pool = Executors.newFixedThreadPool(4);
Future<User> future = pool.submit(() -> userService.findById(id));
User user = future.get();
```

阅读重点：线程池大小、任务提交位置、`get` 等待点、异常封装、shutdown 是否执行。

### Python

常见方式：

- `threading`：适合 IO 并发，受 GIL 影响不适合 CPU 密集并行。
- `multiprocessing`：适合 CPU 密集任务。
- `asyncio`：适合大量 IO 并发。

```python
async def main(ids: list[str]) -> list[User]:
    tasks = [load_user(user_id) for user_id in ids]
    return await asyncio.gather(*tasks)
```

阅读重点：是否真的 `await` 了任务；是否有同步阻塞函数卡住事件循环；`gather` 的错误策略是什么。

### Rust

常见方式：

- `std::thread::spawn`：系统线程。
- `tokio::spawn`：异步任务。
- channel：任务间通信。
- `Arc<Mutex<T>>`：共享可变状态。

```rust
let handle = tokio::spawn(async move {
    load_user(id).await
});

let user = handle.await??;
```

阅读重点：`move` 捕获了什么所有权；`Send` 边界；两层 `?` 可能分别处理 join error 和业务 error。

### TypeScript

常见方式：

- `Promise.all`：并发等待多个异步任务。
- event loop：单线程调度异步 IO。
- Web Worker / Node `worker_threads`：真正并行执行 CPU 任务。

```ts
const users = await Promise.all(ids.map(id => loadUser(id)))
```

阅读重点：`map` 会立即创建多个 Promise；`Promise.all` 遇到一个 rejected 就整体 rejected；CPU 密集任务仍会阻塞事件循环。

## 共享状态怎么读

| 问题 | Java | Python | Rust | TypeScript |
|---|---|---|---|---|
| 多任务修改同一对象 | 需要锁或并发集合 | 需要 Lock、Queue 或避免共享 | 编译器会限制，常用 `Arc<Mutex<T>>` | 单线程内少见数据竞争，但异步状态顺序仍会错 |
| 任务间通信 | BlockingQueue、CompletableFuture | Queue、asyncio.Queue | channel | Promise、事件、消息通道 |
| 取消和超时 | Future cancel、timeout API | `asyncio.wait_for`、task cancel | timeout、abort handle | `AbortController`、timeout wrapper |

阅读共享状态时，优先问：

- 谁创建状态？
- 谁持有状态？
- 谁能修改状态？
- 修改是否被锁保护？
- 错误或取消时状态是否会保持一致？

## 常见误读

- 看到 `async` 就以为代码一定并行。
- 看到 `Promise` 就忘记处理 rejection。
- 在 Python `asyncio` 里调用阻塞函数，导致事件循环卡住。
- 在 Java 里提交任务后立刻 `get`，实际并没有获得多少并发收益。
- 在 Rust 里忽略 `move`、`Send`、`Arc<Mutex<T>>` 背后的所有权含义。
- 在 TypeScript 里用 `for await` 或普通 `for` 串行等待，却以为是并发。

## 阅读练习

同一需求：并发读取多个用户。

```java
List<CompletableFuture<User>> futures = ids.stream()
    .map(id -> userService.findByIdAsync(id))
    .toList();
List<User> users = futures.stream().map(CompletableFuture::join).toList();
```

```python
users = await asyncio.gather(*(load_user(user_id) for user_id in ids))
```

```rust
let tasks = ids.into_iter().map(|id| tokio::spawn(load_user(id)));
let users = futures::future::try_join_all(tasks).await?;
```

```ts
const users = await Promise.all(ids.map(id => loadUser(id)))
```

复盘问题：

- 哪段代码创建了任务？
- 哪段代码等待任务完成？
- 一个任务失败后整体行为是什么？
- 是否限制了并发数量？
- 是否存在共享可变状态？
