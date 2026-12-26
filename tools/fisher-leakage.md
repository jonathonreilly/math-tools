---
name: Cross-coupling in restricted least squares
does: Separates retained derivative error from leakage through omitted directions and the optimization residual.
use_when: A surrogate is trained or checked only on the leading right singular space of a reference model.
kind: comparison
field: Inverse problems
status: proved
checked: CHECKED by Codex from the two normal equations and the orthogonality of right singular subspaces
source: https://arxiv.org/pdf/2612.41307#page=5 (Theorem 1, pp. 5–6, Appendices H and J, pp. 46–48)
found: 2026-12-26
---

## Statement

**PROVED.** For affine whitened maps $f,g:\mathbb R^d\to\mathbb R^m$ with Jacobians $J,K$, let $V$ contain $r\ge1$ orthonormal leading right singular vectors of $J$, $Q=I-VV^\top$, $A=JV$, $B=KV$. Use Euclidean and operator norms. Suppose $\delta=\sigma_r(J)-e>0$ where $e=\|(K-J)V\|$. Fix data $y$, origin $a_0$, and let $\hat a$ minimize $\|f(a)-y\|$ on $a_0+\operatorname{ran}V$. For any $a$, put $q=Q(a-a_0)$, $L=\|g(a)-y\|^2/2$ viewed as a function of $a$. Then
$$\|V^\top(a-\hat a)\|\le
\frac{\|g(\hat a)-f(\hat a)\|}{\delta}
+\frac{e\|f(\hat a)-y\|}{\delta^2}
+\|B^\dagger KQ\|\,\|q\|
+\frac{\|V^\top\nabla L(a)\|}{\delta^2},$$
$$\|B^\dagger KQ\|\le\frac{\|(K-J)Q\|}{\delta}+\frac{e\,\sigma_{r+1}(J)}{\delta^2},$$
with missing singular values zero.

## Why it works

**CHECKED.** The simulator residual $z$ obeys $A^\top z=0$, so $B^\top z=(B-A)^\top z$. Expand $B^\top(g(a)-y)$ about $\hat a$, invert $B^\top B$, and use $\sigma_{\min}(B)\ge\delta$. For the last bound split $KQ=(K-J)Q+JQ$ and use $A^\top JQ=0$.

## Limits

Only a retained-coordinate estimate. The complementary error adds separately in quadrature. The affine hypotheses cannot be replaced by tangent agreement at one point. The empirical PDE inversions were not replayed.

## Tried on

- Yang–Mills (2026-12-26) · ARGUED, untested as a diagnostic for matching effective couplings. Perturb a discarded observable while keeping retained probes fixed. Unbounded leakage or a vanishing smallest retained singular value kills this certification. It does not prove identifiability of the full theory.
