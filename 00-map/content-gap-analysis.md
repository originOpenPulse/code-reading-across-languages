# Content Gap Analysis

## 当前已经覆盖的能力

| 编号 | 主题 | 已有内容 | 对代码阅读的价值 |
|---|---|---|---|
| `00` | 高层地图 | 多语言共存原因、类型系统地图、阅读检查清单 | 建立整体方向 |
| `01` | 值和类型 | 基础类型、引用类型 | 看懂变量和值的含义 |
| `02` | 语法符号 | 括号、点号、箭头、`new`、变量声明 | 快速扫代码表面结构 |
| `03` | 控制流和并发 | 同步、异步、并发、并行 | 看懂代码如何执行和调度 |
| `04` | 运行时和内存 | GC、所有权、复制、生命周期、运行时代价 | 看懂值如何存活和释放 |
| `05` | 模块和生态 | 模块、包、构建、依赖、测试入口 | 看懂真实项目从哪里读起 |
| `06` | 阅读实验 | CLI、HTTP、Cache、Concurrent Worker | 用任务训练跨语言阅读 |
| `07` | 错误处理 | 异常、`Result`、`Option`、Promise rejection | 看懂失败如何传播和恢复 |
| `08` | 抽象和泛型 | class、interface、trait、protocol、generic | 看懂模块边界和复杂类型签名 |
| `09` | 测试调试日志 | 测试框架、断点、日志、行为反推 | 用证据验证代码理解 |
| `10` | 标准库和惯用写法 | 集合、字符串、时间、JSON、iterator/stream | 提升读代码速度 |

## 已补齐的关键缺口

### 1. 运行时和内存模型

原因：很多代码阅读问题不是“这个语法是什么”，而是“这个值在哪里、谁持有它、什么时候释放、有没有复制、会不会阻塞或占内存”。

需要覆盖：

- Java JVM、heap、stack、GC、对象引用。
- Python 对象模型、引用计数、GC、可变对象。
- Rust stack/heap、move、copy、borrow、lifetime、Drop。
- TypeScript/JavaScript engine、GC、event loop、对象引用。

状态：已作为 `04-runtime-and-memory/` 补充。

### 2. 模块、包、构建和生态

原因：真实项目不是孤立代码片段。读工程代码时，目录结构、依赖声明、入口文件、构建脚本、测试命令会直接决定阅读路径。

需要覆盖：

- Java package、Maven/Gradle、`src/main/java`、`src/test/java`。
- Python module/package、pip/Poetry、虚拟环境、`pyproject.toml`。
- Rust crate、module、Cargo、feature、workspace。
- TypeScript module、npm/pnpm、`tsconfig.json`、Vite/Node/browser。

状态：已作为 `05-modules-and-ecosystem/` 补充。

## 之后也很重要的主题

| 优先级 | 建议编号 | 主题 | 为什么重要 |
|---|---|---|---|
| 中 | `11` | 序列化、IO 和外部边界 | JSON、HTTP、DB、文件是类型失真的高发区 |
| 中 | `12` | 惯用写法和代码风格 | 同一逻辑在不同语言里有不同 idiom |
| 低 | `13` | 部署和运行环境 | 对读应用入口、配置、环境变量有帮助 |

## 推荐建设顺序

1. 先补 `11-io-and-boundaries`，系统化外部输入、序列化和校验。
2. 继续增加真实仓库阅读案例。
3. 将 lab 最小实现升级为可运行示例工程。
4. 补部署环境、配置和发布阅读专题。
5. 最后补讲解/面试题库。

## 当前项目定位是否需要调整

不需要大改。当前项目定位仍然是“跨语言代码阅读训练”，不是“语言大全”。补充内容要继续围绕一个标准：它是否帮助读者更快读懂真实工程代码。
