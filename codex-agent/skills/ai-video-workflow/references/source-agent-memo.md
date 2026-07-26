# 母版 Project 后期转化 Agent 备忘录

## 1. 当前系统定位

当前的 **母版 Project + 具体 Project** 工作流，是 AI 视频创作 Agent 的前期设计版本。

它现在还不是工程化 Agent，因为它暂时不自动调用外部工具、不自动读写项目文件、不自动提交图片或视频生成任务，也不管理真实任务队列。

当前阶段的核心目标是：

```text
先把 AI 视频创作流程拆清楚，形成稳定、可复用、可检查的规则体系。
```

也就是说，当前系统主要做三件事：

```text
- 沉淀创作流程
- 固定项目隔离方式
- 为后续 Agent / Skills / MCP / 工具调用做结构准备
```

---

## 2. 当前系统和 Agent 架构的对应关系

一个完整 Agent 通常包含：

```text
目标输入
上下文管理
任务规划
Skills / 方法库
Tools / 工具调用
Memory / 记忆
权限边界
执行结果检查
复盘与更新
```

当前系统已经对应了其中大部分非工具层内容。

| Agent 结构 | 当前对应设计 |
|---|---|
| 目标输入 | 具体 Project 的灵感、Brief、参考图、客户需求 |
| 上下文管理 | 每个具体 Project 独立保存项目资料 |
| 长期方法库 | 母版 Project |
| Skills / 工作流能力 | 01–08 各阶段规则文件（其中 `08_发布准备规则.md` 为发布准备规则） |
| 项目启动逻辑 | 09_具体Project启动模板.md |
| 候选经验采集 | 98_阶段复盘经验采集规则.md |
| 复盘与规则更新 | 10_项目复盘与母版更新规则.md |
| 版本维护 | 99_母版更新日志.md |
| 项目侧记录 | 具体 Project 的 99_项目日志.md |
| 权限与边界 | 00_总工作准则.md |
| 工具调用 | 当前暂未接入，后期可接 MCP / API / 自动化工具 |

所以，当前系统不是普通文档整理，而是在提前完成 Agent 的 **规则拆分、流程拆分、上下文隔离和能力模块化**。

---

## 3. 当前各文件未来如何转化

### 3.1 转为 Agent 主指令

```text
00_总工作准则.md
```

未来更适合转为 Agent 的：

```text
- System Prompt
- 总行为准则
- 项目隔离规则
- 权限边界说明
- 全局工作原则
```

它不适合作为单独 Skill，因为它不执行某一个具体任务，而是规定整个 Agent 的行为边界。

---

### 3.2 转为 Skills

以下文件最适合转成 Skills：

```text
01_创意开发规则.md
02_剧本规则.md
03_分镜头脚本规则.md
04_资产规划与设定规则.md
05_视觉资产Prompt规则.md
06_分镜图Prompt规则.md
07_视频Prompt规则.md
08_发布准备规则.md
10_项目复盘与母版更新规则.md
98_阶段复盘经验采集规则.md
```

这些文件都对应明确任务，可以转化为独立能力模块。

未来可以对应为：

```text
creative-development-skill
script-writing-skill
shot-script-skill
asset-planning-skill
visual-asset-prompt-skill
storyboard-image-prompt-skill
video-prompt-skill
publishing-preparation-skill
experience-capture-skill / project-learning-capture
retrospective-and-rule-update-skill
experience-capture-skill / project-learning-capture
retrospective-and-rule-update-skill
```

`98_阶段复盘经验采集规则.md` 未来可转为 **Experience Capture Skill / Project Learning Capture**，用于在具体 Project 中识别候选经验、生成阶段复盘采集指令，并提出候选经验记录请求。

`10_项目复盘与母版更新规则.md` 未来可转为 **Retrospective & Rule Update Skill**，用于在母版 Project 中判断候选经验是否值得回流，并提出规则修改建议。

---

### 3.3 转为项目启动器

```text
09_具体Project启动模板.md
```

这个文件更像一个调度型 Skill，也可以叫：

```text
project-initializer-skill
```

它未来负责：

```text
- 判断新项目类型
- 生成具体 Project instructions
- 生成项目 Brief 模板
- 判断应纳入哪些规则
- 决定项目从哪个阶段开始
- 建立项目初始文件清单
```

它不是内容创作 Skill，而是项目启动和流程路由能力。

---

### 3.4 保留为日志，不转 Skill

```text
99_母版更新日志.md
```

这个文件不适合转成 Skill。  
它是规则版本记录，只记录母版规则实际完成的更新。

未来在 Agent 系统中，它更接近：

```text
- changelog
- version log
- governance log
```

具体 Project 的 `99_项目日志.md` 是项目侧记录载体，用于记录项目重大决策、阶段锁定、关键返工原因和经用户确认后的母版经验回流候选；它不是母版 Project 的 `99_母版更新日志.md`。

---

## 4. Skills 转化方式

每个阶段规则未来转成 Skill 时，建议采用统一结构。

一个 Skill 应包含：

```text
Skill 名称
适用场景
输入材料
执行步骤
输出格式
质量标准
边界与禁止项
可复制模板
示例
检查清单
```

例如，`06_分镜图Prompt规则.md` 未来可以转成：

```text
storyboard-image-prompt/
  SKILL.md
  templates/
    storyboard_prompt_template.md
    reference_image_roles.md
  examples/
    single_reference_scene.md
    multi_reference_scene.md
  checklists/
    storyboard_prompt_checklist.md
```

`SKILL.md` 里应写清：

```text
什么时候调用这个 Skill
需要读取哪些项目资料
输出什么格式
不能做什么
如何判断输出是否合格
```

---

## 5. 当前 Project 工作流和未来 Agent 的区别

当前版本：

```text
用户手动创建 Project
用户按启动模板纳入必要规则
用户手动上传资料
AI 负责讨论、整理、生成文本和 Prompt
用户去外部平台生成图片和视频
用户再把结果带回来返修
```

未来 Agent 版本：

```text
Agent 读取项目资料
Agent 判断当前阶段
Agent 调用对应 Skill
Agent 自动生成或更新文件
Agent 可调用工具或 API
Agent 可提交图像 / 视频生成任务
Agent 可保存关键输出并生成返修清单
```

当前系统解决的是：

```text
怎么做
按什么顺序做
每一步产出什么
如何避免项目污染
如何复盘和更新规则
```

未来 Agent 需要增加的是：

```text
自动执行
工具调用
文件读写
任务状态管理
权限控制
发布前检查与发布材料整理
```

---

## 6. 未来工具层可以接入什么

后期真正做 Agent 时，可以逐步接入工具层。

可能的工具包括：

```text
文件读写工具
Google Drive / 项目资料读取
Markdown / Word / PPT 导出
图片生成 API
视频生成 API
素材库检索
剪辑工程管理
任务队列
版本管理
发布材料整理
```

MCP 或类似工具协议可以作为外部工具接入层，用于让 Agent 访问文件、调用 API、读写项目资料、管理素材和生成结果。

---

## 7. 为什么现在先做母版 Project，而不是直接做 Agent

现在直接做 Agent 风险较高，因为流程还在打磨。

如果流程不稳定，提前工程化会导致：

```text
- Skill 反复重写
- Agent 行为边界不清
- 项目内容和通用规则混在一起
- 自动化错误难以排查
- 工具层搭好后反而被流程拖累
```

先做母版 Project 的好处是：

```text
- 便于讨论和修改
- 便于发现流程重复
- 便于区分总规则、阶段规则和项目内容
- 便于用真实项目验证
- 后期转 Skill 成本更低
```

当前阶段的目标不是自动化，而是让流程稳定。

---

## 8. 推荐升级路线

### 阶段 1：Project 工作流版

目标：

```text
完成母版 Project 规则体系
用 1–3 个具体项目验证流程
修正重复、过重和不稳定规则
```

产物：

```text
母版 Project 文件
具体 Project 文件
具体 Project 的 99_项目日志.md
99_母版更新日志.md
```

---

### 阶段 2：Skills 结构化版

目标：

```text
把稳定的阶段规则转成 Skill 文件夹结构
统一每个 Skill 的输入、输出、边界和模板
```

产物：

```text
creative-development-skill
script-writing-skill
shot-script-skill
asset-planning-skill
visual-asset-prompt-skill
storyboard-image-prompt-skill
video-prompt-skill
publishing-preparation-skill
experience-capture-skill / project-learning-capture
retrospective-and-rule-update-skill
```

---

### 阶段 3：半自动 Agent 版

目标：

```text
Agent 能读取项目文件
Agent 能判断当前阶段
Agent 能调用对应 Skill
Agent 能生成和更新项目文档
```

仍然由用户手动去外部平台生成图片和视频。

---

### 阶段 4：工具接入 Agent 版

目标：

```text
接入文件系统、素材库、图像生成、视频生成、文档导出等工具
让 Agent 能部分自动执行生产与发布准备流程
```

此阶段需要重点处理：

```text
权限控制
成本控制
生成结果审查
错误回滚
版本管理
用户确认节点
```

---

## 9. 最终映射关系

未来转 Agent 时，可以按下面映射：

```text
00_总工作准则.md
→ Agent System Prompt / 全局行为准则

01–08 阶段规则
→ 各阶段 Skills

09_具体Project启动模板.md
→ Project Initializer Skill / Workflow Router

98_阶段复盘经验采集规则.md
→ Experience Capture Skill / Project Learning Capture

10_项目复盘与母版更新规则.md
→ Retrospective & Rule Update Skill

99_母版更新日志.md
→ Changelog / Governance Log

具体 Project 的 99_项目日志.md
→ Project Memory / Project-side Learning Log Record

具体 Project
→ Agent Workspace / Project Memory

项目文件
→ Agent 可读取和更新的工作资料

MCP / API
→ Agent Tool Layer
```

---

## 10. 核心结论

当前母版 Project 是后期 Agent 的前工程化版本。

它的主要价值是：

```text
先把创作方法拆清楚；
先把项目隔离做好；
先把阶段规则写稳定；
先把 Prompt 生产流程模块化；
先建立复盘和规则更新机制。
```

后续转 Agent 时：

```text
总工作准则转为系统规则；
阶段规则转为 Skills；
具体 Project 转为 workspace / memory；
MCP 和 API 成为工具层；
母版更新机制成为 Agent 的长期改进机制。
```

当前阶段不急于自动化。  
先把母版 Project 跑顺，后面才适合工程化成 Agent。
