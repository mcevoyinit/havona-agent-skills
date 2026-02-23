---
name: svg-topology-framer-motion
description: |
  Animated SVG network/topology diagrams using framer-motion for sequential path drawing.
  Use when: (1) building marketing site protocol/architecture diagrams, (2) need "lines draw
  themselves" animation effect on SVG <line> elements, (3) building trade flow / system
  topology visualizations with sequential node reveal + path animation, (4) need enterprise
  architecture diagram that animates on scroll-enter. Core technique: strokeDashoffset
  animation on SVG line elements with useInView for scroll trigger.
author: Claude Code
version: 1.0.0
date: 2026-02-21
---

# Animated SVG Topology Diagrams — framer-motion + strokeDashoffset

## Problem
Creating institutional architecture/topology diagrams that animate on scroll-enter.
The "line draws itself" effect is a well-known SVG technique but combining it with
framer-motion's `useInView` + sequential timing is non-obvious.

## Core Technique: strokeDashoffset Animation

SVG line animation works by setting `strokeDasharray` = line length, then animating
`strokeDashoffset` from line-length → 0. This reveals the line as if it's being drawn.

```tsx
// The line length must match strokeDasharray exactly
<motion.line
  x1={178} y1={53} x2={326} y2={53}
  stroke="rgb(15,157,160)"
  strokeWidth={1}
  strokeDasharray={148}           // ← must equal line length in SVG units
  initial={{ strokeDashoffset: 148 }}  // hidden (fully offset)
  animate={inView ? { strokeDashoffset: 0 } : {}}  // reveal
  transition={{ duration: 0.55, delay: 0.4, ease: 'easeOut' }}
/>
```

**Line length formula** (for horizontal lines): `length = Math.abs(x2 - x1)`
**For diagonal lines**: `length = Math.sqrt((x2-x1)² + (y2-y1)²)`

## Full Pattern: Sequential Node + Path Reveal

```tsx
'use client';
import { useRef } from 'react';
import { motion, useInView } from 'framer-motion';

export function TopologyDiagram() {
  const ref = useRef(null);
  const inView = useInView(ref, { once: true, margin: '-60px' });

  return (
    <div ref={ref} aria-hidden="true">
      <svg viewBox="0 0 900 110" style={{ width: '100%', height: 'auto' }}>
        {/* ── Node boxes appear first (low delay) ── */}
        <motion.rect
          x={30} y={27} width={148} height={52} rx={4}
          fill="white" stroke="#e5e7eb" strokeWidth={1}
          initial={{ opacity: 0 }}
          animate={inView ? { opacity: 1 } : {}}
          transition={{ duration: 0.25, delay: 0.05 }}
        />
        <motion.text
          x={104} y={51} textAnchor="middle"
          fontSize={9} fontFamily="'JetBrains Mono', monospace"
          fontWeight={500} fill="#374151" letterSpacing={0.8}
          initial={{ opacity: 0 }}
          animate={inView ? { opacity: 1 } : {}}
          transition={{ duration: 0.25, delay: 0.1 }}
        >NODE LABEL</motion.text>

        {/* ── Line draws AFTER nodes appear (higher delay) ── */}
        <motion.line
          x1={178} y1={53} x2={326} y2={53}
          stroke="rgb(15,157,160)" strokeWidth={1}
          strokeDasharray={148}
          initial={{ strokeDashoffset: 148 }}
          animate={inView ? { strokeDashoffset: 0 } : {}}
          transition={{ duration: 0.55, delay: 0.4, ease: 'easeOut' }}
        />

        {/* ── Arrowhead appears AFTER line finishes ── */}
        {/* Instead of SVG markers (unreliable with motion), use polygon */}
        <motion.polygon
          points="323,49 331,53 323,57"  // pointing right at x=331
          fill="rgb(15,157,160)"
          initial={{ opacity: 0 }}
          animate={inView ? { opacity: 1 } : {}}
          transition={{ duration: 0.1, delay: 0.96 }}  // delay = line.delay + line.duration + epsilon
        />
      </svg>
    </div>
  );
}
```

## Timing Architecture

For sequential "chain" animation (A → B → C):

```
delay chart (example with 0.55s line duration):

t=0.05  Node A appears
t=0.10  Node A text
t=0.08  Node B appears (can overlap with A)
t=0.13  Node B text
t=0.05  Node C appears

t=0.40  Line A→B starts drawing
t=0.95  Line A→B done → arrowhead 1 appears (0.40 + 0.55 + 0.01)
t=1.00  Line B→C starts drawing
t=1.55  Line B→C done → arrowhead 2 appears (1.00 + 0.55 + 0.01)
```

The key: nodes at `delay: 0.05-0.2`, lines at `delay: 0.4+`, arrowheads at `delay: line_delay + line_duration + 0.01`.

## Arrowheads: Polygon vs Marker

**Problem with SVG `<marker>` on `<motion.line>`**: The marker renders at the line endpoint
regardless of animation state — the arrowhead appears before the line reaches it.

**Solution**: Use `<motion.polygon>` with `opacity: 0 → 1` triggered AFTER the line finishes:

```tsx
// For a rightward arrowhead at x=331, y=53:
<motion.polygon
  points="323,49 331,53 323,57"
  fill={TEAL}
  initial={{ opacity: 0 }}
  animate={inView ? { opacity: 1 } : {}}
  transition={{ duration: 0.1, delay: line_delay + line_duration + 0.01 }}
/>
```

**Arrowhead geometry** (rightward, 8px wide, 8px tall):
```
tip at (x, y)
points: "(x-8,y-4) (x,y) (x-8,y+4)"
```

## SVG viewBox Sizing Tips

- Set viewBox units independent of pixel size (`viewBox="0 0 900 110"`)
- Use `style={{ width: '100%', height: 'auto' }}` for responsive scaling
- Keep `aria-hidden="true"` — topology diagrams are decorative for screen readers
- Add explicit `maxHeight` in `style` to prevent oversized rendering on large screens:
  ```tsx
  style={{ width: '100%', height: 'auto', maxHeight: 110 }}
  ```

## Typography in SVG for Institutional Diagrams

For enterprise "architecture diagram" aesthetic:
```tsx
fontFamily="'JetBrains Mono', monospace"  // monospace = technical authority
fontSize={9}                              // small: 7-10px for labels
fontWeight={500}                          // medium weight
letterSpacing={0.8}                       // open tracking for uppercase labels
```

Primary/accent node: `fill="rgb(15,157,160)"`, `fontWeight={600}`, `letterSpacing={1.2}`
Secondary nodes: `fill="#374151"`, `fontWeight={500}`
Sub-labels: `fill="#9ca3af"`, `fontSize={7.5}`, `letterSpacing={0.3}`

## Live System Status Dot

```tsx
{/* Green "online" indicator on the central platform node */}
<motion.circle
  cx={548} cy={25} r={3.5}
  fill="rgb(16,185,129)"  // emerald-500
  initial={{ opacity: 0 }}
  animate={inView ? { opacity: 1 } : {}}
  transition={{ duration: 0.2, delay: 0.55 }}
/>
```

Position at top-right corner of the central node rect: `cx = rect.x + rect.width - 5`, `cy = rect.y + 7`

## Notes
- `useInView({ once: true, margin: '-60px' })` — triggers when element is 60px into viewport,
  doesn't re-trigger on scroll-back
- Wrap the outer div in `aria-hidden="true"` — SVG topology diagrams are decorative content
- For complex multi-level topologies (stars, trees): batch bottom-row nodes at delay 0.0-0.2,
  then draw edges top-level first, then the multi-hop paths
- framer-motion v11+ renames: `animate` prop accepts the same object shape as v10, no breaking changes
- `ease: 'easeOut'` on line drawing gives natural "ink running out" feel at end of stroke

## Applied Example: Trade Settlement Topology (Havona)

Result of applying this pattern in `website/components/TradeFlow.tsx`:
- 3 nodes: EXPORTER (left), HAVONA (center, teal border), IMPORTER (right)
- Sequential: nodes fade in → line 1 draws (0.55s, delay 0.4) → arrow 1 → line 2 (delay 1.0) → arrow 2
- Platform node has green status dot (live system signal)
- Integrated into Protocol section header card

## References
- [SVG stroke-dasharray/dashoffset (MDN)](https://developer.mozilla.org/en-US/docs/Web/SVG/Attribute/stroke-dashoffset)
- [framer-motion useInView](https://www.framer.com/motion/use-in-view/)
- [CSS Tricks: SVG Line Animation](https://css-tricks.com/svg-line-animation-works/)
