---
name: Gaussian Hölder bound from compensating shifts
does: Prove concentration for overlapping monotone observables by bounding the squared cost of restoring each after a common shift.
use_when: Every observable depends on many Gaussian coordinates but most adverse shifts can be repaired cheaply.
kind: concentration
field: Gaussian analysis on graphs
status: proved
checked: Codex checked the differential sign, scaling, limiting step and variance implication. No numerical rule constants used.
source: https://github.com/anthropics/crypto-notes/blob/a9d52cd52f439085d5bcb306a8c318cd258878e9/notes/000088-unconditional-key-agreement-concrete/unconditional-key-agreement-concrete.pdf §17.3, heat flow argument after Lemma 17.5, p. 56
found: 2026-12-22
---

## Statement

**PROVED** (abstracted hypothesis of §17.3). Let $Z$ be standard Gaussian in $\mathbb R^n$. Take finitely many bounded Borel coordinatewise nondecreasing $F_v$. Suppose for every $u\ge0$ coordinatewise there are vectors $h_v=h_v(u)$ with $\sum_v\|h_v\|^2\le\Lambda\|u\|^2$, $\Lambda>0$, such that
$$
 F_v(z+s(h_v-u))\ge F_v(z)\quad\text{for every }z,\ s>0 .
$$
Then
$$
 \mathbb E\exp\big(\sum_v F_v(Z)\big)
 \le\prod_v(\mathbb E e^{\Lambda F_v(Z)})^{1/\Lambda}.
$$
Positive rescaling, centering and **CITED** Hoeffding give the upper tail $\exp[-2r^2/(\Lambda\sum_v\operatorname{osc}(F_v)^2)]$ for a positive excess $r$ if the denominator is positive. Reflection $F_v(z)\mapsto-F_v(-z)$ supplies the lower tail. Expansion at zero gives $\operatorname{Var}(\sum F_v)\le\Lambda\sum\operatorname{Var}F_v$.

## Why it works

**CHECKED**. Write $g_v(t,z)=\log\mathbb E e^{\Lambda F_v(z+\sqrt t Z)}$, $g=\sum g_v/\Lambda$. The heat equation for $e^{g_v}$ gives $2\partial_tg_v=\Delta g_v+|\nabla g_v|^2$. At a single common point put $u=\sum\nabla g_v\ge0$. The shift condition survives convolution, so
$\|u\|^2\le\sum h_v\cdot\nabla g_v\le\sqrt{\Lambda}\|u\|(\sum|\nabla g_v|^2)^{1/2}$.
This makes $2\partial_te^g-\Delta e^g\ge0$. Thus $\mathbb E e^{g(t,\sqrt{1-t}Z)}$ increases from the left side to the right side. Boundedness and almost-everywhere continuity of monotone functions justify the initial limit.

## Limits

**CHECKED**. The repair must work for all base points in the Gaussian convolution. A repair chosen after observing the sample does not imply the derivative inequality. If all functions read the same increasing nonconstant scalar, the variance test forces $\Lambda$ at least their number. The paper's graph-specific polynomial certificates were not replayed.

## Tried on

- Yang–Mills (2026-12-22) — **ARGUED**, open for monotone envelopes of bad-block events in a Gaussian comparison. Test the common low mode with a constant displacement. If repairing a positive fraction costs the full squared norm apiece, $\Lambda$ diverges. Signed Wilson observables have no such monotonicity supplied here.
- Graph bisection (2026-12-22) — **PROVED** as a concentration step in the source conditional on its shift bounds. It separates balance fluctuations from the expected cut calculation.
