---
name: Sharp operator-monotone modulus for intertwiners
does: Pass an intertwining error through a positive operator function with the scalar modulus and constant one.
use_when: A Lipschitz bound fails at zero or repeated square roots would accumulate comparison constants.
kind: bound
field: Operator theory
status: proved
checked: Codex checked the norm argument by hand and kernel-checked the two cleared scalar identities in Lean.
source: https://hexagonmath.org/2612.06703v1 §1 Theorem A and §2 scalar lemmas and resolvent proof
found: 2026-12-26
---

## Statement

PROVED. Let $A$ be a unital complex $C^*$-algebra, $E$ a unital normed bimodule with $\|lyr\|\le\|l\|\|y\|\|r\|$, $a,b\in A$ positive, $0\ne x\in E$ and $f:[0,\infty)\to\mathbb R$ continuous operator monotone. Then
$$\|f(a)x-xf(b)\|\le\|x\|\big[f(\|ax-xb\|/\|x\|)-f(0)\big].$$
For $f(t)=t^r$, $0<r\le1$, the right side is $\|x\|^{1-r}\|ax-xb\|^r$.

## Why it works

Normalize $\|x\|=1$. Evolve $a,b$ by $t\mapsto t/(1+st)$ and call the evolving defect norm $N(s)$. The key is $N'\le-N^2$. To reproduce it, at one step write $y=ax-xb$, $q=\sqrt2-1$, $m(t)=1/(1+qt+t^2)$, $n=m-1/\sqrt2$, $R=t+m/(\sqrt2 q)-1/(4q)$. Then $z=m(a)y m(b)/q$ has norm at most one. Indeed write it as $p(a)x r(b)-r(a)x p(b)$ with $p=tm/q,r=(1-t)m$. Use $p^2+r^2\le1$ and the two-term contraction obtained by averaging products of $p\pm ir$ on both sides. Also
$$ay+yb+z=R(a)y+yR(b)+n(a)y n(b)/q,\qquad 2R-n^2/q\ge2.$$
The same contraction with pair $(1-hR,\sqrt{h/q}\,n)$ and opposite right sign bounds $\|y-h(ay+yb+z)\|$ by $(1-2h+O(h^2))\|y\|$. Restore $hz$ and rescale $a,b$ by $1/\tau$ to get first-order change at most $-2\tau N+\tau^2$. Take $\tau=N$. The resolvent path is locally Lipschitz, so integrate the reciprocal to get $N(s)\le N(0)/(1+sN(0))$. Zero defects intertwine all continuous functions. Integrate the resolvents against the positive Löwner measure (CITED), retaining any linear part.

## Limits

CHECKED. The two scalar slacks after clearing denominators factor as $t(1-t)^2$ times polynomials nonnegative on $t\ge0$. Only those polynomial identities were kernel-checked here. Positivity, the analytic integration and the representation theorem are not Lean conclusions. Scalar monotonicity alone is insufficient as a hypothesis for this proof.

## Tried on

- Yang–Mills (2026-12-26) — ARGUED, open for a fixed-rank coarse intertwiner. Taking a half power of a positive transfer approximation costs the square root of its residual. Kill a proposed full-trace deduction by adding many tiny orthogonal eigenvalues with fixed total mass. Operator norm misses them. A trace ideal bound and a nonabelian source of smallness would be needed.
