---
name: A volume obstruction to one-step Wilson contraction
does: Use disjoint plaquettes with central flux to force exponential growth of the worst cross ratio after exact gauge integration.
use_when: A proposed gap bound multiplies worst-case projective contraction factors at every microscopic time slice.
kind: counterexample
field: Lattice gauge theory and positive kernels
status: proved
checked: Codex proved the kernel bound by hand and checked packing and scalar inequalities in Lean 4.37.1. New deduction here
source: https://github.com/formal-math-library/quantum-topology/blob/4934c65b02a1a91fbdcd7ddc4a69bfd1e335ccbf/wiki/papers/fock-goncharov-positive-local-systems.html §3, QO 3.40, proof annotation on positive factors, as motivation only. Wilson normalization from the problem
found: 2026-12-28
---

## Statement

CHECKED. On a periodic three-dimensional spatial grid of sides $L_i\ge3$ and volume $V=L_1L_2L_3$, take $G=SU(2)$ as the unit quaternions or $G=U(1)$ as the unit circle. Let $E(h)=1-\operatorname{Re}(h)=|1-h|^2/2$ in these coordinates. For $SU(2)$ the real part is half the fundamental trace. For spatial link configurations $X,Y$ use the one-layer kernel
$$K(X,Y)=a(X)b(Y)\int\exp\left(-\beta\sum_{e=(v,w)} E(X_e g_w Y_e^{-1}g_v^{-1})\right)\prod_v dg_v,$$
where $dg$ is Haar probability, one positive link per direction is counted, $\beta>0$, and $a,b>0$ are arbitrary finite endpoint factors. This includes the Wilson spatial half-weights. Define
$$C=\sup_{X,Y,X',Y'}\frac{K(X,Y)K(X',Y')}{K(X,Y')K(X',Y)},\qquad m=\Pr_{g\sim dg}(|1-g|\le1/16)>0.$$
Then $\sqrt C\ge(m e^{\beta/32})^V$. When $L_i\ge D\ge3$ and $\beta\to\infty$, $q^D\to1$ uniformly in $D$, where $q=(\sqrt C-1)/(\sqrt C+1)$. This also holds after independent bijective relabelings and positive diagonal rescalings at the cuts.

## Why it works

CHECKED. Choose $X$ identically one. In each plane of the first two coordinates take disjoint unit squares based at $(2i,2j)$ for $0\le i<\lfloor L_1/2\rfloor$, $0\le j<\lfloor L_2/2\rfloor$. There are at least $V/9$ squares in all. Let $Y$ be $-1$ on one edge of each and $1$ elsewhere. In both diagonal integrals the link arguments are $g_wg_v^{-1}$. Restrict every $g$ to the indicated ball. Each link then costs at most $1/128$, giving the lower bound $m^V e^{-3\beta V/128}$ before endpoint factors.

In either off-diagonal integral the link arguments are $Y_e g_wg_v^{-1}$. Take inverses for reversed edges and multiply in reverse traversal order about a chosen square. The vertex factors telescope, leaving $-1$. By bi-invariance and the triangle inequality the four distances to $1$ sum to at least two. Their squared sum is at least one. Thus the total energy is at least $V/18$ for **every** choice of $g$. Comparing the four integrals cancels all endpoint weights and gives the claim since $1/18-3/128\ge1/32$. Finally $1-q^D\le 2D(m e^{\beta/32})^{-V}$, which vanishes since $V\ge D^3$. For essential suprema the integral part is continuous with full support, and the endpoint factors cancel exactly.

## Limits

The Lean certificate covers the packing count and rational scalar implications. The metric, Haar bound and limit argument above are by hand. The estimate concerns a product of **individual** coefficients. It gives no lower bound on the contraction coefficient of the composed kernel. Group averaging has already been included. Further averaging over boundary states or genuinely mixing bases is outside the conclusion.

## Tried on

- Yang–Mills mass gap (2026-12-28) · CHECKED. Failed for microscopic cuts in the usual Wilson variables, even with arbitrary positive endpoint weights. In each of the four rectangles the product in [the positive frame criterion](cyclic-frames.md) tends to one, far above $1/6001$. The failure also occurs for U(1). It rules out this particular sufficient test, leaving the box inequality open.
