# Glossary

这份术语表用于统一项目中的中英文表达。不同语言社区对同一个词可能有不同习惯，阅读时优先理解概念，不要只背中文翻译。

| 术语 | 中文理解 | 阅读代码时的含义 |
|---|---|---|
| primitive type | 基础类型 | 通常表示数字、布尔、字符等小值，但各语言边界不同 |
| reference type | 引用类型 | 变量保存对象引用、绑定或借用，而不是简单值本身 |
| value | 值 | 程序中被传递、存储、计算的东西 |
| object | 对象 | 带状态和行为的数据实体，可能是 class instance、dict、struct、object literal |
| binding | 绑定 | 名字和某个值或对象之间的关系 |
| mutability | 可变性 | 值或对象状态是否允许被修改 |
| ownership | 所有权 | 谁负责持有和释放一个值，Rust 中尤其关键 |
| borrow | 借用 | 临时访问一个值，不取得所有权 |
| lifetime | 生命周期 | 值或引用保持有效的范围 |
| GC | 垃圾回收 | 运行时自动回收不再可达对象的机制 |
| stack | 栈 | 常用于函数调用帧和部分局部值 |
| heap | 堆 | 常用于动态分配对象 |
| generic | 泛型 | 用类型参数表达可复用代码 |
| interface | 接口 | 描述能力边界或对象形状，Java 和 TS 含义不同 |
| trait | trait | Rust 中表达共享行为和约束的机制 |
| protocol | 协议 | Python 类型系统中描述结构化能力的方式 |
| exception | 异常 | 通过非普通返回路径传播错误 |
| checked exception | 受检异常 | Java 中需要声明或捕获的异常 |
| unchecked exception | 非受检异常 | Java 中运行时异常为主，不强制声明 |
| Result | 结果类型 | Rust 中常用 `Result<T, E>` 显式表达成功或失败 |
| Option | 可选类型 | Rust 中常用 `Option<T>` 显式表达有值或无值 |
| Promise | Promise | TypeScript/JS 中表示未来完成或失败的异步结果 |
| Future | Future | 表示未来完成的计算，Java/Rust/Python 中细节不同 |
| async runtime | 异步运行时 | 推进异步任务执行的运行环境，如 Tokio、asyncio、JS event loop |
| event loop | 事件循环 | 调度回调、任务和异步 IO 的循环机制 |
| module | 模块 | 代码组织和命名边界 |
| package | 包 | 发布、依赖或命名单位，语言间含义不同 |
| crate | crate | Rust 的编译和发布单元 |
| polymorphism | 多态 | 同一调用通过不同实现产生不同行为 |
| dynamic dispatch | 动态分发 | 运行时决定具体调用哪个实现 |
| static dispatch | 静态分发 | 编译期决定具体调用哪个实现 |
| type bound | 类型约束 | 泛型参数必须满足的能力要求 |
| DTO | 数据传输对象 | 用于跨层或跨服务传递数据的对象形状 |
| schema | 数据模式 | 对外部数据结构的声明或校验规则 |
| unit test | 单元测试 | 验证小范围函数、类或模块行为的测试 |
| integration test | 集成测试 | 验证多个模块或外部边界协作的测试 |
| fixture | 测试夹具 | 测试前准备的数据、对象或环境 |
| mock | 模拟对象 | 替代真实依赖，验证调用或控制返回 |
| assertion | 断言 | 测试中表达预期结果的检查 |
| logging | 日志 | 运行时记录上下文、状态和错误的机制 |
| breakpoint | 断点 | 调试器暂停程序执行的位置 |
| iterator | 迭代器 | 按顺序产生值的抽象 |
| stream | 流 | Java 中常见的集合流水线处理抽象，也可泛指数据流 |
| idiom | 惯用写法 | 某语言社区通常推荐或常见的表达方式 |
