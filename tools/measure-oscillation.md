---
name: Oscillation contraction with a quadratic gradient and a measure
does: Obtain a Hölder representative despite a natural-growth source and a subcritical measure including interface jumps.
use_when: A coupled equation contributes Hessian energy with positive Morrey gain and reflection produces a surface source.
kind: bound
field: Elliptic regularity
status: proved
checked: Codex checked both exponential signs, the Green annulus sum and the trace jump by hand.
source: OpenAI math [260.12 §6, natural growth with a measure source](https://github.com/openai/math/blob/25d68c071b/preprints/Boundary-graph-deformations-for-the-spacetime-Penrose-inequality-September-27-2026/paper.pdf)
found: 2026-12-28
---

## Statement

**PROVED** In a ball of $\mathbb R^n$, $n=3,4$, take $Z\in L^\infty\cap W^{1,2}_{loc}$ with a fixed Borel representative $|Z|\le M$. Assume in distributions
\[
 \operatorname{div}(aDZ+b)=e,\quad \lambda I\le a=a^t\le\Lambda I,\quad |b|\le B,
 \quad |e|\le C_0(1+|DZ|^2)dx+\mu ,
\]
with measurable coefficients, $\lambda>0$, signed measure $e$ and positive $\mu(B_r(x))\le C_\mu r^{n-2+\beta}$ for all centers and sufficiently small radii locally, $\beta>0$ (zero measure allowed). For both signs $\sigma=\pm1$, $V=e^{\sigma kZ}$, $k\ge\max(1,4C_0/\lambda)$, require the weak product identity
\[
 -\operatorname{div}(aDV)=\operatorname{div}(\sigma kVb)-\sigma kVe
 -k^2 V(aDZ\cdot DZ+b\cdot DZ).
\]
It suffices that this holds for one such common $k$. Then $Z$ has a locally Hölder representative with control from these bounds, the radius range and the patch separation.

## Why it works

**CHECKED** The worst gradient coefficient after Young's inequality is $kC_0-k^2\lambda/2<0$. Thus for each sign the exponential has upper source bounded by a bounded divergence plus $C(dx+\mu)$. Subtract its zero-Dirichlet potential $w$. The vector term costs $O(R)$ and the measure part at scales $r=2^{-j}R$ costs $C\sum_j(r^2+r^\beta)$. Add $w+\|w\|_\infty$ to the deficit of each exponential from its essential maximum. These nonnegative supersolutions control opposite sides of the oscillation. At least one deficit is large on half the inner ball, hence
\[
 \operatorname{osc}_{B_{R/4}} Z\le(1-c)\operatorname{osc}_{B_R} Z+C(R+R^{\min(1,\beta)})
\]
in essential oscillation. Iterate with exponent below $\min(1,\beta,-\log(1-c)/\log 4)$.

**PROVED** Even reflection across a flat face with reflected vector and tensor indices contributes twice the signed normal flux. A bounded jump has growth $r^{n-1}$. Continuous piecewise smooth solutions allow the stated product rule by common traces.

## Limits

**CITED** Scalar Green bounds, the divergence-source estimate and weak Harnack. At $\beta=0$ the geometric series need not converge. Constants include the ratio of exponential derivatives, up to $e^{2kM}$. I did not audit the weak approximation for general singular measures.

## Tried on

- **ARGUED** Yang–Mills (2026-12-28) — No direct application. Test first for a bounded scalar divergence equation in four physical coordinates and a positive gain over $r^2$ in the error measure. A PDE on a growing product of link groups lacks this fixed dimension.
