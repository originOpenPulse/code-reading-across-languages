# Minimal Implementations

这份文档给 `lab-plan.md` 提供四语言最小实现片段。它们不是完整工程，而是用最少代码展示同一需求在 Java、Python、Rust、TypeScript 中的典型表达方式。

## Lab 01: CLI Parser

目标：读取 `--name Alice`，缺失时返回错误。

### Java

```java
static String parseName(String[] args) {
    for (int i = 0; i < args.length - 1; i++) {
        if ("--name".equals(args[i])) {
            return args[i + 1];
        }
    }
    throw new IllegalArgumentException("missing --name");
}
```

阅读重点：数组访问要防越界；错误通过异常传播。

### Python

```python
def parse_name(args: list[str]) -> str:
    if "--name" not in args:
        raise ValueError("missing --name")
    index = args.index("--name")
    try:
        return args[index + 1]
    except IndexError as exc:
        raise ValueError("missing name value") from exc
```

阅读重点：list 是动态集合；异常可以用 `from` 保留原始上下文。

### Rust

```rust
fn parse_name(args: &[String]) -> Result<&str, String> {
    let index = args.iter().position(|arg| arg == "--name")
        .ok_or("missing --name".to_string())?;
    args.get(index + 1)
        .map(|s| s.as_str())
        .ok_or("missing name value".to_string())
}
```

阅读重点：缺失值用 `Option`，业务失败转成 `Result`。

### TypeScript

```ts
function parseName(args: string[]): string {
  const index = args.indexOf("--name")
  if (index < 0) throw new Error("missing --name")
  const value = args[index + 1]
  if (!value) throw new Error("missing name value")
  return value
}
```

阅读重点：数组越界得到 `undefined`，需要显式判断。

## Lab 02: HTTP Client

目标：异步读取用户，并处理状态码失败。

### Java

```java
CompletableFuture<User> loadUser(HttpClient client, URI uri) {
    HttpRequest request = HttpRequest.newBuilder(uri).GET().build();
    return client.sendAsync(request, HttpResponse.BodyHandlers.ofString())
        .thenApply(response -> {
            if (response.statusCode() != 200) {
                throw new CompletionException(
                    new IllegalStateException("bad status: " + response.statusCode())
                );
            }
            return parseUser(response.body());
        });
}
```

阅读重点：异步错误会进入 `CompletableFuture` 的异常通道。

### Python

```python
async def load_user(session, url: str) -> User:
    async with session.get(url) as response:
        if response.status != 200:
            raise RuntimeError(f"bad status: {response.status}")
        payload = await response.json()
        return User(**payload)
```

阅读重点：`async with` 管理连接资源；外部 JSON 仍需校验。

### Rust

```rust
async fn load_user(client: &reqwest::Client, url: &str) -> Result<User, reqwest::Error> {
    let response = client.get(url).send().await?.error_for_status()?;
    response.json::<User>().await
}
```

阅读重点：`.await?` 同时表达等待和错误传播。

### TypeScript

```ts
async function loadUser(url: string): Promise<User> {
  const response = await fetch(url)
  if (!response.ok) throw new Error(`bad status: ${response.status}`)
  return await response.json() as User
}
```

阅读重点：`as User` 不做运行时校验，真实项目应配 schema validation。

## Lab 03: Cache

目标：实现一个带过期时间的内存缓存。

### Java

```java
record Entry<V>(V value, long expiresAt) {}

class TtlCache<V> {
    private final Map<String, Entry<V>> data = new HashMap<>();

    void put(String key, V value, long ttlMillis) {
        data.put(key, new Entry<>(value, System.currentTimeMillis() + ttlMillis));
    }

    Optional<V> get(String key) {
        Entry<V> entry = data.get(key);
        if (entry == null || entry.expiresAt() < System.currentTimeMillis()) {
            return Optional.empty();
        }
        return Optional.of(entry.value());
    }
}
```

阅读重点：普通 `HashMap` 非线程安全；并发场景需换并发集合或加锁。

### Python

```python
import time

class TtlCache:
    def __init__(self) -> None:
        self._data: dict[str, tuple[object, float]] = {}

    def put(self, key: str, value: object, ttl: float) -> None:
        self._data[key] = (value, time.time() + ttl)

    def get(self, key: str) -> object | None:
        item = self._data.get(key)
        if item is None:
            return None
        value, expires_at = item
        return value if expires_at >= time.time() else None
```

阅读重点：返回 `None` 同时可能表示未命中或缓存值本身为 `None`，真实项目要避免语义混淆。

### Rust

```rust
use std::collections::HashMap;
use std::time::{Duration, Instant};

struct Entry<V> {
    value: V,
    expires_at: Instant,
}

struct TtlCache<V> {
    data: HashMap<String, Entry<V>>,
}

impl<V> TtlCache<V> {
    fn get(&self, key: &str) -> Option<&V> {
        let entry = self.data.get(key)?;
        (entry.expires_at >= Instant::now()).then_some(&entry.value)
    }
}
```

阅读重点：返回 `Option<&V>` 是借用缓存中的值，不转移所有权。

### TypeScript

```ts
class TtlCache<V> {
  private data = new Map<string, { value: V; expiresAt: number }>()

  put(key: string, value: V, ttlMs: number): void {
    this.data.set(key, { value, expiresAt: Date.now() + ttlMs })
  }

  get(key: string): V | undefined {
    const entry = this.data.get(key)
    if (!entry || entry.expiresAt < Date.now()) return undefined
    return entry.value
  }
}
```

阅读重点：`undefined` 是未命中信号；对象内部仍可变。

## Lab 04: Concurrent Worker

目标：并发处理多个任务，并汇总结果。

### Java

```java
List<CompletableFuture<Result>> futures = tasks.stream()
    .map(task -> CompletableFuture.supplyAsync(() -> handle(task), pool))
    .toList();

List<Result> results = futures.stream()
    .map(CompletableFuture::join)
    .toList();
```

阅读重点：`supplyAsync` 创建任务，`join` 是等待点；异常会被包装。

### Python

```python
async def run_all(tasks: list[Task]) -> list[Result]:
    return await asyncio.gather(*(handle(task) for task in tasks))
```

阅读重点：`gather` 创建并发等待；一个任务失败时整体行为要看参数设置。

### Rust

```rust
let handles = tasks.into_iter()
    .map(|task| tokio::spawn(async move { handle(task).await }));

let results = futures::future::try_join_all(handles).await?;
```

阅读重点：`async move` 捕获所有权；可能同时有 join error 和业务 error。

### TypeScript

```ts
const results = await Promise.all(tasks.map(task => handle(task)))
```

阅读重点：`map` 立即启动多个异步操作；任一 rejected 会让 `Promise.all` rejected。

