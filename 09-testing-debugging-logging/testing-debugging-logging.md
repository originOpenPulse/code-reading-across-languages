# Testing, Debugging And Logging

## 学习目标

学会从测试、调试和日志反推代码行为。真实项目里，README 和源码经常不够，测试告诉你“应该发生什么”，日志告诉你“运行时发生了什么”，调试器告诉你“此刻值是什么”。

## 总览对照

| 维度 | Java | Python | Rust | TypeScript |
|---|---|---|---|---|
| 常见测试框架 | JUnit、AssertJ、Mockito | pytest、unittest | built-in test、cargo test | Jest、Vitest、Node test |
| 测试位置 | `src/test/java` | `tests/`、同目录测试 | `#[cfg(test)]`、`tests/` | `*.test.ts`、`__tests__` |
| 运行命令 | `mvn test`、`gradle test` | `pytest` | `cargo test` | `npm test`、`pnpm test` |
| mock 风格 | Mockito、fake implementation | monkeypatch、mock、fixture | trait fake、test double | vi.fn、jest.fn、mock module |
| 日志 | SLF4J、Logback | logging、structlog | log、tracing | console、pino、winston |
| 调试入口 | IDE、jdb | pdb、IDE | rust-gdb、lldb、IDE | DevTools、Node inspector、IDE |

## 为什么测试对阅读重要

测试通常比实现更接近“需求说明”。读陌生代码时，如果直接读实现，很容易被细节淹没；先读测试，可以先知道输入、输出、边界和失败场景。

读测试时优先看：

- 测试名称描述了什么业务行为。
- arrange / act / assert 分别在哪里。
- 哪些输入被认为合法。
- 哪些边界被显式测试。
- 是否有异常、错误返回、异步失败测试。

## Java 怎么读

```java
@Test
void returnsEmptyWhenUserNotFound() {
    when(repository.findById("u1")).thenReturn(Optional.empty());

    Optional<User> user = service.loadUser("u1");

    assertThat(user).isEmpty();
}
```

阅读重点：

- `@Test` 标记测试入口。
- `when(...).thenReturn(...)` 通常是 mock 行为。
- `assertThat` 表达预期。
- 测试方法名往往比实现更像需求。
- Spring 项目要区分 unit test、slice test、integration test。

常见误读：看到 mock 测试通过，就以为真实依赖一定没问题。mock 只验证假设，不验证真实系统协作。

## Python 怎么读

```python
def test_returns_none_when_user_not_found(repository, service):
    repository.find_by_id.return_value = None

    user = service.load_user("u1")

    assert user is None
```

阅读重点：

- pytest fixture 可能来自同文件、`conftest.py` 或插件。
- `assert` 是测试断言，不是普通业务控制流。
- monkeypatch 和 mock 会改变运行时依赖。
- 参数化测试通常覆盖多个输入场景。

常见误读：找不到 fixture 定义时就以为对象凭空出现。pytest 会自动注入同名 fixture。

## Rust 怎么读

```rust
#[test]
fn returns_none_when_user_not_found() {
    let repository = FakeRepository::empty();
    let service = UserService::new(repository);

    let user = service.load_user(UserId::from("u1"));

    assert!(user.is_none());
}
```

阅读重点：

- `#[test]` 标记测试函数。
- `cargo test` 会编译并运行测试。
- `#[cfg(test)]` 下的代码只在测试配置编译。
- fake implementation 常通过 trait 实现注入。
- `assert_eq!`、`assert!` 失败时会显示上下文。

常见误读：忽略测试代码也是 Rust 编译约束的一部分。测试 fake 同样必须满足 trait bound 和所有权规则。

## TypeScript 怎么读

```ts
it("returns null when user is not found", async () => {
  repository.findById.mockResolvedValue(null)

  const user = await service.loadUser("u1")

  expect(user).toBeNull()
})
```

阅读重点：

- `it` / `test` 是行为入口。
- `mockResolvedValue` 表示异步成功返回。
- `await` 缺失可能导致测试误通过。
- 类型测试和运行时测试要分开看。
- 前端项目还要区分 unit、component、e2e。

常见误读：只看 `expect`，不看 mock 设置。mock 设置决定了测试世界里的事实。

## 日志怎么读

| 问题 | 阅读重点 |
|---|---|
| 这条日志在哪一层打印 | controller、service、repository、worker |
| 日志级别是什么 | debug、info、warn、error |
| 是否包含上下文 | user id、request id、task id、error cause |
| 是否重复打印 | 同一个错误是否在多层被重复记录 |
| 是否吞掉异常 | 只 log 不 throw 是否改变错误传播 |

日志不是装饰，它是运行时证据。读代码时看到日志要问：这条日志是为了观测业务事件、定位异常，还是掩盖没有处理的错误？

## 调试怎么读

调试不是只会打断点。高质量调试要带着假设进入：

1. 先写下你认为变量应该是什么。
2. 在输入进入边界处打断点。
3. 在分支判断前打断点。
4. 在错误转换前打断点。
5. 对比实际值和预期值。

## 常见误读

- 只读实现，不读测试，导致不知道边界行为。
- 只看测试名，不看 fixture 和 mock。
- 看到日志就以为错误已处理。
- 异步测试忘记 `await`，导致测试没有真正等待结果。
- 只调试 happy path，不调试失败分支。

## 阅读练习

选择一个真实仓库中的测试文件，回答：

- 这个测试验证了哪个业务行为？
- 输入数据在哪里创建？
- 依赖是 mock、fake，还是真实对象？
- 失败场景是否被覆盖？
- 如果测试失败，最可能是哪一层出错？

