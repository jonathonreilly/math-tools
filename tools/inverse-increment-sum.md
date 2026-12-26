---
name: Summing positive losses in moving inverse metrics
does: Compare the accumulated local losses measured in their own inverse metrics with one final inverse, uniformly in the number of scales.
use_when: Successive positive matrices need not commute and a loss at one scale reappears in later estimates with a geometric tail.
kind: multiscale
field: Noncollapsed Ricci limit geometry
status: proved
checked: CHECKED by Codex by deriving the sandwich and counting intervals charging each increment, with explicit sufficient smallness.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Bi-Lipschitz-Coordinates-at-Regular-Points-of-Noncollapsed-RCD-Spaces-September-25-2026/paper.pdf §3.3, weighted inverse increments (coordinates.tex)
found: 2026-12-22
---

## Statement

PROVED, matrix form. Fix $C\ge1$, $0<a<\gamma/4$. For $0\le i\le k$ let $Q_i$ be positive definite real symmetric matrices of the same size and $H_i=Q_i^{-1}$. In quadratic-form order assume $C^{-1}I\le Q_0\le CI$, $Q_j\le C2^{2a(i-j)}Q_i$ for $j\le i$. For $i<k$ suppose
$$
 0\le N_i\le\varepsilon Q_i,\quad
 C^{-1}N_i\le \Delta_i=Q_i-Q_{i+1}\le\varepsilon Q_i,\quad
 \Delta_i\le C F_i,\qquad
 F_i=2^{-\gamma i}I+\sum_{j\le i}2^{-\gamma(i-j)}N_j .
$$
For sufficiently small $\varepsilon$ depending only on $C,a,\gamma$,
$$
 I+\sum_{i<k}H_iN_iH_i\asymp H_k,\qquad
 \sum_{i<k}H_i F_i H_i\lesssim H_k
$$
with constants depending only on the same data.

## Why it works

CHECKED. Conjugate $\Delta_i$ by $Q_i^{-1/2}$ and apply $t\le t/(1-t)\le 2t$ on $[0,1/2]$. Thus $H_i\Delta_iH_i\le B_i=H_{i+1}-H_i\le2H_i\Delta_iH_i$ and $B_iQ_iB_i\le B_i$. The direct bound follows by telescoping. For fixed $v$ put $u_i=H_iv$ and write $M[v]=v^TMv$. If $m=i-j>0$ then
$$
 N_j[u_i]\le 2N_j[u_j]+2\varepsilon C m2^{2am}\sum_{j\le l<i}B_l[v].
$$
Indeed $u_i-u_j=\sum B_lv$, so Cauchy–Schwarz in $Q_j$ gives this bound. Each $l$ is charged by at most $m$ intervals of length $m$. The background sum costs at most $C^4|v|^2\sum_{i\ge0}2^{-(\gamma-4a)i}$. In $H_k\le H_0+2C\sum H_iF_iH_i$ the charge is absorbed if $4\varepsilon C^2\sum_{m\ge1}m^2 2^{-(\gamma-2a)m}\le1/2$ and $\varepsilon\le1/2$.

## Limits

No estimate on the largest eigenvalue of $H_k$ itself. The inequalities are directional. A total trace or determinant can still grow with dimension. The paper obtains the inputs from corrected heat averages of a harmonic Gram matrix. I did not verify the heat kernel bounds or chart iteration.

## Tried on

- Yang–Mills (2026-12-22) — ARGUED, open as bookkeeping. Try $Q_i$ equal to the expected conditional covariance of a fixed list of gauge-invariant block probes as successively finer information is revealed. Total variance gives the sign automatically. First restrict to the common nonsingular subspace and test the relative decrement at the last reveal. A fully revealing step sends $Q$ to zero and fails. Even a successful truncated comparison still needs a nonabelian estimate of the winding contribution and its multiplicities.
