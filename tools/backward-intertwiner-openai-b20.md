---
name: Two-ended drift from rare odometer carries
does: Build a commuting backward map that descends one invariant tail at each base step.
use_when: Each fiber is ordered by integer tails but no single backward inverse is bounded.
kind: construction
field: Operator theory
status: proved
checked: Codex checked the wrap loss, both boundary terms and the descent argument by hand.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Backward-intertwiners-and-a-transitive-commutant-September-27-2026/paper.pdf §§3–5, weights, backward recurrence and measurable tail descent
found: 2026-12-22
---

## Statement

CHECKED general criterion. On a standard probability space with an ergodic invertible measure-preserving $\theta$, let $S$ be a bounded decomposable operator with fibers on $\ell^2(\mathbb Z)$ whose closed invariant spaces are exactly the coordinate tails $\overline{\mathrm{span}}\{e_j:j\ge s\}$, $s\in\mathbb Z\cup\{\pm\infty\}$. If a bounded $V$ commutes with $S$ and $(Vf)(\theta x)=V_x f(x)$ with $V_x e_j=b_j(x)e_{j-1}$ and measurable coefficients nonzero almost everywhere, no proper nonzero closed space is invariant under the whole commutant. The paper constructs such data explicitly.

PROVED. Let $X=\mathbb Z_2$ be the 2-adic integers with Haar probability and $\theta x=x+1$. Put $c=10,D=100$, $N_m=2^m$, $t_m=x\bmod N_m$ in $[0,N_m-1]$. On $8^{m-1}\le k<8^m$, $m\ge1$, use
\[
 a_k=c(k+1)+D(N_m-2+t_m),\qquad
 a_{-k-1}=c(k+1)+D(N_m-2+N_m-1-t_m).
\]
Set $a_{-1}=a_0=c$, $\beta_j=e^{-a_j}$ and $S_xe_j=\beta_j(x)e_{j+1}$. On $L^2(X;\ell^2\mathbb Z)$ the fiberwise $S$ has $\|S^n\|\le e^{-c\lfloor(n+1)^2/4\rfloor}$, $n\ge1$. There is a commuting contraction $(Vf)(\theta x)=V_x f(x)$ with $V_xe_j=b_j(x)e_{j-1}$, $b_j>0$ almost everywhere. Together with all scalar multipliers these operators admit no proper nonzero common closed invariant subspace.

## Why it works

The central two minima give the power bound by summing the $n$ consecutive base costs. The log corrections increase at block boundaries and cost $O(k^{1/3})$. The accumulated weights $w_{j+1}=\beta_jw_j$, $w_0=1$, meet the [matched slopes](matched-slopes.md) hypotheses with $a=5$.

Start $\widetilde b_0=1$ and solve $\widetilde b_{j+1}/\widetilde b_j=\beta_{j-1}(\theta x)/\beta_j(x)$ in both directions. Only finitely many blocks wrap almost surely since $\sum 2^{-m}<\infty$. With $\Delta a=a(\theta x)-a(x)$, the forward sum of $\Delta a$ is $\ge Dn-C(x)$ and the backward sum $\le-Dq+C(x)$ over $[-q,-1]$. CHECKED. Forward log coefficients subtract the first sum and add $a_{n-1}(\theta x)-c$. Backward coefficients add the second and $a_{-q-1}(\theta x)-c$. Both tend to $-\infty$ since $D>c$. Divide by the pointwise supremum, setting all coefficients zero on the invariant null exception.

Scalar multipliers force a measurable projection field, hence a tail threshold $s(x)$ in the extended integers. Positive weights send each tail densely onto the previous one. Thus $\theta\{s\le j\}\subset\{s\le j-1\}$, so all these probabilities equal $\Pr(s=-\infty)$, which is zero or one by ergodicity.

## Limits

No integrable bound on $C(x)$ or bounded inverse is needed. Transitivity here concerns a family in the commutant. Individual invariant subspaces of $S$ still exist. No independent check of every structural corollary.

## Tried on

- Yang–Mills (2026-12-22) — ARGUED, no direct use. The one-way tail descent is incompatible with a self-adjoint transfer having reducing spectral subspaces.
- Invariant subspace problem (2026-12-22) — ARGUED. The example isolates why absence of hyperinvariant subspaces leaves ordinary invariant tails untouched.
