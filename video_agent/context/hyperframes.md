# HyperFrames — 视频合成

HTML 是视频的源文件。合成由 `data-*` 属性定义时间轴，GSAP 驱动动画，CSS 控制外观。

## 核心概念

```html
<h1 id="title"
    data-start="0"           <!-- 开始时间（秒） -->
    data-duration="3"        <!-- 持续时间 -->
    data-track-index="0">    <!-- 轨道编号（同轨道不能重叠） -->
  标题文字
</h1>

<video id="clip"
       data-start="0" data-duration="5" data-track-index="1"
       src="footage.mp4" muted playsinline></video>

<audio id="bgm"
       data-start="0" data-duration="10" data-track-index="2"
       src="music.mp3"></audio>

<script>
  const tl = gsap.timeline({ paused: true });
  tl.from("#title", { y: 60, opacity: 0, duration: 0.6 }, 0.2);
  window.__timelines["main"] = tl;  // ⚠️ 必须注册
</script>
```

## 硬性规则（违反 = 渲染失败）

1. Timeline 必须 `paused: true` + 注册到 `window.__timelines`
2. 视频始终 `muted playsinline`，音频单独 `<audio>`
3. 多场景必须用转场，禁止硬切
4. 每个元素必须有入场动画
5. 禁止 `Math.random()`、`Date.now()` 等非确定性逻辑
6. 禁止 `repeat: -1`（无限循环）
7. 禁止异步构建 timeline（`async`/`setTimeout`/Promise）
8. 禁止 `position: absolute` 布局内容容器，用 flexbox + padding

## 动画模式

**先布局，再动画**：先写好元素最终位置（静态 CSS），再用 `gsap.from()` 做入场。

```css
.scene-content {
  display: flex; flex-direction: column;
  width: 100%; height: 100%;
  padding: 120px 160px; gap: 24px;
  box-sizing: border-box;
}
```

## Variables（参数化模板）

```html
<html data-composition-variables='[
  {"id":"title","type":"string","label":"标题","default":"Hello"}
]'>

<script>
  const { title } = window.__hyperframes.getVariables();
</script>
```

```bash
npx hyperframes render --variables '{"title":"Q4 报告"}'
```

## 详情参见

- CLI 开发循环 → `context/hyperframes-cli.md`
- 资产预处理 → `context/hyperframes-media.md`
- 动画工具 → `context/animation.md`
