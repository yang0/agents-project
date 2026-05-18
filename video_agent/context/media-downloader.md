# Media Downloader

免费图库素材下载器。支持图片和视频。

## 素材来源

| 来源 | 类型 | 特点 |
|------|------|------|
| Pexels | 图片 + 视频 | 高质量，更新快 |
| Pixabay | 图片 + 视频 | 数量多，种类全 |
| Unsplash | 图片 | 艺术感强，适合壁纸 |
| YouTube | 视频 | 内容丰富，支持剪辑（无需 API Key） |

## CLI 用法

```bash
# 下载图片
media_cli.py image "关键词" -n 5 -o ./images

# 下载视频素材
media_cli.py video "关键词" -d 30 -n 3

# 下载 YouTube（无需 API Key，需 yt-dlp）
media_cli.py youtube "URL" --start 60 --end 90

# 搜索不下载
media_cli.py search "关键词" --type all

# 检查配置
media_cli.py status
```

## API Key

- **图片下载**需要 `PEXELS_API_KEY` 环境变量
- **YouTube 下载**不需要 API Key
- 注册入口：https://www.pexels.com/api/

## 位置

```
Skill 根目录: C:\Users\yang0\.claude\skills\media-downloader
默认下载: ~/.claude/skills/media-downloader/downloads/
```
