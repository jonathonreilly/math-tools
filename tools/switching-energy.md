---
name: A common energy for alternating tight inequalities
does: Convert a shared increase of two tree bounds into a height-independent bound on the whole frontier.
use_when: At each node at least one constraint is exact, but the exact constraint changes between nodes.
kind: multiscale
field: Nonlinear Banach geometry
status: claimed
checked: CHECKED by Codex by a divided-difference extension to every fixed exponent above one. Hand proof only.
source: [Two-field energy and root estimates](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Midpoint-convexity-from-two-recursive-potentials-September-27-2026/build/sections/energy.tex) · [Least feasible pair](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Midpoint-convexity-from-two-recursive-potentials-September-27-2026/build/sections/foundations.tex#L1-L53) · [Changing exponents, accumulated exits](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Midpoint-convexity-from-two-recursive-potentials-September-27-2026/build/sections/variable.tex#L323-L485)
found: 2026-12-22
---

## Statement

PROVED · On a finite rooted tree, $P,Q,d\ge0$. Each of $P,Q,P+d,Q+d$ satisfies $A_s^2\ge\sum_{c\ {\rm child}}A_c^2$. At each internal vertex at least one old inequality for $P,Q$ is exact. Then on any leaf subset $J$ where both old fields vanish,
$$
\sum_{b\in J}d_b^2\le[d_o(2P_o+d_o)(2Q_o+d_o)]^{2/3}.
$$
A source of such fields is the least pair with $P-Q=x$ and child bounds $a,b$, namely $P=\max(a,x+b), Q=P-x$. Averaging the pairs for $x\pm z$ gives a feasible pair for $x$, hence equal nonnegative increments.

CHECKED · Generalization here. Replace squares in all hypotheses by a **common** power $p>1$. Define
$$
D(A,d)=p\int_0^1(A+td)^{p-1}\,dt,\qquad
E_s=[d_s D(P_s,d_s)D(Q_s,d_s)]^{p/(2p-1)}.
$$
Then $\sum_c E_c\le E_s$ and even $\sum_{b\in J}d_b^p\le E_o$ on **any antichain**, without the vanishing assumption. This gives a direct bound for each $p=1+1/h$ component of the paper as well.

## Why it works

At a node tight for $P$, $U=dD(P,d)=(P+d)^p-P^p$ dominates the sum of its children by subtraction. For every $t\in[0,1]$, $Q+td$ dominates its child $\ell_p$ norm by interpolation of the endpoints. Take the $(p-1)$st power and integrate. Minkowski in $\ell_{p/(p-1)}$ says $V=D(Q,d)^{p/(p-1)}$ dominates its child sum too. Hölder now applies to
$$
E=U^{p/(2p-1)}V^{(p-1)/(2p-1)}.
$$
Switch the roles at a $Q$-tight node. The expression is symmetric so the iteration has no switching cost. Finally $D(A,d)\ge d^{p-1}$. The integral also handles $d=0$.

CHECKED · For the least pair using child $\ell_p$ norms, put $N=P_o+Q_o$. Suppose $x$ is supported on an ancestral head containing the root and $z$ vanishes there. At its first exterior vertices $d_b=(P_b(z)+Q_b(z))/2$. On the head both fields for $z$ coincide, so $N(z)\le4(\sum_b d_b^p)^{1/p}$ by upward iteration. Consequently
$$
(N(z)/4)^{2p-1}\le d_oD(P_o,d_o)D(Q_o,d_o),\quad
2d_o=(N(x+z)+N(x-z))/2-N(x).
$$
In particular the exponent $2p-1$ tends to one for the paper's tall components. This claim is componentwise. The manuscript separately proves a cubic outer-sum estimate.

## Limits

If both old inequalities can be slack, put $P_o=Q_o=1$, $d_o=0$, with one child of old values zero and increment one. All upper inequalities hold but the conclusion fails. For old squared slack $\epsilon_s$ in the chosen field the local cost is at most $\epsilon_s^{2/3}(2Q_s+d_s)^{2/3}$ at a $P$-choice by subadditivity, with roles reversed at a $Q$-choice. It must be summed.

## Tried on

- Yang–Mills mass gap (2026-12-22) · ARGUED Open. Try two complementary bounds on a conditional transfer amplitude with a common signed difference. Expose just two levels and compute old slack **before** averaging the extensions. If neither side saturates, budget the displayed errors over all vertices. An order-one error per scale or a derivation that remains sufficient for the weak abelian model kills the proposal. No gauge-specific saturation proved.
