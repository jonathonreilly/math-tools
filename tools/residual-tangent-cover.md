---
name: Certified tangent covers without a smooth solution manifold
does: Bound all exact solutions near an approximate center by a low-dimensional grid and a rigorously bounded normal error.
use_when: A small singular subspace is visible numerically but neither rank stability nor exact feasibility has been proved.
kind: computation-to-proof
field: Validated numerics
status: proved
checked: CHECKED by Codex by expanding the squared residual and transporting the error between two centers.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/The-maximum-number-of-mutually-unbiased-bases-in-dimension-six-September-24-2026/The-maximum-number-of-mutually-unbiased-bases-in-dimension-six-September-24-2026.pdf — §4.1–2 and §5, residual certificate and refinement (https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/The-maximum-number-of-mutually-unbiased-bases-in-dimension-six-September-24-2026/build/sections/phase-cover.tex#L246-L292)
found: 2026-12-26
---

## Statement

PROVED for a phase system. CHECKED abstract Euclidean formulation. Write
$F(P+x)=F(P)+Lx+R(x)$ with $R(0)=0$ on a ball in a subspace with orthogonal projector $\Pi$. Take proposed real linear maps $T$ (coordinates to ambient space) and $M$ (equations to ambient space). Assume nonnegative bounds
$$
 \|T^*T-I\|\le o,\quad \|\Pi-TT^*-ML\Pi\|\le e,\quad
 \|M(R(x)-R(v))\|\le C(\|x\|+\|v\|)\|x-v\|
$$
in operator or Euclidean norm as appropriate. For every solution $F(P+x)=0$, put $s=\|x\|$, $u=T^*x$, $n(s)=\|MF(P)\|+es+Cs^2$. Then
$$
 \|x-Tu\|\le n(s),\qquad s^2\le(1+o)\|u\|^2+n(s)^2 .
$$
Also $\|(I-TT^*)(x-v)\|\le[e+C(s+\|v\|)]\|x-v\|+\|MF(P+v)\|$ for every allowed $v$.

## Why it works

Apply $M$ to the Taylor equation, then add the defect operator on $x$. Subtract the equation at $v$ for the difference version. Expand $\|x-Tu\|^2=s^2-2\|u\|^2+\|Tu\|^2$ and use the **lower** Gram bound. Thus a coordinate cell $\|u-u_0\|\le a$ and prior $s\le r$ put the solution within $n(r)+\sqrt{1+o}\,a$ of $P+Tu_0$. A cell bound $\|u\|\le t$ lets one replace $r$ by $\min(r,\sqrt{(1+o)t^2+n(r)^2})$ before covering it.

## Limits

These are outer bounds. No root existence follows. The paper uses a certified remainder from differences of row phases and reuses a parent for coverage only after every cell in it has been accounted for. A failed parent remains an obligation. I did not verify the machine rounding appendix or execution.

## Tried on

- Yang–Mills (2026-12-26). ARGUED test gauge-fixed near-flat constraints on a fixed block. First bound the inverse away from gauge and torus zero modes. If $e+Cr\ge1$ or the number of retained modes grows with the cutoff, this local cover cannot supply a uniform contraction. Thermal configurations also require a nonzero residual allowance and volume weights. Untested.
