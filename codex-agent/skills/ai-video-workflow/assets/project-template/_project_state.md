---
schema_version: "1.0"
workflow_version: "{{WORKFLOW_VERSION}}"
project_id: "{{PROJECT_ID}}"
project_name: "{{PROJECT_NAME}}"
profile: "{{PROJECT_PROFILE}}"
broad_phase: "initialization"
active_domain: "orchestration"
recommended_skill: "ai-video-workflow"
created_at: "{{CREATED_AT}}"
updated_at: "{{CREATED_AT}}"
---

# 项目状态

## 项目快照

- 项目根目录：`{{PROJECT_ROOT}}`
- 当前目标：待填写
- 目标成片与平台：待填写
- 当前状态说明：项目骨架已创建，等待完成项目 Brief。

## 工作域总览

| 工作域 | 状态 | 当前有效文件 | 锁定版本 | 下一动作 |
|---|---|---|---|---|
| creative | not_started | - | - | 完成项目 Brief 后开始创意开发 |
| script | not_started | - | - | 等待创意锁定 |
| shot-plan | not_started | - | - | 等待剧本锁定 |
| asset-plan | not_started | - | - | 等待剧本或分镜头脚本达到可规划条件 |
| asset-prompt | not_started | - | - | 等待资产规划与具体工作项 |
| storyboard-prompt | not_started | - | - | 等待镜头规划与视觉依据 |
| video-prompt | not_started | - | - | 等待镜头与视觉依据 |
| publish | not_started | - | - | 等待成片或交付物 |
| learning-capture | not_started | - | - | 在阶段或项目复盘时使用 |

## 制作工作项

| 工作项 ID | 工作域 | 对象或镜头 | 状态 | 当前产物 | 阻塞于 | 更新时间 |
|---|---|---|---|---|---|---|
| - | - | - | - | - | - | - |

## 当前有效与锁定产物

| 产物 | 相对路径 | 状态 | 锁定时间 | 下游用途 |
|---|---|---|---|---|
| - | - | - | - | - |

## 开放问题

| ID | 问题 | 负责人 | 是否阻断 | 状态 |
|---|---|---|---|---|
| Q-001 | 补全 `00_项目Brief.md` 并确认项目目标 | user | yes | open |

## 待处理交接

| 交接 ID | 来源 | 目标 | 主题 | 状态 | 文件 |
|---|---|---|---|---|---|
| - | - | - | - | - | - |

## 跨域覆盖记录

| 时间 | 原工作域 | 覆盖到 | 用户要求 | 影响范围 |
|---|---|---|---|---|
| - | - | - | - | - |

## 任务切换提醒记录

| 时间 | 从工作域 | 到工作域 | 前置条件是否满足 | 用户决定 |
|---|---|---|---|---|
| - | - | - | - | - |

## 下一步

1. 使用 `$ai-video-workflow` 补全并核对项目 Brief。
2. 用户确认项目基本信息后，把 `broad_phase` 改为 `development`，将 `creative` 改为 `drafting`。
3. 在同一项目中建立创意开发任务并调用 `$ai-video-creative`。

