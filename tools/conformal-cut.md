---
name: Conformal cut with prescribed capacity
does: Convert a lower bound on every strip crossing into a pointwise lower bound in exterior conformal angle.
use_when: A comparison needs a boundary density in a fixed conformal scale but only a shortest crossing is known.
kind: local-to-global
field: Conformal geometry and geometric inequalities
status: proved
checked: Codex checked the normalization, label compression and analytic blow-up contradiction by hand.
source: OpenAI math [260.04 §4, variable conformal cut and nonlinear analytic boundary problem](https://github.com/openai/math/blob/25d68c071b/preprints/The-Kerr-Newman-Penrose-Inequality-for-Axisymmetric-Electrovacuum-Exteriors-October-5-2026/paper.pdf)
found: 2026-12-28
---

## Statement

**PROVED** Use $Z=e^{v+i\alpha}$ on the upper half-plane, with $\alpha\in(0,\pi)$. Give it length element $B(v,\alpha)|d(v+i\alpha)|$. Off finitely many additional nonzero real punctures, $B/\sin\alpha$ extends continuously and positively to the sides. Uniformly in angle this quotient tends to a continuous positive $b_-(\alpha)$ at $-\infty$ and is asymptotic to $c_+e^{2v}$ at $+\infty$, $c_+>0$. At any extra puncture $a$, in $-t+i\beta=\log(Z-a)$ the density relative to $|d(-t+i\beta)|$ lies between positive constant multiples of $\sin\beta$ for large $t$.

Suppose every rectifiable interior crossing from the positive to the negative ray with ordinary endpoints has length at least $L>0$. For **each** $k>0$ and $0<L'<L$ there exists a conjugation-symmetric univalent map on $|\xi|>1$, $f(\xi)=k\xi+O(1)$, smooth and regular on the circle. Its boundary is a Jordan curve around zero avoiding the extra punctures, with upper arc in the upper half-plane and
\[
 B(\log|f|,\arg f)\,|\partial_\theta\log f(e^{i\theta})|
 \ge (L'/2)\sin\theta,\qquad 0\le\theta\le\pi .
\]

## Why it works

**PROVED** Smooth a smaller weight $W$, keeping strict slack. Use truncated distance from one side, rescaled between $1$ and $-1$. Keep the unique through arc in each regular level band. Fill the gaps by foliated rectangles. On bad label intervals of total width at most $\delta$ the new gradient divided by $W$ might be as large as $M$. Relabel by integrating a positive derivative at most $\varepsilon$ there and one off slightly enlarged intervals. The result is $\cos\Theta$ with $|d\cos\Theta|\le2W/L_1$, $L_1>L'$, and $\Theta$ a submersion equal to angular diffeomorphisms on the ends.

Solve $\Theta(\log k+\Re U,\theta+\Im U)=\theta$ with analytic $U(\infty)=0$. Continue from the identity foliation. Rotate the linearized boundary tangent by an analytic exponential whose argument is the tangent angle, leaving the Schwarz problem with odd imaginary data. Horizontal ends bound the range by the Hopf lemma. Then $f=k\xi e^U$ has a regular injective boundary by its label, and the argument principle gives univalence.

**CHECKED** Relabelling costs at most $2/(2-\delta)$ after counting transitions in $\delta$, so choose $\delta$ first and then $\varepsilon M$ small. A boundary derivative blow-up with the paper's $C^1$ rescaling would give a bounded nonconstant half-plane map with boundary in a compact simple arc. Applying the maximum principle to polynomials puts the image in the arc's polynomial hull, the arc itself, impossible by openness. Differentiating $\cos\Theta=\cos\theta$ yields the factor $1/2$, also forced by $\int_0^\pi\sin\theta\,d\theta=2$.

## Limits

**PROVED** A small real translation avoids punctures using the slack in the continuous quotient by $\sin\theta$. There is no cost uniform in $k$ in the construction and no assertion for $L'=L$. **CITED** Planar polynomial convexity and Schwarz estimates. I did not verify the full smoothing, isotopy or seam regularity arguments.

## Tried on

- **ARGUED** Yang–Mills (2026-12-28) — No direct use. A lower bound for every path and a two-dimensional conformal parameter would both be needed. A bound in expectation on a four-dimensional torus supplies neither.
- **ARGUED** Multiple-horizon angular-momentum Penrose comparisons (2026-12-28) — Test whether the completed orbit space still has exactly two distinguished sides with the stated puncture geometry. Extra independent jumps in axis data would obstruct a single model comparison. Open.
