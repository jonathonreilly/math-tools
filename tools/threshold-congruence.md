---
name: Removing forced zeros from polynomial positivity tests
does: Strip common threshold factors from a matrix pencil without changing its feasible parameters.
use_when: A semidefinite solver stalls because every polynomial block is singular at the same point.
kind: computation-to-proof
field: Scattering amplitudes
status: proved
checked: CHECKED by Codex by block divisibility and continuity at the singular point
source: https://arxiv.org/pdf/2612.41357 · Appendix H.1–H.4, pp. 99–104 (printed), especially (H.7)–(H.13)
found: 2026-12-26
---

## Statement

**PROVED** rewriting in Appendix H. Let $P_i(x)$ be finitely many real symmetric polynomial matrices of the same size, with $x=s-s_0$. Test $\sum_i c_iP_i(x)\succeq0$ on a real interval containing zero as a nonisolated point. Put $K=\bigcap_i\ker P_i(0)$ and let $U\subset K$ satisfy $u^TP'_i(0)v=0$ for all $u,v\in U$ and all $i$. In an orthonormal basis starting with $U$ let $D=\operatorname{diag}(xI_U,I)$. Replace every $P_i$ in this basis by $D^{-1}P_iD^{-1}$. The new matrices are polynomial and give exactly the same admissible $c$.

## Why it works

**CHECKED.** The $UU$ block vanishes to order two, the off-diagonal blocks to order one. For $x\ne0$ congruence preserves positivity on either side. Take limits for both directions at zero. For instance $\left(\begin{smallmatrix}x^2a&xb\\xb&c\end{smallmatrix}\right)$ reduces to $\left(\begin{smallmatrix}a&b\\b&c\end{smallmatrix}\right)$. The paper takes the common kernel of first-order forms compressed to $K$ and repeats. A nonsingular polynomial combination over the rational function field bounds the iterations since its determinant degree drops by $2\dim U$ at each successful step.

**PROVED** complementary step in §H.2. At infinity, if all diagonal degrees are at most $d$, positivity on a right ray forces every off-diagonal coefficient above $d$ to vanish by the two by two minors. Eliminate these linear constraints before solving.

## Limits

A first-order diagonal zero may admit no such factor, as in $\operatorname{diag}(x,1)$ on the positive ray. Singularity shared only by feasible combinations requires a separate argument. Neither a finite spin grid nor truncation is certified by this identity. I did not replay the solver or its claimed special rational certificate.

## Tried on

- **ARGUED · Yang–Mills (2026-12-26), untested.** In a reflection-positive Gram certificate with polynomial dependence on a scale variable, remove exact Ward null directions before trying a strictly positive remainder. Kill the proposal if a common mode has only a first-order zero or if near-null physical modes remain as the mesh shrinks. Conditioning alone cannot remove a photon.
