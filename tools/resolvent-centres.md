---
name: Packing centres by a common resolvent coordinate
does: Rules out three separated peaks by converting a logarithmic derivative into a Gram matrix with a shared component.
use_when: A real-zero product has a nonzero Gaussian factor and several apparent centres of concentration.
kind: concentration
field: Complex analysis and additive combinatorics
status: proved
checked: CHECKED by Codex for the divided difference, conjugation and strict packing margin
source: https://arxiv.org/pdf/2612.41269#page=30 (§5.2, equations (5.1) and proof of Lemma 5.1, pp. 30–31)
found: 2026-12-26
---

## Statement

**PROVED (packing part).** Let $b$ run through a real multiset with $\sum_b(1+b^2)^{-1}<\infty$. Suppose $L(\bar z)=\overline{L(z)}$ off the real line and
$$L(z)-L(w)=-\tfrac{\gamma}{4}(z-w)+\sum_b((z-b)^{-1}-(w-b)^{-1}),\qquad \gamma\ge1.$$
Call $z=s+iv$, $v>0$, admissible when $\gamma/4+\sum_b |z-b|^{-2}\le5/8$ and $|L(z)|\le2v$. There cannot be three admissible points with every horizontal separation at least 100 times the larger height.

## Why it works

**CHECKED.** Use $Y_z=(\sqrt\gamma/2,((z-b)^{-1})_b)$. The inner product linear in the first variable is $-(L(z)-L(\bar w))/(z-\bar w)$ and has modulus at most $4/100$ on a separated pair. The squared norm of the sum of three would be at most $15/8+24/100<9/4$. Its first coordinate alone contributes at least $9/4$.

## Limits

This is a packing bound. Existence of candidates above all relevant regions and weighted tail estimates are additional work in §5. The disappearing-zero contribution to the common coordinate cannot be dropped.

## Tried on

- Yang–Mills (2026-12-26) · ARGUED, no direct use. A real-zero representation with positive common coefficient for the Wilson partition function is missing.
- Erdős distinct subset sums problem (2026-12-26) · PROVED use in the source to control cancellation between two regions.
