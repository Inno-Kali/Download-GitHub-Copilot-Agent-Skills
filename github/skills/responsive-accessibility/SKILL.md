---
name: responsive-accessibility
description: Implement responsive layouts and accessible interactions for desktop, tablet and mobile screens. Use for mobile-first CSS, breakpoints and usability reviews.
---

# Responsive design and accessibility
1. Inspect existing breakpoints and design system. Prefer fluid layouts, grid/flex and intrinsic sizing rather than device-specific hard-coded widths.
2. Design first for narrow screens (~320 CSS px), then test intermediate, tablet and wide viewports. Do not assume fixed browser zoom or font scale.
3. Prevent horizontal overflow, clipped dialogs and inaccessible navigation. Support touch and keyboard interactions without relying on hover alone.
4. Check contrast, visible focus, heading hierarchy, accessible form labels, errors, alt text and reduced-motion preferences.
5. Consider long translations, dynamic content, landscape orientation and browser text resizing.
6. Use real device/browser testing where available, otherwise state which viewport and techniques were verified.
7. Avoid changing desktop behaviour inadvertently; add regression tests when suitable.
**Done when:** layouts reflow without content loss and essential flows remain usable with keyboard and touch.
