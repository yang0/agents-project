# YouTube Skill

YouTube 搜索/下载/分析统一入口。**intent-identification 是入口**，不直接执行操作。

## 路由流程

```
用户请求 → intent-identification（澄清意图）→ intent_contract_v1 → 路由到子 skill
```

## 子 Skill

| 子 Skill | 职责 | 触发条件 |
|----------|------|---------|
| youtube-search | 搜索视频、提取评论 | 搜索类任务 |
| youtube-downloader | 下载视频（CDP cookies + PoToken 自动认证） | 下载任务 |
| use-notebooklm | NotebookLM 深度分析 | 分析类任务 |
| youtube-to-pdf | 视频→PDF 教程 | 教程/文档产出 |

## 认证

所有 yt-dlp 操作依赖有效 cookies。Cookies 过期（>24h 或搜索失败）→ Quick Auth Recovery：

```
Chrome CDP 启动（G:\chrome_data\remote_debug）→ 提取 cookies → 转换 Netscape 格式
```

## 典型链路

- **下载**：`意图澄清 → youtube-downloader（CDP + PoToken + yt-dlp）`
- **搜索**：`意图澄清 → youtube-search（校准后关键词）→ 结果展示`
- **深挖**：`意图澄清 → youtube-search → 用户筛选 → use-notebooklm 分析`

## 位置

```
Skill 根目录: E:\projectHome\youtube-skill
Chrome Profile: G:\chrome_data\remote_debug
```
