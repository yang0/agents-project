# MEMORY — Agent 持久记忆

> ⚠️ **此文件是 agent 的长期记忆。** 每次对话结束时，如果用户修改了此处记录的任何信息，必须更新此文件。确保下次对话时 agent 记住的是最新状态。

---

## 业务方向

**核心赛道：AI 搞钱。** 所有视频围绕「用 AI 创造收入」展开，三个方向：

| 方向 | 典型选题 | 目标受众 |
|------|---------|---------|
| **投资信息** | AI 行业趋势、公司分析、投资机会解读 | 投资者、决策者 |
| **技术教程** | AI 工具实操、自动化搞钱、副业搭建 | 开发者、个体创业者 |
| **业务 SOP** | AI 驱动的工作流、规模化方法、案例拆解 | 中小企业主、运营者 |

> 每期视频必须明确属于哪个方向。不同方向对应不同风格和素材策略。

---

## 用户偏好

- **生产模式**：批量 + 精品都需要，不偏向单一模式
- **语言**：中文为主要工作语言
- **平台**：尚未指定（待确认：YouTube/B站/抖音/TikTok/小红书）

---

## 环境配置

| 配置项 | 值 | 状态 |
|--------|-----|------|
| `VOLC_API_KEY` | 火山引擎语音识别 | 待确认是否已配置 |
| `PEXELS_API_KEY` | Pexels 图库 | 待按需配置 |
| Chrome Profile | `G:\chrome_data\remote_debug` | 已配置（youtube-skill 认证用） |
| jimeng cookies | 待确认路径 | 即梦认证所需 |

---

## 工具路径

| 工具 | 路径 |
|------|------|
| Agent 根目录 | `E:\projectHome\agents\video_agent` |
| youtube-skill | `E:\projectHome\youtube-skill` |
| video-dubbing | `E:\projectHome\videodubbing` |
| youtube-to-pdf | `E:\projectHome\youtube-to-pdf` |
| srt-translator | `E:\projectHome\srt-trans` |
| 项目输出 | `E:\projectHome\agents\video_agent\projects` |

---

## 活跃项目

> 每开始一个新项目，在此记录。

| 项目 | Slug | 管道 | 状态 | 备注 |
|------|------|------|------|------|
| — | — | — | — | 暂无活跃项目 |

---

## 发布配置

> 确认发布平台后填写。

- **目标平台**：待定
- **发布方式**：待定（API 自动 / 手动上传）
- **元数据模板**：待定

---

## 偏好与约定

- AGENTS.md 保持简洁（索引型），细节在 `context/` 目录
- 项目用 `templates/scaffold.ps1` 脚手架创建
- 视频素材优先从 YouTube 获取，其次 media-downloader
- AI 生成图片/视频用 jimeng（即梦）
- 配音翻译用 video-dubbing 完整链路
- 视频转 PDF 教程/报告用 youtube-to-pdf（支持 NotebookLM 提取和内容已就绪两种路径）
- 字幕翻译用 srt-translator（支持合句+数字转文字+术语表）
- 合成统一用 HyperFrames

---

## 变更日志

| 日期 | 变更内容 |
|------|---------|
| 2026-05-14 | 初始化 MEMORY.md，记录当前环境和偏好 |
| 2026-05-14 | 确定业务方向：AI 搞钱（投资信息 / 技术教程 / 业务 SOP） |
| 2026-05-14 | 新增工具：youtube-to-pdf、srt-translator。video-dubbing SKILL.md 已修正 BGM 混音 `duration=longest`→`duration=first` 防止视频被拉长 |
