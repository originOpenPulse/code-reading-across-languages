# Java TheAlgorithms Reading Note

项目：[TheAlgorithms/Java](https://github.com/TheAlgorithms/Java)

语言：Java

阅读目标：用一个算法仓库练习 Java 工程结构、包组织、泛型、静态方法和测试入口的阅读方式。

## 仓库定位

这是一个算法和数据结构实现仓库。它适合做代码阅读训练，因为算法主题清晰，单个文件通常比较小，能把注意力集中在 Java 语法、类型和工程组织上。

## 工程入口

- 构建工具：Maven。
- 依赖声明：`pom.xml`。
- 源码位置：`src/`。
- 导航文件：`DIRECTORY.md`。
- 常见质量配置：checkstyle、PMD、SpotBugs 等配置文件。

## 阅读路径

1. 先读 `README.md` 和 `DIRECTORY.md`，选一个小算法。
2. 找到对应 `src/` 下的实现类。
3. 观察 class 是否只承载 static method，还是维护对象状态。
4. 找测试文件，确认边界条件。
5. 回到实现，看异常、数组越界、空输入如何处理。

## 类型观察

- Java 算法实现常用 `int[]`、`List<T>`、`Map<K, V>`。
- `int[]` 是数组，`List<Integer>` 是集合加装箱类型，运行时代价不同。
- 泛型在源码中增强类型约束，但运行时存在类型擦除。
- `null` 输入是否允许，需要看实现或测试。

## 控制流和错误流

- 很多算法实现走同步调用，没有异步复杂度。
- 错误通常通过异常、非法参数检查或测试约束表达。
- 如果没有显式校验，边界错误可能表现为 `IndexOutOfBoundsException` 或 `NullPointerException`。

## 抽象边界

算法仓库里的抽象通常比较轻：

- class 用作命名空间。
- static method 表达纯函数式算法。
- 泛型用于容器或可比较元素。

这和企业 Java 项目不同。企业项目里 interface、service、repository 会更重要。

## 运行时代价

- 注意数组复制、递归深度、集合装箱。
- `List<Integer>` 比 `int[]` 有更多对象和装箱成本。
- 递归算法要注意栈深度。

## 跨语言可对照发现

同一个排序算法在 Java 中经常体现为 class + static method；在 Python 中更可能是普通函数；在 Rust 中会暴露切片和可变借用；在 TypeScript 中会暴露数组和比较函数类型。

## 仍然不确定的问题

- 某个算法是否有完整边界测试，需要逐个查看测试文件。
- 算法实现是否追求教学清晰，还是性能最优，需要结合贡献规范判断。

