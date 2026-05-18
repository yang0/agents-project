# HyperFrames CLI

开发循环命令，所有操作通过 `npx hyperframes`。

## 标准流程

```bash
npx hyperframes init my-video      # ① 脚手架
# → 编辑 index.html                 # ② 写合成
npx hyperframes lint               # ③ 语法检查
npx hyperframes inspect            # ④ 视觉检查（文字溢出/重叠）
npx hyperframes preview            # ⑤ 实时预览（热更新）
npx hyperframes render             # ⑥ 渲染输出
```

## 脚手架

```bash
npx hyperframes init my-video                         # 交互式向导
npx hyperframes init my-video --example warm-grain    # 从示例开始（推荐新手）
npx hyperframes init my-video --video clip.mp4        # 带视频素材
npx hyperframes init my-video --audio track.mp3       # 带音频素材
npx hyperframes init my-video --tailwind              # 启用 Tailwind CSS
```

## 渲染

```bash
npx hyperframes render                          # 标准 MP4
npx hyperframes render --output final.mp4       # 指定输出
npx hyperframes render --quality draft          # 快速迭代（草稿）
npx hyperframes render --quality high           # 最终交付（高质量）
npx hyperframes render --fps 60                 # 60fps
npx hyperframes render --format webm            # 透明 WebM
npx hyperframes render --variables '{"t":"Hi"}' # 变量覆盖
```

## 排查

```bash
npx hyperframes doctor    # 环境检查（Chrome、FFmpeg、Node）
npx hyperframes info      # 版本信息
npx hyperframes upgrade   # 检查更新
```

## 环境要求

Node.js ≥ 22、FFmpeg、Chrome
