---
name: Free conjugation for uniform spectral comparison
does: Turn a uniform trace surplus into a strict angle bound for spectral projections and a positive comparison.
use_when: A free unitary can rotate a large spectral subspace simultaneously for many traces.
kind: comparison
field: Free probability
status: proved
checked: Codex checked the explicit squared margin and the compression inequality by hand.
source: https://arxiv.org/abs/2612.40162 §6 pp. 35–36, Lemmas 6.2, 6.4 and Proposition 6.3
found: 2026-12-26
---

## Statement

PROVED with an implicit margin, CHECKED explicit version. Let $a,b$ be bounded positive operators in a von Neumann algebra with a faithful normal tracial state $\tau$, and $v$ a Haar unitary free from the pair. For $\epsilon,\delta>0$ assume
\[
 \beta=\tau(1_{(\delta,\infty)}(b))\ge\alpha+\kappa,\quad
 \alpha=\tau(1_{(\epsilon,\infty)}(a)),\quad \kappa>0.
\]
Write $x=(a-\epsilon)_+$, $g(t)=\min(t/\delta^2,1/t)$ for $t>0$, $g(0)=0$. Then
\[
\kappa^2 x\le x^{1/2}v\,b g(b)v^*x^{1/2}.
\]
The same inequality holds in a C*-algebra detected by a faithful family of such representations with common $\kappa$ and the same elements.

## Why it works

CITED free-projection norm formula. For $p=1_{(\epsilon,\infty)}(a)$ and $q=v1_{(\delta,\infty)}(b)v^*$, $\|(1-q)p\|$ is bounded by $\sqrt{(1-\alpha)(1-\beta)}+\sqrt{\alpha\beta}$ (zero for the trivial endpoints). CHECKED. One minus the square of this bound is $(\sqrt{\beta(1-\alpha)}-\sqrt{\alpha(1-\beta)})^2\ge(\beta-\alpha)^2$ by rationalizing and Cauchy–Schwarz. Compress $vbg(b)v^*\ge q$ to $p$ and multiply on both sides by $x^{1/2}$.

## Limits

Freeness is substantive. For commuting orthogonal projections a larger trace gives no overlap. Descent to the original algebra requires more, such as the paper's free-product embedding into an ultrapower. I did not check that descent in all matrix sizes.

## Tried on

- Yang–Mills (2026-12-26) — ARGUED, failed for the obvious lattice use. A local gauge transformation acts trivially on invariant states, so it cannot give the required free rotation there. A rank-one vacuum also has vanishing normalized weight as dimension grows.
