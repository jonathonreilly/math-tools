---
name: Star attachments realize independent affine shifts
does: Turn correlated cycle signs into nonreal roots of a single averaged characteristic polynomial.
use_when: The two blocks can be decorated separately but must share one spectral variable.
kind: counterexample
field: Spectral graph theory
status: proved
checked: Signs, derivative, integer rounding and persistence of a nonreal root (Codex, by hand)
source: https://hexagonmath.org/2612.08285v1 §4 Lemma 7 p. 6
found: 2026-12-26
---

## Statement

PROVED. Orient two disjoint simple even cycles of lengths $L,M\ge4$ by any joint law. Write $B$ for skew adjacency with edge entries $\pm1$, and $\sigma_j$ for their cyclic products. If $\operatorname{Cov}(\sigma_1,\sigma_2)\ne0$, there are finite trees attached at vertices such that $\mathbb E\det(xI+iB)$ of the enlarged graph has a nonreal zero. Extend the orientations arbitrarily while preserving the old law.

## Why it works

The long permutations in each determinant contribute $-2(-1)^{L/2}\sigma_1$ and its counterpart. All other terms are deterministic. Hence independent spectral variables give $A(y_1)B_0(y_2)+C$ with $A,B_0$ monic even real polynomials and $C=\pm4\operatorname{Cov}\ne0$. Choose $y_2$ in the upper half-plane with nonreal $B_0(y_2)$. A solution of $A(y_1)=-C/B_0(y_2)$ is in that half-plane by evenness. Write $y_j=u_j+i\tau s_j$ with common $\tau>0$ and $s_j>2$.

At every vertex in block $j$ add $K^2$ pendant vertices and join it to centers of $n_\mp$ stars with $K^2\pm J$ leaves respectively, $J=\lfloor K^{3/2}\rfloor$. Each star with $m$ leaves subtracts $x/(x^2-m)$ from that block's spectral variable by elimination. Choose $n_- - n_+=u_j J/K+O(1)$ and $n_-+n_+=(s_j-2)K/2+O(1)$ by rounding half-sums. CHECKED. Both counts can be nonnegative. At $K$ the effective variable has value $(n_--n_+)K/J$ and derivative $2+2K^2(n_-+n_+)/J^2+(n_--n_+)/J$. The second derivative on bounded translates is $O(K^{-1/2})$. Thus at $K+t$ it tends locally uniformly to $u_j+s_jt$. A small disk around $i\tau$ off the real axis retains a zero by Rouché. Eliminated tree factors have only real zeros.

## Limits

This changes size and degrees drastically. Center signs cancel because bridges enter twice. I did not check the exhaustive small-graph search.

## Tried on

- Yang–Mills (2026-12-26) — ARGUED. No direct use seen. The star freedom changes the Wilson lattice and its local action.
