---
name: Four-digit cancellation against a free linear phase
does: Bound a borrow-count characteristic function uniformly in an additional Fourier twist.
use_when: One compensating frequency can defeat each path comparison individually, but two paths of different borrow duration can be reset to the same state.
kind: bound
field: Probabilistic number theory
status: proved
checked: CHECKED (Codex) by constructing the two reset pairs, including extreme digits, and computing the triangle loss.
source: https://github.com/IulianRobert94/pascal-row-laws/blob/5631e6067d2fedcf105a9fd0ce5200724a50738b/paper/pascal-row-laws.pdf pp. 2, 4–5, 9–10, Lemmas 4 and 9
found: 2026-12-28
---

## Statement

PROVED. For a prime $p$, integer $n\ge0$, length $a\ge1$, let $X_i(k)$ indicate a borrow after subtracting the low $i$ base-$p$ digits of $k$ from those of $n$. Write $u_i=((n\bmod p^i)+1)/p^i$ and $V=(p+1)\sum_{i=1}^a u_i(1-u_i)/(p-1)$. For every real $\alpha$, $|t|\le\pi$ and $|h(0)|,|h(1)|\le1$,
$$
\left|p^{-a}\sum_{0\le k<p^a} h(X_a(k)) e^{i\alpha k+it\sum_{i=1}^a X_i(k)}\right|\le C_p e^{-c_p Vt^2}
$$
with constants independent of the row, length and twists.

## Why it works

CHECKED. Number digits from zero, $X_0=0$, $X_{j+1}=\mathbf1_{e_j+X_j>d_j}$ with $e,d$ the digits of $k,n$. Skip pairs $d_{j-1},d_j$ equal to two zeros or two maximal digits. On any other pair choose $e_{j-1}$ forcing $X_j=b$ with $0\le d_j-b\le p-2$. For $d_j=0$ use zero, for $d_j=p-1$ use the maximum, otherwise either reset works. Compare the two choices $d_j-b,d_j-b+1$ at $j$. At $j+1$ copy the difference using equality with $d_{j+1}$, or reset by inequality. Reset at $j+2$ in both versions.

The paired gaps are $\alpha p^j+t$ and $\alpha p^j+2t$. One has circular distance at least $|t|/2$ from zero. Both paths in that pair end together, saving at least $2p^{-4}(1-\cos(t/4))$ in absolute row sum. Greedily use disjoint blocks, losing at most two terminal positions and a factor four. Between active pairs $u_i$ approaches an endpoint geometrically, so $V$ costs only a bounded amount per run.

## Limits

ARGUED. Long constant extreme runs can have tiny variance. Constants depend on the base. The multiple-prime argument needs differencing and sufficient low-digit variation. I did not verify the joint local limit.

## Tried on

- Yang–Mills (2026-12-28) — ARGUED possible test for a signed expansion only. Seek two equal-boundary path pairs with identical nuisance phase and a separated residual phase. Positive Wilson integrands alone give no phase separation. Vanishing path weights at weak coupling kill any uniform gain.
- Erdős 684 (2026-12-28) — ARGUED the growing prime range and worst rows are immediate obstacles to using the fixed-prime estimate.
