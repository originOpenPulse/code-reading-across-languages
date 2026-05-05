# SOP for Language Reading

面向 Java、Python、Rust、TypeScript 的跨语言代码阅读训练项目。

这个项目的目标不是把四门语言都从零学一遍，而是建立 high-level 代码阅读能力：看到一段陌生代码时，能快速判断类型、抽象边界、运行时模型、错误处理方式、工程约束，以及作者为什么选择这种写法。

## 定位

这是一个面向工程代码阅读的学习项目，不是语法大全、面试题库或单语言教程。

本项目关注三件事：

- 横向比较：同一个概念在 Java、Python、Rust、TypeScript 中分别如何表达。
- 设计动机：语言特性解决了什么痛点，又引入了什么取舍。
- 阅读方法：看到真实项目时，如何从符号、类型、调用链、运行时、模块结构逐层理解代码。

## 适合人群

- 已经学过至少一门编程语言，想提升跨语言代码阅读能力的人。
- 需要在多语言项目中读代码、做 code review、排查问题的工程师。
- 想理解 Java、Python、Rust、TypeScript 类型系统和工程风格差异的学习者。
- 正在从“会写语法”过渡到“能读懂真实仓库”的开发者。

## 核心问题

- Java、Python、Rust、TypeScript 的基础类型和引用类型有哪些相同点和差异？
- 静态类型、动态类型、渐进式类型、所有权类型系统分别解决什么痛点？
- 为什么不同语言会做出不同设计，而不是由一门语言统一天下？
- 读代码时，应该优先看类型、数据流、控制流、错误流，还是模块边界？
- 如何把语言学习从“会写语法”提升到“能读懂工程代码”？

## 项目结构

```text
.
├── .github/
│   ├── PULL_REQUEST_TEMPLATE.md
│   └── workflows/
│       └── docs.yml
├── README.md
├── research/
│   └── github-projects-comparison.md
├── 00-map/
│   ├── content-gap-analysis.md
│   ├── glossary.md
│   ├── why-many-languages.md
│   ├── reading-checklist.md
│   └── type-system-map.md
├── 01-values-and-types/
│   ├── primitives.md
│   └── references.md
├── 02-syntax-and-symbols/
│   └── symbols-and-declarations.md
├── 03-control-flow-and-concurrency/
│   └── async-sync-concurrency.md
├── 04-runtime-and-memory/
│   └── runtime-memory-model.md
├── 05-modules-and-ecosystem/
│   └── modules-build-ecosystem.md
├── 06-code-reading-labs/
│   ├── lab-plan.md
│   └── minimal-implementations.md
├── 07-error-handling/
│   └── error-handling.md
├── 08-abstraction-and-generics/
│   └── abstraction-and-generics.md
├── 09-testing-debugging-logging/
│   └── testing-debugging-logging.md
├── 10-standard-library-and-idioms/
│   └── standard-library-and-idioms.md
├── real-repo-reading/
│   ├── java-thealgorithms-note.md
│   ├── python-thealgorithms-note.md
│   ├── rust-rustlings-note.md
│   ├── typescript-type-challenges-note.md
│   └── README.md
├── scripts/
│   └── check-docs.ps1
├── CONTRIBUTING.md
├── LICENSE
├── QUALITY.md
├── ROADMAP.md
└── templates/
    ├── language-comparison-card.md
    └── code-reading-note.md
```

## 学习路线

1. 先读 `research/github-projects-comparison.md`，确认已有项目覆盖了什么、缺口在哪里。
2. 再读 `00-map/why-many-languages.md`，建立多语言共存的高层解释。
3. 用 `00-map/content-gap-analysis.md` 理解当前内容地图和后续扩展优先级。
4. 用 `00-map/glossary.md` 统一术语，再用 `00-map/type-system-map.md` 建立类型系统地图。
5. 用 `01-values-and-types/primitives.md` 从基础类型开始横向比较。
6. 用 `01-values-and-types/references.md` 理解对象、引用、借用和结构类型。
7. 用 `02-syntax-and-symbols/symbols-and-declarations.md` 掌握括号、点号、箭头、`new`、变量声明等代码表面符号。
8. 用 `03-control-flow-and-concurrency/async-sync-concurrency.md` 理解同步调用、异步调用、并发和并行。
9. 用 `04-runtime-and-memory/runtime-memory-model.md` 理解 GC、所有权、生命周期、复制和运行时代价。
10. 用 `05-modules-and-ecosystem/modules-build-ecosystem.md` 理解目录结构、模块、包管理、构建、测试和生态约定。
11. 用 `07-error-handling/error-handling.md` 理解异常、`Result`、`Option`、Promise rejection 和错误边界。
12. 用 `08-abstraction-and-generics/abstraction-and-generics.md` 理解 class、interface、trait、protocol、generic 和多态。
13. 用 `09-testing-debugging-logging/testing-debugging-logging.md` 学会从测试、日志和调试线索反推代码行为。
14. 用 `10-standard-library-and-idioms/standard-library-and-idioms.md` 提升标准库、集合 API 和惯用写法识别速度。
15. 按 `06-code-reading-labs/lab-plan.md` 做同一需求的四语言阅读训练，再读 `06-code-reading-labs/minimal-implementations.md` 对照最小实现。
16. 用 `real-repo-reading/README.md` 选择真实仓库，并用 `templates/code-reading-note.md` 做阅读记录。

## 输出标准

完成一个主题时，至少应产出：

- 一张四语言对比表。
- 一组最小代码样例。
- 一份“这个设计解决什么痛点”的解释。
- 一份代码阅读检查清单。
- 一个真实仓库片段阅读笔记。

## 内容质量标准

每篇主题文档都应尽量包含：

- 一张 Java / Python / Rust / TypeScript 对照表。
- 一段“这个概念解决什么痛点”的解释。
- 每门语言至少一个最小代码样例。
- 读真实代码时的检查问题。
- 常见误读或易混点。
- 可继续扩展的练习题。

更多规范见 `QUALITY.md`。

## 路线图

当前已覆盖 `00` 到 `10` 的核心阅读路径。后续优先补充 IO 边界、可运行 lab 工程和更多真实仓库阅读案例。

详细计划见 `ROADMAP.md`。

## 贡献

欢迎补充章节、修正概念、增加真实项目阅读案例。提交前请阅读 `CONTRIBUTING.md` 和 `QUALITY.md`。
