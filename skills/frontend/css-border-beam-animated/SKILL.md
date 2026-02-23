---
name: css-border-beam-animated
description: |
  Animated border beam / spotlight effect on CSS cards. Two distinct techniques:
  (1) @property + conic-gradient rotation (always-visible rotating gradient, 96% browser support),
  (2) CSS Motion Path offset-path: rect() — the canonical Magic UI implementation (spotlight
  travels the perimeter, 85% support). Use when: (1) building premium landing pages needing
  "live system" border animations, (2) CTA cards that need subtle attention-drawing effect,
  (3) implementing Magic UI border-beam in Next.js/Tailwind projects.
author: Claude Code
version: 1.0.0
date: 2026-02-21
---

# CSS Animated Border Beam — Two Techniques

## Problem
"Magic UI border-beam" style animated card borders. Two different visual effects,
two different implementations — easy to confuse or implement the wrong one.

## Technique A: @property Conic-Gradient Rotation (Wrapper Pattern)

**Effect**: Full border glows with a rotating gradient — always visible, varying intensity.
**Support**: 96%+ (Firefox 128+, all Chromium, Safari 17+)

### CSS:
```css
/* Must be outside any @layer */
@property --border-angle {
  syntax: '<angle>';
  inherits: false;
  initial-value: 0deg;
}

/* In @layer components */
.border-beam-wrap {
  background: conic-gradient(
    from var(--border-angle),
    transparent 0%,
    transparent 55%,
    rgba(15, 157, 160, 0.4) 73%,
    rgba(18, 178, 166, 0.7) 85%,
    rgba(15, 157, 160, 0.4) 93%,
    transparent 100%
  );
  animation: border-beam-rotate 9s linear infinite;
}

@keyframes border-beam-rotate {
  to { --border-angle: 360deg; }
}
```

### JSX usage (wrapper pattern — most reliable):
```jsx
<div className="border-beam-wrap p-px rounded-xl">
  <div className="bg-white rounded-[11px] p-10">
    {/* card content */}
  </div>
</div>
```

**Why wrapper**: Mask-composite on `::before`/`::after` is less reliable.
The `p-px` creates the 1px border visible area; inner div covers the background.

### Tailwind v3 caveats:
- `@property` MUST live outside `@layer` blocks (Houdini properties aren't layer-aware)
- Gradient stops with 3+ points in `conic-gradient` need exact percentage values
- For teal theme: `rgba(15,157,160, ...)` = the primary teal, `rgba(18,178,166, ...)` = lighter variant

---

## Technique B: CSS Motion Path (Canonical Magic UI)

**Effect**: Single spotlight beam travels perimeter — appears and disappears like a moving dot.
**Support**: 85%+ (Chrome 116+, Safari 18+, Firefox 112+)

### CSS:
```css
/* Container — clips to border */
.border-beam-container {
  pointer-events: none;
  position: absolute;
  inset: 0;
  border-radius: inherit;
  border: 1px solid transparent;
  mask-image: linear-gradient(transparent, transparent), linear-gradient(#000, #000);
  mask-clip: padding-box, border-box;
  mask-composite: intersect;  /* shows only border area */
}

/* The traveling beam element */
.border-beam {
  position: absolute;
  aspect-ratio: 1;
  width: var(--size, 50px);
  background: linear-gradient(
    to left,
    var(--color-from, rgba(15, 157, 160, 0.8)),
    var(--color-to, rgba(18, 178, 166, 0.9)),
    transparent
  );
  /* Travels along the rect perimeter */
  offset-path: rect(0 auto auto 0 round var(--size, 50px));
  animation: border-beam-travel var(--duration, 6s) linear infinite;
  animation-delay: calc(var(--delay, 0s) * -1);
}

@keyframes border-beam-travel {
  from { offset-distance: 0%; }
  to   { offset-distance: 100%; }
}
```

### JSX usage:
```jsx
<div className="relative rounded-xl border border-border overflow-hidden p-10">
  {/* Card content */}
  {/* Beam overlay */}
  <div className="border-beam-container">
    <div
      className="border-beam"
      style={{
        '--size': '60px',
        '--duration': '7s',
        '--color-from': 'rgba(15,157,160,0.8)',
        '--color-to': 'rgba(18,178,166,0.9)',
      }}
    />
  </div>
</div>
```

---

## Choosing Between Them

| Criterion | @property (Technique A) | offset-path (Technique B) |
|-----------|------------------------|--------------------------|
| Visual effect | Always-visible rotating gradient | Spotlight beam that passes by |
| "Live system" feel | Medium — continuous glow | High — something is moving |
| Browser support | 96% | 85% |
| Implementation | Simpler (wrapper div) | More complex (container + beam) |
| Performance | Both GPU-composited, similar |
| Enterprise feel | Subtle, calm | More dynamic |

**Recommendation for enterprise landing pages**: Technique A (conic-gradient) is subtler and
feels more appropriate for B2B SaaS (institutional without flashy). Technique B is better for
developer tools or products targeting technical audiences.

## Notes
- On dark backgrounds, increase opacity stops (0.6→0.9 instead of 0.4→0.7)
- For Tailwind v4, the `@property` approach may simplify with native arbitrary property support
- Neither technique works well on solid-color (non-white/transparent) button backgrounds —
  beam is invisible against teal/dark fills. Use on card wrappers, not buttons.
- `mask-composite: intersect` vs `mask-composite: exclude` — intersect = show where BOTH masks
  apply (border area), exclude = show where ONLY first mask applies (punch-through hole)

## References
- [Magic UI Border Beam component](https://magicui.design/docs/components/border-beam)
- [CSS offset-path MDN](https://developer.mozilla.org/en-US/docs/Web/CSS/offset-path)
- [CSS @property MDN](https://developer.mozilla.org/en-US/docs/Web/CSS/@property)
- [Can I Use: offset-path](https://caniuse.com/css-motion-path)
