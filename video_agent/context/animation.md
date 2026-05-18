# 动画工具

HyperFrames 合成的动画引擎。**主力引擎是 GSAP**。

## 工具速查

| 工具 | Skill | 适用场景 |
|------|-------|---------|
| **GSAP** | `gsap` | 主力动画引擎，timeline、stagger、easing |
| Anime.js | `animejs` | 备选引擎，特定效果 |
| CSS Animations | `css-animations` | 简单 keyframes、循环动画 |
| WAAPI | `waapi` | 原生 `element.animate()` |
| Lottie | `lottie` | After Effects 导出动画 |
| Three.js | `three` | 3D/WebGL 场景 |

## GSAP 核心模式

```js
const tl = gsap.timeline({ paused: true });

// 入场：从不可见/偏移位置动画到 CSS 最终位置
tl.from(".title", { y: 60, opacity: 0, duration: 0.6, ease: "power3.out" }, 0.2);
tl.from(".subtitle", { y: 30, opacity: 0, duration: 0.5, ease: "expo.out" }, 0.4);

// 退场（仅最终场景允许）
tl.to(".title", { opacity: 0, duration: 0.4, ease: "power2.in" }, 8.0);

// 同场景内元素 stagger
tl.from(".card", { y: 40, opacity: 0, stagger: 0.12, duration: 0.5 }, 2.0);

window.__timelines["main"] = tl;
```

## 动画规范

- 入场偏移 0.1-0.3s（不从 t=0 开始）
- 同一场景使用至少 3 种不同 easing
- 不重复入场模式
- 禁止 `repeat: -1`，精确计算重复次数

## Tailwind CSS

HyperFrames 支持 Tailwind v4.2（browser runtime）：

```bash
npx hyperframes init my-video --tailwind
```

用 `tailwind` skill 获取完整指导。
