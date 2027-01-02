---
name: Finite measurements near a rank change
does: Recovers a singular scale and nuisance parameters from one fixed compression by separating a normal derivative.
use_when: The limiting operator has fixed rank and the first new term points out of its range.
kind: comparison
field: Inverse problems
status: proved
checked: Codex checked the normal block, secant compactness and conversion to log error
source: https://arxiv.org/pdf/2612.36832v1 Lemmas 3.2, 3.4–3.5 and Theorems 3.6, 4.1, pp. 9–12
found: 2026-12-28
---

## Statement

PROVED (sufficient version). Let \(K\) be a compact subset of a finite-dimensional manifold with a metric \(d\) locally equivalent up to constants to coordinate distance. On a neighborhood of \(K\times\{0\}\) let \(F(q,s)\) be operator-norm \(C^1\) into compact self-adjoint operators on a separable real Hilbert space. Assume \(F_0=F(\cdot,0)\) is injective on \(K\) with injective differential there. For \(Q_q\) the projection onto \(\ker F_0(q)\), assume
\(Q_q D_qF_0[v]Q_q=0\) for every tangent \(v\) and \(Q_q\partial_s F(q,0)Q_q\ne0\).
For any fixed orthonormal basis with initial projections \(P_m\), there are \(c,C,s_0>0,m_0\) such that for \(q,q'\in K,\ s,t\in[0,s_0],\ m\ge m_0\),
\[
 c(d(q,q')+|s-t|)\le\|P_m(F(q,s)-F(q',t))P_m\|\le C(d(q,q')+|s-t|).
\]

## Why it works

CHECKED. If \(F_0=UBU^*\) with differentiable full-column \(U\) and invertible \(B\), every differentiated term retains a factor killed on the left or right. A scale derivative \(-\theta dd^*\) survives if \(\theta\ne0\) and \(Q_qd\ne0\). This gives injectivity of the joint derivative. A violating sequence with shrinking scale interval and increasing \(m\) has a normalized secant subsequence converging to a nonzero chord divided by its length, or to the derivative on a nonzero limiting direction in coordinates. Compactness of that limit makes two-sided compression converge in norm.

In the paper \(s=1/\log(1/h)\) for \(0<h<1\), with \(s=0\) at collision. For \(s>0\) the scale can be recovered as follows. Given a best fit with data error \(\delta\), \(|\hat s-s|\le2\delta/c\), so \(4\delta\le cs\) implies \(|\log(\hat h/h)|\le4\delta/(cs^2)\).

## Limits

No constructive sensor count. No uniformity over growing parameter dimension. I did not audit the full Green function expansion or smooth regularization.

## Tried on

- Yang–Mills (2026-12-28) · ARGUED. Untested diagnostic for a finite family of effective boundary kernels. Compress a proposed new channel off the fitted range on both sides. A zero normal block kills this criterion. Even success leaves every unmodeled channel unconstrained.
