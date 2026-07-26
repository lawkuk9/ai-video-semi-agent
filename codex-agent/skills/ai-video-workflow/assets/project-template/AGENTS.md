# {{PROJECT_NAME}} 项目工作区

项目 ID：`{{PROJECT_ID}}`  
工作流版本：`{{WORKFLOW_VERSION}}`  
项目模式：`{{PROJECT_PROFILE}}`

本目录是具体 AI 视频项目，不是母版规则工作区。

## 每个新任务先做

1. 读取 `_project_state.md` 的元数据和与当前请求相关的区块。
2. 读取 `_handoffs/pending/` 中目标为当前工作域的任务。
3. 只读取当前任务需要的已锁定上游文件和当前工作域文件。
4. 默认不读取 `_archive/`、无关草稿、其他任务聊天记录或整个项目全部文件。

若无法判断当前工作域，调用 `$ai-video-workflow` 诊断，不自行猜测。

## 工作域与 Skill

| 正式产物目录 | Skill |
|---|---|
| `01_创意/` | `$ai-video-creative` |
| `02_剧本/` | `$ai-video-script` |
| `03_分镜头脚本/` | `$ai-video-shot-plan` |
| `04_资产规划/` | `$ai-video-asset-plan` |
| `05_视觉资产Prompt/` | `$ai-video-asset-prompt` |
| `06_分镜图Prompt/` | `$ai-video-storyboard-prompt` |
| `07_视频Prompt/` | `$ai-video-video-prompt` |
| `08_发布/` | `$ai-video-publish` |
| `98_阶段复盘/` | `$ai-video-learning-capture` |

## 工作域守门

- 允许读取、引用和诊断其他工作域的已确认成果。
- 若当前请求要生成或修改其他工作域的正式产物，先在 `_handoffs/pending/` 建立最小交接并提醒切换到对应任务。
- 用户明确要求留在当前任务后可以单次跨域执行，但必须写入 `_project_state.md` 的覆盖记录和 `99_项目日志.md`。

## 写入与锁定

- 用户明确提出当前阶段任务后，可写入该阶段草稿、常规状态和日志。
- 创建项目、锁定阶段、覆盖或移动锁定产物、版本迁移需要当次明确确认。
- 先写产物并自检，再更新交接，最后更新状态和日志。
- 被否定或替换的内容放入 `_archive/`；不要默认读取归档内容。

## 阶段切换

只有核心产物完成、自检通过、无阻断问题、用户已锁定、正式文件和状态均更新后，才提醒为下一阶段新建任务。

视觉资产 Prompt、分镜图 Prompt、视频 Prompt 是可往返的生产循环。完成单条 Prompt 不等于整个阶段完成。

## 隐私

未经明确确认，不把客户身份、完整未发布剧本、私密资产或内部商业信息发送给联网服务。

