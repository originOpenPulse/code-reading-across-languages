# Modules, Build And Ecosystem

## 学习目标

理解真实项目从哪里读起：入口、目录结构、模块系统、依赖声明、构建工具、测试命令和生态约定。代码阅读不只是读函数，也要读工程组织。

## 总览对照

| 维度 | Java | Python | Rust | TypeScript |
|---|---|---|---|---|
| 模块单位 | package、class、module | module、package | crate、module | file module、package |
| 常见构建工具 | Maven、Gradle | pip、Poetry、uv、setuptools | Cargo | npm、pnpm、yarn、Vite、tsc |
| 依赖文件 | `pom.xml`、`build.gradle` | `pyproject.toml`、`requirements.txt` | `Cargo.toml` | `package.json`、`pnpm-lock.yaml` |
| 常见源码目录 | `src/main/java` | 包目录、`src/` | `src/lib.rs`、`src/main.rs` | `src/` |
| 常见测试目录 | `src/test/java` | `tests/` | `tests/`、`#[cfg(test)]` | `tests/`、`__tests__`、`*.test.ts` |
| 入口 | `main`、Spring Boot app | `__main__`、CLI entrypoint | `main.rs`、binary target | `main.ts`、Node entry、browser entry |

## Java 项目怎么读

常见结构：

```text
pom.xml
src/
  main/
    java/
    resources/
  test/
    java/
```

阅读重点：

- 先看 `pom.xml` 或 `build.gradle`，确认框架、依赖和 Java 版本。
- 再找 `main` 方法或 Spring Boot `Application` 类。
- package 路径通常对应目录结构。
- interface、service、repository、controller 常常表达分层架构。
- 测试通常在 `src/test/java`，可反推业务行为。

常见 import：

```java
import java.util.List;
import com.example.user.UserService;
```

读法：`java.*` 多是标准库；`com.example.*` 多是项目内或组织内代码。

## Python 项目怎么读

常见结构：

```text
pyproject.toml
src/
  app/
tests/
```

阅读重点：

- 先看 `pyproject.toml`、`requirements.txt` 或 lock 文件。
- 找 CLI entrypoint、`if __name__ == "__main__"`、Web app 初始化位置。
- `import x` 可能来自标准库、第三方库，也可能来自本项目。
- Python 项目结构灵活，必须结合运行命令和测试看入口。
- 类型检查可能依赖 mypy、pyright、ruff 等工具配置。

常见 import：

```python
from app.user.service import UserService
```

读法：从包路径反推目录和模块边界。

## Rust 项目怎么读

常见结构：

```text
Cargo.toml
src/
  main.rs
  lib.rs
  user.rs
tests/
```

阅读重点：

- 先看 `Cargo.toml`，确认 crate 类型、依赖、features。
- `src/main.rs` 是 binary 入口，`src/lib.rs` 是 library 入口。
- `mod` 声明决定模块是否进入编译单元。
- `use` 只是把路径引入当前作用域，不等于创建模块。
- feature flag 会改变实际编译的代码路径。

常见 use：

```rust
use crate::user::UserService;
use std::collections::HashMap;
```

读法：`crate::` 是当前 crate，`std::` 是标准库。

## TypeScript 项目怎么读

常见结构：

```text
package.json
tsconfig.json
src/
  main.ts
  App.tsx
tests/
```

阅读重点：

- 先看 `package.json` 的 scripts、dependencies、devDependencies。
- 再看 `tsconfig.json`，确认 strict、module、target、path alias。
- 前端项目找 `main.ts`、router、store、API client。
- Node 项目找 `bin`、`main`、`exports` 或 server entry。
- 类型可能来自源码、`@types/*`、生成文件或 schema。

常见 import：

```ts
import { UserService } from "@/user/service"
```

读法：`@/` 往往是 path alias，需要看 `tsconfig.json` 或构建配置。

## 依赖怎么读

| 问题 | Java | Python | Rust | TypeScript |
|---|---|---|---|---|
| 依赖在哪里 | `pom.xml` / Gradle | `pyproject.toml` / requirements | `Cargo.toml` | `package.json` |
| 锁文件 | `pom.xml` 间接锁定较弱，Gradle 可锁 | lock 文件视工具而定 | `Cargo.lock` | `package-lock` / `pnpm-lock` |
| 版本风险 | 传递依赖冲突 | 环境不一致 | feature 和版本解析 | 依赖树庞大、类型包漂移 |
| 阅读重点 | framework 和 starter | runtime deps vs dev deps | features、crate 类型 | scripts、module type、build tool |

## 构建和测试命令

| 语言 | 常见命令 | 阅读价值 |
|---|---|---|
| Java | `mvn test`、`mvn package`、`gradle test` | 确认模块、测试、打包方式 |
| Python | `pytest`、`python -m module`、`poetry run` | 确认入口和导入路径 |
| Rust | `cargo test`、`cargo run`、`cargo clippy` | 确认 crate、features、编译约束 |
| TypeScript | `npm test`、`npm run build`、`tsc --noEmit` | 确认类型检查、构建和测试链路 |

## 真实项目阅读顺序

1. 读 README：项目目的、运行方式、核心概念。
2. 读依赖文件：确认语言版本、框架和主要库。
3. 读入口文件：找到程序从哪里开始。
4. 读目录结构：判断模块边界和分层方式。
5. 读测试：用测试理解预期行为。
6. 读核心类型：找到领域对象、接口、trait、schema。
7. 读调用链：从入口沿着业务流程向下走。

## 常见误读

- 只读源码，不读构建文件，导致不知道代码实际如何运行。
- 把 import 当作业务依赖，而不区分标准库、第三方库和项目内模块。
- 忽略 lock 文件和版本，导致本地行为和项目作者环境不同。
- 不看测试，直接猜业务行为。
- 不看配置，漏掉 path alias、feature flag、环境变量和代码生成。

## 阅读练习

拿到一个陌生仓库时，先回答：

- 这是 library、CLI、web service、frontend app，还是 mixed workspace？
- 入口文件在哪里？
- 依赖文件在哪里？
- 测试如何运行？
- 项目内部模块如何命名？
- 哪些依赖决定了主要架构？

