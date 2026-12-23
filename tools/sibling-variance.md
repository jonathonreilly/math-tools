---
name: Variance diagonalization by sibling contrasts
does: Compute a multiscale count variance from marginal cell variances.
use_when: Different parents split independently and siblings exchangeably with fixed sum.
kind: multiscale
field: Probability
status: proved
checked: none
source: Hexagon 2612.05414v1 [Ercan, Theorems 1.1, 5.1 and Proposition 6.2](https://hexagonmath.org/pdf/2612.05414v1#page=11) [2026-12-21 L375–390](https://github.com/jonathonreilly/qubit-lattice-axiom-framework/blob/claude/ym4d-hard-route/.claude/science/physics-loops/ym4d-hard-route-20261030/library/prior/arxiv-scan-2026-12-21-astra63.md#L375-L390)
found: 2026-12-21
---

## Statement

For $n$ labelled points on the unit cube with density proportional to the product over dyadic levels $j\ge1$ of $e^{-\lambda_j}$ per pair in the same cell, $0<\inf\lambda_j$ and each finite, let $b=2^d,V_j$ be variance of one level-$j$ cell count, $V_0=0$. For $f\in L^2$ and dyadic averaging differences $\Delta_j$, $\operatorname{Var}\sum_i f(x_i)=\frac b{b-1}\sum_{j\ge1}b^j(V_j-b^{-2}V_{j-1})\|\Delta_jf\|_2^2$. Interior $C^1$ domains in $d\ge2$ have count variance of order $n^{1-1/d}$.

## Why it works

Expected conditional sibling variance is $v_j=V_j-b^{-2}V_{j-1}$ and cross covariance $-v_j/(b-1)$. Diagonalize on zero-sum contrasts and sum martingale differences. Stability after removing one penalty gives log concavity. Restoring it gives $p_{k-1}p_{k+1}\le e^{-\lambda_j}p_k^2$, controlling $b^jv_j$ by a constant times $\min(b^j,n)$.

## Limits

The identity needs the splitting laws. The surface estimate needs the stronger stability and regularity inputs. Keep a full level covariance if parents interact.

## Tried on

- Yang–Mills mass gap (2026-12-21): Open. A boundary plaquette can couple two parents even at fixed labels. Test child contrasts across parents first. A surface-order bound is still extensive for a one-box defect.
