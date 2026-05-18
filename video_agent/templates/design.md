# 视觉规范 — {project-name}

> HyperFrames 合成使用的视觉规范（design.md）。
> 复制到 `projects/{project-slug}/composition/design.md`。

## 品牌色彩

### 主色
- 背景：`#000000`
- 文字：`#FFFFFF`
- 强调色：`#3B82F6`

### 辅助色
- 成功/正向：`#22C55E`
- 警告：`#F59E0B`
- 错误/负向：`#EF4444`

### 灰度
- 浅灰：`#9CA3AF`
- 中灰：`#6B7280`
- 深灰：`#374151`

## 字体

- **标题**：Inter, sans-serif（bold, 700）
- **正文**：Inter, sans-serif（regular, 400）
- **数字/数据**：JetBrains Mono, monospace（tabular-nums）

## 排版规范

- 标题字号：60-120px
- 正文字号：20-36px  
- 标签字号：16-20px
- 行高：1.2-1.4
- 字间距：-0.02em（标题）

## 圆角与间距

- 圆角：8px（按钮/卡片）、16px（大容器）
- 内边距：80-160px（全局容器）
- 元素间距：24-48px

## 动画风格

- **入场缓动**：power3.out、expo.out、back.out(1.2)
- **退场缓动**：power2.in
- **交错延迟**：80-150ms
- **动画时长**：0.4-0.8s
- **转场**：crossfade（0.5s）或 wipe（方向依场景）

## 阴影与层次

- 层级：[ ] 扁平（无阴影） [ ] 轻微（0-4px blur） [ ] 分层（glow + 多阴影）

## 避免事项

- 避免全屏线性渐变（H.264 色带问题），用径向渐变或局部发光替代
- 避免 `position: absolute` 布局内容容器，用 flexbox + padding
- 避免纯 `#000` 大块背景，加微妙纹理或径向渐变
- 避免单场景硬切，多场景必须用转场
