---
name: A conditional log-angle corrector for matrix products
does: Separate projective drift into a state-only term and a difference under the joint Markov transition.
use_when: A stable direction is available from the future and the matrix product has determinant one.
kind: concentration
field: Random matrix products
status: proved
checked: CHECKED by hand, pushforward orientation, integrability and sign of the drift
source: https://arxiv.org/pdf/2612.35773v1 Proposition 9.3, Eqs. 9.40–54, pp. 45–47
found: 2026-12-26
---

## Statement

PROVED ([Proposition 9.3](https://arxiv.org/pdf/2612.35773v1#page=46), sufficient abstract inputs). Let \(K\) have stationary probability \(F\), let \(A_v\in SL(2,\mathbb R)\) be measurable, uniformly bounded with bounded inverses, and \(T_v\) its action on lines. For unit representatives \(e_x\) set \(\sigma(v,x)=\log\|A_ve_x\|\). Suppose
\((T_v)_*\mu_v=\int K(v,dw)\mu_w\)
for conditional probabilities on the projective line, and \(\mu_v(B_r(x))\le C(v)r^\alpha\) uniformly in \(x,\ 0<r\le1,\ \alpha>0,\ C\ge1,\ C\in L^2(F)\). Define
\[
 J(v,x)=\int-\log|\det(e_x,e_y)|\,d\mu_v(y),\quad
 b(v)=\int \sigma(v,y)\,d\mu_v(y),\quad QJ(v,x)=\int J(w,T_v x)K(v,dw).
\]
Then \(QJ-J=\sigma+b\) a.e. in \(v\) for every \(x\), with \(\sup_x J(v,x)\) bounded by an \(L^2(F)\) function. For the conditional future stable lines of the paper, \(\int b\,dF=-L\).

## Why it works

CHECKED. The absolute determinant of the normalized images equals the old one divided by both growth factors. Taking negative log gives **two plus signs**. Push only the integrated direction through the conditional law. The angular tail for the negative logarithm at \(t\) is at most \(\min(1,C(v)(\pi/2)^\alpha e^{-\alpha t})\) after enlarging \(C\) if needed. Its integral is at most \((1+\log C(v))/\alpha+\log(\pi/2)\). Summing the identity along the chain leaves endpoint terms and martingale differences.

## Limits

The kernel relation uses a future direction, not an arbitrary forward stationary law. No exponential concentration from the displayed \(L^2\) bound alone. I did not check the subsequent truncation and localization estimates.

## Tried on

- Yang–Mills (2026-12-26) — ARGUED failed for direct use on SU(2) matrices. Acting on complex unit vectors preserves norms exactly. A nonunitary reduced transfer and a separate conditional small-angle theorem would be needed.
