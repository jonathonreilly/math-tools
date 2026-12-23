---
name: Dual Bernoulli realization of graph norms
does: Four mixed norms on graph edges give simultaneous complemented copies in conjugate Lp spaces.
use_when: Rows, columns and the entire matrix need distinct square-function scales.
kind: construction
field: Banach space theory
status: proved
checked: Exact biorthogonality and row and column cost scaling by Codex (hand check)
source: https://hexagonmath.org/2612.05814v1 §6, Proposition 6.1, equations (6.1)–(6.3), pp. 38–40
found: 2026-12-22
---

## Statement

PROVED. Let $q>2,\ p=q/(q-1),\ 1/r=1/2-1/q$. At level $n$ take a countable bipartite graph, powers of two $N_n,k_n\ge1$, $\delta_n=N_n^{-1/r}$, and a set $H_e$ of $k_n$ labels per edge. At each vertex at most $Ck_n$ labels occur on incident edges. Complete finite edge arrays $z$ under the maximum of the four norms
$$\|z\|_q,\quad\|(\delta_n\|z_{nu\cdot}\|_2)_{nu}\|_q,\quad
\|(\delta_n\|z_{n\cdot v}\|_2)_{nv}\|_q,\quad
\|(\delta_n^2 z_e)_e\|_2$$
to obtain $Y$. For $e=(n,u,v)$ take independent Bernoulli variables $\sigma_{nt},\xi_{ntu},\zeta_{ntv}$ of means $1/k_n,1/N_n,1/N_n$ and independent symmetric signs $\epsilon_{nte}$. For $s=p,q$ put
$$F_s z=\sum_e \sum_{t\in H_e}N_n^{2/s}\sigma_{nt}\xi_{ntu}\zeta_{ntv}\epsilon_{nte}z_e.$$
Then $F_q:Y\to L^q$, $F_p:Y^*\to L^p$ are bounded in terms of $q,C$, and $\int F_p x F_qz=\sum x_ez_e$. Hence $F_sF_{s'}^*$ projects onto the corresponding range.

## Why it works

CHECKED. The signs remove unequal edges and labels. Each diagonal coefficient is $k_nN_n^2/(k_nN_n^2)=1$. On the $q$ side, condition on labels and use the positive independent sum moment estimate first across groups and then across rows and columns. For $b=q/2$, the row factor is $N_n^{1-b}=\delta_n^q$. On the dual side $p/2<1$ gives subadditivity and Jensen, yielding $N_n^{1-p/2}=\delta_n^{-p}$. Count the labels at each vertex and decompose the dual as the infimal sum of the four dual norms.

## Limits

The Bernoulli variables indexed by a vertex are shared by incident edges for that label. Independent edge-by-edge sampling would change the norms. I did not audit the later graph factorization bounds.

## Tried on

- Yang–Mills (2026-12-22) — ARGUED. No direct use seen. The lower estimate uses a designed product probability space and independent signs.
- Complemented subspaces of $L^p$ (2026-12-22) — PROVED use. Vary incidence windows to encode inclusion modulo finitely many levels.
