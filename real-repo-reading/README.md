# Real Repository Reading

这个目录用于把前面的概念落到真实 GitHub 仓库阅读中。目标不是完整读完一个大仓库，而是训练“如何快速定位入口、类型、调用链、错误流和工程结构”。

## 推荐案例

| 语言 | 仓库 | 阅读目标 | 建议入口 |
|---|---|---|---|
| Java | [TheAlgorithms/Java](https://github.com/TheAlgorithms/Java) | 读 Maven 工程、包结构、泛型和测试 | `pom.xml`、`src/`、`DIRECTORY.md` |
| Python | [TheAlgorithms/Python](https://github.com/TheAlgorithms/Python) | 读 Python 模块、函数式实现、动态类型和测试 | `README.md`、`DIRECTORY.md`、算法目录 |
| Rust | [rust-lang/rustlings](https://github.com/rust-lang/rustlings) | 读 Cargo 工程、练习组织、错误提示和 CLI | `Cargo.toml`、`src/`、`exercises/` |
| TypeScript | [type-challenges/type-challenges](https://github.com/type-challenges/type-challenges) | 读 TS 类型系统、题目组织和类型测试 | `questions/`、`guides/`、`package.json` |
| Multi-language | [TheAlgorithms](https://github.com/TheAlgorithms) 系列 | 用同一算法横向比较四语言写法 | 各语言 `DIRECTORY.md` 和同名算法 |

## 已有样例笔记

- `java-thealgorithms-note.md`
- `python-thealgorithms-note.md`
- `rust-rustlings-note.md`
- `typescript-type-challenges-note.md`

## 阅读流程

1. 先读 README，判断项目目的和使用方式。
2. 读依赖文件，确认语言版本、工具链和主要框架。
3. 找入口：CLI、library、test、main、package export。
4. 找一个小功能，不要从最大模块开始。
5. 用 `templates/code-reading-note.md` 记录类型、错误、调用链、运行时代价。
6. 对照本项目的 `00-map/reading-checklist.md` 做复盘。

## 案例任务

### Java: TheAlgorithms/Java

任务：选择一个排序算法，阅读它的实现和测试。

关注：

- class 和 static method 如何组织算法。
- 泛型是否参与实现。
- Maven 和测试如何定位代码。
- Java 集合和数组操作的差异。

### Python: TheAlgorithms/Python

任务：选择同一个排序算法，阅读 Python 实现。

关注：

- 函数参数是否有类型注解。
- list 是否原地修改。
- 异常或非法输入如何处理。
- doctest 或 pytest 如何说明行为。

### Rust: rustlings

任务：阅读一个关于 ownership 或 error handling 的 exercise。

关注：

- 编译错误如何引导学习。
- `Result`、`Option`、borrow checker 如何影响代码结构。
- Cargo workspace 和 exercises 如何组织。

### TypeScript: type-challenges

任务：阅读一个 easy 或 medium 类型挑战。

关注：

- 测试如何验证类型。
- `type`、`interface`、conditional type 如何组合。
- 类型层逻辑和运行时逻辑的差异。

## 输出要求

每次真实仓库阅读至少产出：

- 仓库定位。
- 入口和目录结构。
- 一个具体功能的调用链。
- 类型和错误处理观察。
- 一个“跨语言可对照”的发现。
- 一个仍然不确定的问题。
