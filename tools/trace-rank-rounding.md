---
name: Trace transfer and integer spectral rounding
does: Approximate a trace by a sum of support ranks with error charged to one arbitrarily small hereditary support.
use_when: Spectral levels may be numerous or unbounded but trace identities can be transferred to small corners.
kind: comparison
field: Cuntz semigroups
status: proved
checked: CHECKED by Codex by spectral counting including atoms at integers and summation with infinite target rank.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Cuntz-comparison-and-Jiang-Su-absorption-September-23-2026/paper.pdf — §§4–5, trace transfer and relative divisibility (https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Cuntz-comparison-and-Jiang-Su-absorption-September-23-2026/build/sections/rounding.tex#L1-L102)
found: 2026-12-26
---

## Statement

PROVED. Let $B$ be a simple stable C*-algebra, $a$ a positive contraction, $0\ne h\in B_+$, and $r:[0,1]\to[0,\infty)$ continuous, zero on $[0,\delta]$ for $0<\delta<1$. Put $\mathrm{her}(h)=\overline{hBh}$. There is $c\in\mathrm{her}(h)_+$ such that simultaneously for all lower semicontinuous extended traces $\tau$, $\tau(c)=\tau(r(a))$. For every integer $L>\|c\|$,
$$
 w=\sum_{i=1}^L[(c-i)_+],\qquad
 d_\tau(w)\le\tau(r(a))\le d_\tau(w)+d_\tau(h).
$$
Here brackets denote Cuntz classes, addition is orthogonal block sum, and $d_\tau$ is the trace of the support, equivalently the limit of traces of positive roots. Rounding alone needs no simplicity.

## Why it works

Fullness and placement of a spectral cut give a finite column $v$ with $v^*v=(a-\delta/2)_+$ and $vv^*$ in a matrix algebra over $\mathrm{her}(h)$. Set $z_i=v_i\sqrt{r(a)/(a-\delta/2)_+}$ by continuous functional calculus, with quotient zero at zero denominator. Then $\sum z_i^*z_i=r(a)$ and $c=\sum z_iz_i^*$ fits the small support. Traciality retains every trace.

CHECKED pointwise, $\sum_{i=1}^L1_{t>i}$ differs from $t\in[0,L)$ by at most $1_{t>0}$ from below. At a positive integer the loss is exactly one. Integrate without subtracting infinities. To target a fraction $s$ of a full support rank use $F_j(t)=\min(1,(2^jt-1)_+)$ starting at $F_0=0$, and $r_j=s(F_j-F_{j-1})$. Choose $M_j[h_j]\le[e]$ for a fixed cut $e$ with finite rank at each trace of interest. If $\sum 1/M_j=E<\infty$, all losses together are at most $E d_\tau(e)$. A divergent target still requires an infinite rounded sum. Scaling representatives to norms $2^{-j}$ or below in distinct stable blocks preserves their ranks.

## Limits

Small supports with the required multiplicities are additional input. Large $\|c\|$ and many levels are allowed. Norm approximation of the original element does not follow. I did not reprove the placement and functional representation theorems. The unital variant also occurs in the tracial projection companion, §8.

## Tried on

- Yang–Mills (2026-12-26). ARGUED no direct use. A faithful rank-one vacuum already has minimal nonzero Hilbert-space rank. Tiny supports in a stabilized algebra need not control the physical unnormalized trace.
