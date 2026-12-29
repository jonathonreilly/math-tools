---
name: Counting bad affine perturbations of DC equations
does: Places the parameters failing simultaneous Clarke transversality in countably many compact sets of codimension at least one in upper Minkowski dimension.
use_when: Several nonsmooth equations need one complement working for every choice of generalized gradients.
kind: local-to-global
field: Nonsmooth geometry
status: proved
checked: CHECKED by Codex the multiplier parametrization and dimension count. The difference-graph content estimate is CITED.
source: https://arxiv.org/pdf/2612.41362 §§4.3–5, Corollary 4.15, Definition 5.1, Proposition 5.10 pp. 16–20
found: 2026-12-26
---

## Statement

PROVED. On an open \(U\subset\mathbb R^n\) let \(f_i\), \(1\le i\le k\le n\), be locally differences of finite convex functions. Let \(\partial f\) be the Clarke differential, the closed convex hull of limits of nearby classical gradients at differentiability points. Write
\[
 W_x=\operatorname{span}\sum_i(\partial f_i(x)-\partial f_i(x)).
\]
Except on a countable union of compact sets with finite upper \((P-1)\)-dimensional Minkowski content in the \(P=k(n+1)\) parameters \(a_i\in\mathbb R^n,b_i\in\mathbb R\), at every common zero of \(f_i+a_i\cdot x+b_i\) the cosets of \(p_i+a_i\) modulo \(W_x\) are independent for \(p_i\in\partial f_i(x)\). These cosets are independent of the choices. In particular one complementary \((n-k)\)-plane at that point works for all selections.

## Why it works

PROVED. Locally write \(f_i=g_i-h_i\) with convex terms. Put \(Q=\sum(g_i+h_i)\). By convex subgradient addition and the Clarke sum inclusion, \(W_x\subset\bigcup_{m\ge1} m(\partial Q-\partial Q)(x)\). Indeed the latter difference set is convex and symmetric.

CHECKED. Normalize a bad relation to \(\lambda_1=1\) after permutation. On \(n+k-1\) variables write \(F=f_1+\sum_{i>1}\lambda_i f_i=G-H\) locally with convex \(G,H\). Products of locally DC functions are DC by polarization and squaring nonnegative convex functions after a local shift. At a common differentiability point the first component of the gradient is a sum of selected gradients and the remaining components are \(f_i(x)\), \(i>1\). Take a limit along simultaneous differentiability points. Any selection discrepancy in the first component belongs to \(W_x\). Consequently
\[
 (-a_1-\textstyle\sum_{i>1}\lambda_i a_i, f_2(x),\ldots,f_k(x))
 \in \partial(G+mQ)-\partial(H+mQ)
\]
at \((x,\lambda)\) for some integer \(m\). This avoids assuming equality in the Clarke sum rule.

CITED input (Corollary 4.15). The graph of this subgradient difference has locally finite upper content in dimension \(n+k-1\). Choose \(a_2,\ldots,a_k\) freely and recover \(a_1\) from the first component and all \(b_i=-f_i(x)-a_i\cdot x\). On compact pieces this is Lipschitz and the covering exponent is \(n+k-1+n(k-1)=P-1\).

## Limits

The exceptional set need not have a single global content bound. A prescribed subfamily of slopes could be entirely exceptional. Generalized gradients from a change of charts need a separate check.

## Tried on

- Yang–Mills (2026-12-26) — ARGUED no direct use. Perturbing all parameters generically would leave the prescribed Wilson family. Test whether symmetry forces dependence throughout that family before invoking a generic statement.
