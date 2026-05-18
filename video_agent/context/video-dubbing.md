# Video Dubbing

英文视频/音频 → 中文字幕 + AI 语音克隆配音的完整工具链。

## 完整流程（11 步）

```
YouTube URL → [youtube-skill] → video.mp4
  → getaudio（提取音频，推荐 --separate 人声分离）
  → volc-srt（英文字幕，用纯净人声 video_vocals.mp3）
  → srt-translator（翻译为配音优化版 video_zh_dub.srt）
  → cutaudio（按合句时间轴切片）
  → MP3→WAV 转换（ffmpeg -ar 16000 -ac 1）
  → voxclone dub（中文配音克隆）
  → removeaudio（去原声）
  → align-video（配音对齐视频）
  → 混入 BGM（30% 音量）
  → subburn（烧录字幕）
```

## 关键坑点

- **cutaudio 输出 .mp3，voxclone 只要 .wav** → 必须手动转换
- **音量分配用 `video_vocals.mp3`**（非全频 `video.mp3`）做识别
- **cutaudio 用配音优化版字幕**（`video_zh_dub.srt`，非原版 `video_en.srt`）
- **数字转文字**（2%→百分之二）防止 TTS 念错

## CLI 工具

| 工具 | 功能 |
|------|------|
| getaudio | 提取音频 + 人声分离 |
| volc-srt | 火山引擎语音转字幕 |
| cutaudio | 按 SRT 时间轴切片 |
| voxclone | VoxCPM2 语音克隆 |
| removeaudio | 去除视频原声 |
| align-video | 配音对齐视频 |
| subburn | 字幕烧录 |

## 环境要求

```
VOLC_API_KEY（火山引擎语音识别）
ffmpeg、Python 3.10+、CUDA GPU（推荐）
```

## 位置

```
Skill 根目录: E:\projectHome\videodubbing
```
