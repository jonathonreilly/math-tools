---
name: Matching noncommuting projections by colliding Taylor data
does: Removes wrong labels between two partitions of the identity with a controlled error.
use_when: A second interpolation table vanishes to high order near the first and swapping projections is unjustified.
kind: comparison
field: Arithmetic geometry
status: proved
checked: CHECKED by Codex — coefficient estimate and explicit operator error by hand
source: https://raw.githubusercontent.com/openai/math/0364b3e06d1c3b91010358658966a9ae79491f15/preprints/Synthetic-arithmetic-cohomology-III-Periods-heights-and-regulators-December-25-2026/paper.pdf §15, Lemma 15.8 and ensuing column calculation, pp. 110–111
found: 2026-12-28
---

## Statement

PROVED in the paper in filtered form. CHECKED here is a finite norm version. Let $A_i$ be bounded idempotents on a Banach space with $A_i A_l=0$ for $i\ne l$ and $\sum_i A_i=I$. Let $\sum_j B_j=I$ be a second finite decomposition by bounded operators. Choose one partner $\pi(i)$ per row. Assume $\|A_i B_j\|\le\epsilon_{ij}$ for $j\ne\pi(i)$. For scalar labels $p_{lj}$ put $U=\sum_{l,j}p_{lj}B_j A_l$. Then
$$\left\|U-\sum_i p_{i,\pi(i)}A_i\right\|\le
\sum_{i,l}\sum_{j\ne\pi(i)} |p_{lj}-p_{l,\pi(i)}|\epsilon_{ij}\|A_l\|.$$

One sufficient test for a wrong pair is as follows. Each unit input $v$ gives a holomorphic function $f$ on a neighborhood of the unit disk with norm there at most $M$, zero of order at least $q$ at $\delta$, $|\delta|\le1/2$, and $\|A_i B_j v\|\le C\max_{k<r}|[z^k] f|$ for $1\le r\le q$. Take $\epsilon_{ij}=CM4^q|\delta|^{q-r+1}$.

## Why it works

CHECKED. Insert the initial identity on the left. For each $i,l$ subtract the partner label across the row. Its restored contribution contains $A_i(\sum_j B_j)A_l$, so only $i=l$ survives. For the analytic test, divide out $(z-\delta)^q$. On the unit circle the quotient is bounded by $2^qM$. Cauchy's estimate and summing binomial coefficients give the other $2^q$. In the paper an intermediate read at $5w/4$ sits between depths $w$ and $3w/2$. The surplus depth pays for the norm of reconstruction.

## Limits

Count all wrong pairs and the cost of reading jets. An exponentially ill-conditioned basis can eat the gain. Only the ordered product is controlled. The transfer from arithmetic flags and the resulting regulator comparison were not independently checked.

## Tried on

- Yang–Mills (2026-12-28). ARGUED — Open as a diagnostic. For two nearby boundary-source tables first estimate reconstruction on a common complex disk after normalization. Reject if the radius shrinks with the cutoff or if the sum of wrong-pair bounds stays large. No high-order zeros for Wilson sectors are known here.
