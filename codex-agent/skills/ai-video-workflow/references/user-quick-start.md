# 快速开始

## 第一次使用

1. 安装 11 个 Skills 后，在 Codex 桌面端新建一个任务。
2. 输入 `$ai-video-workflow`，说明要新建项目，并提供项目名称和已有材料概况。
3. 总控会先展示创建位置和项目配置；你确认后才会创建目录。
4. 在 Codex 中打开新建的具体项目文件夹作为工作区。
5. 新建创意任务，输入 `$ai-video-creative` 并说明你要继续的创意工作。

默认项目目录：

```text
<当前用户的文档目录>\AI视频项目\
```

系统会优先采用用户当前明确指定的目录；其次读取本机 `.codex/ai-video-workflow.local.json` 中的个人设置。分享包不包含制作者电脑的私人路径。无个人设置时，才使用当前操作系统的“文档”目录。

如果 Skill 列表尚未出现，先新建任务；仍未出现时重启 Codex 桌面端。

这 11 个 Skill 默认只在你输入 `$skill-name` 时加载。这样可以避免创意、剧本、分镜和 Prompt 规则因为自然语言相近而同时进入上下文。

## 日常继续项目

在具体项目工作区的新任务中输入：

```text
$ai-video-workflow 读取当前项目状态，告诉我应该继续哪个工作域，以及需要读取哪些文件。
```

总控只做诊断和路由。进入实际阶段后，再在对应任务调用阶段 Skill。

## 阶段调用

| 显示名 | 调用名 | 用途 |
|---|---|---|
| 导演 | `$ai-video-workflow` | 初始化、恢复、诊断与路由 |
| 策划师 | `$ai-video-creative` | 创意开发 |
| 编剧 | `$ai-video-script` | 剧本创作与修订 |
| 脚本师 | `$ai-video-shot-plan` | 分镜头脚本 |
| 资产师 | `$ai-video-asset-plan` | 资产规划与设定 |
| 资产生成 | `$ai-video-asset-prompt` | 视觉资产 Prompt |
| 分镜生成 | `$ai-video-storyboard-prompt` | 分镜图 Prompt |
| 视频生成 | `$ai-video-video-prompt` | 视频 Prompt |
| 运营 | `$ai-video-publish` | 发布准备 |
| 复盘师 | `$ai-video-learning-capture` | 阶段经验采集 |
| 维护员 | `$ai-video-master-governance` | 母版维护与发布 |

## 什么时候新建任务

- 前期阶段真正完成并由你锁定后，为下一阶段新建任务。
- 视觉资产、分镜图和视频 Prompt 之间需要回流时，去对应工作域任务，不必宣告整个生产阶段结束。
- 只完成草稿、一个局部镜头或还在比较版本时，不需要切换。

系统会在边界满足时提醒，不会每完成一点就催你换任务。
