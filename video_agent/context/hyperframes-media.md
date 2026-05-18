# HyperFrames Media — 资产预处理

三个 CLI 命令为合成准备资产。

## TTS（文字转语音）

Kokoro-82M 本地生成旁白，无需 API Key。

```bash
npx hyperframes tts "这是一段旁白" --voice zf_xiaobei --output narration.wav
npx hyperframes tts script.txt --voice af_heart --output narration.wav
npx hyperframes tts --list                          # 列出 54 种声音
```

**声音选择**：
| 内容类型 | 推荐声音 |
|---------|---------|
| 产品演示 | `af_heart` / `af_nova` |
| 教程 | `am_adam` / `bf_emma` |
| 营销 | `af_sky` / `am_michael` |
| 中文 | `zf_xiaobei` 等 `z*` 前缀 |

**语速**：0.7-0.8（教程）→ 1.0（正常）→ 1.1-1.2（快节奏）

## Transcribe（语音转文字）

Whisper 本地转录，输出 word-level 时间戳。

```bash
npx hyperframes transcribe audio.mp3                    # 自动检测语言
npx hyperframes transcribe audio.mp3 --model small      # 默认模型
npx hyperframes transcribe audio.mp3 --language zh      # 指定中文
npx hyperframes transcribe subtitles.srt                # 导入已有字幕
```

⚠️ **不要用 `.en` 模型处理非英语音频**——它会翻译而不是转录。

## Remove Background（背景移除）

```bash
npx hyperframes remove-background subject.mp4 -o transparent.webm
npx hyperframes remove-background subject.mp4 -o transparent.webm --background-output plate.webm  # 同时输出前景+背景
npx hyperframes remove-background portrait.jpg -o cutout.png                                       # 单张图片
```

## 常用组合：TTS → Transcribe → Captions

```bash
npx hyperframes tts script.txt --voice af_heart --output narration.wav
npx hyperframes transcribe narration.wav   # → transcript.json
# transcript.json 直接用于 HyperFrames 字幕系统
```
