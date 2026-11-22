## TOC 🚀

| toc         | en                      | zh           |
| ----------- | ----------------------- | ------------ |
| algo        | algorithm               | 算法         |
| ai          | intelligence            | 人工智能     |
| *attach*    | attachments             | 附件         |
| db          | databases               | 数据库       |
| econ        | economics               | 经济学       |
| hw          | hardware                | 体系架构     |
| langs       | languages               | 编程与编译   |
| math        | mathematics             | 数学         |
| net         | networking              | 网络         |
| os          | operating system        | 操作系统     |
| robo        | robotics system         | 机器人       |
| sec         | security                | 网络安全     |
| tools       | dev tools               | 开发工具     |
| vision      |                         | 视觉         |

## License

本仓库中的原创内容均采用 CC BY 4.0 许可证授权。您可自由使用，但须保留署名。

部分文件可能包含受其他许可证或权利约束的第三方内容，此类内容以文件内的具体说明为准。

## Workflow

笔记库采用 Typst + Markdown 混合排版，最终输出格式为 html。
1. Markdown 使用 [cmrak](https://github.com/jay-waves/cmrak) 
2. Typst 使用 [ypst](https://github.com/jay-waves/ypst)
3. 所有图片附件存放在独立的 [assets 分支](https://github.com/jay-waves/notes/tree/assets)。
    我通常将它放在 `attach/img` 作为 GIT Worktree 使用。
4. 欢迎参观我[个人主页](https://jay-waves.cn)。欢迎通过 Issues 和邮件和我交流。

## Guidelines

- 语言简洁、严谨、准确、逻辑清晰。尽最大努力保持简洁。
- *斜体*的使用：新名词，需要强调的概念等。
- **粗体**的使用：重点强调，突出逻辑。
- 标题级别从二级开始，避免出现四级以下标题，保持层级扁平和简洁。
- 文章篇幅不宜过长，5 个以内三级标题为宜。
- 为了排版美观，不再要求中文强制使用英文标点，但混排时优先使用英文标点。
- 中文（全角）和任意半角符号间应隔一个半角空格，括号内侧除外。
- 行长度尽量控制在 100 显示宽度以内。

### Markdown

- 使用严格断行
- 使用严格 `[]()` 链接与图片引用格式。
- 允许的 Markdown 扩展语法：HTML、Table、Katex、Footnote、YAML Preamble 
- 全角标点符号应位于 Markdown 标记之外，如 **粗体之后再逗号**，避免渲染异常。
- 可以使用 Mermaid 流程图，但是不保证样式稳定。
- 文内标题在片段链接时采用 slugified 模式，如 `Hello World` 记为 `#hello-world`

### Naming

- 普通目录及文件：用 `-` 作为连字符，*尽可能减少空格，全小写* 
- 源码目录及文件：遵循编程语言规范，通常使用 `_` 作为连字符
- 无空格

### Coding

详见 [个人代码风格描述](attach/personal-coding-styles.md)

- C 代码使用 Linux Kernel 风格
- Go 代码使用 Google 风格.
- C++ 代码使用标准库风格, 即全小写.
- Python 使用 pep8-style 风格.
- 避免过深缩进。
- 函数不超过 20 行。
- 函数式风格，默认纯函数和不可变数据，精简中间状态。
- 代码行长度控制在 100 可视字符以内，全角近似认为两字符。
- 立刻优化和测试性能，不要指望重构。
- 较少不必要的细节，文档、注释、测试、分析集中在一起。
- README 是集中索引，信息渐进式披露。

### Charts

- 使用 [Paul Tol Muted](https://sronpersonalpages.nl/~pault/) 风格的色彩。低饱和度、有灰阶区分度。
- 折线图：
    - 数据点使用不同符号区分数据系列。
    - 数据点使用空心描边样式。

### Reference

- 仓库整体使用 [CC-BY](license.md) 许可证，部分摘录使用特殊版权许可的，在文章开头标明
- 引用格式：`[Bjarne Stroustrup, 2014, p22]`, `@yayvyn2012` 皆可，可缩写。
- 完整引用信息：`BIBLIO.bib` 文件中，以及文末 `Reference` 节。

### Attachments 

* 图片附件存放在 `attach/img/`，文件名以主题为前缀，并与引用它们的笔记一起提交。
* 图片如有版权信息，同样需要著名来源, 形式如：

```html
![foo, 2008](xxx/yyy)

<figure>
    <img src="xxx/yyy">
  <figcaption>
    Source: <a href="https://xxxx">@foo2008</a>
  </figcaption>
</figure>
```


