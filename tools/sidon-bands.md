---
name: Many large singular values from separated pair sums
does: Forces a positive fraction of singular values to survive arbitrary phases on narrow matrix bands.
use_when: Four steps closing a trace cycle must pair the band labels.
kind: bound
field: Analytic number theory and matrix analysis
status: proved
checked: CHECKED by Codex — finite fourth-moment inequality and thresholds by hand
source: https://raw.githubusercontent.com/openai/math/0364b3e06d1c3b91010358658966a9ae79491f15/preprints/Synthetic-arithmetic-cohomology-IV-L-functions-of-abelian-varieties-December-25-2026/paper.pdf §47, Lemma 47.6, pp. 272–273
found: 2026-12-28
---

## Statement

PROVED for prime logarithms. CHECKED finite version. Take $d\times d$ complex matrices $A_s$ labeled by a finite nonempty set of reals. Require support only where $|u_j-u_k-s|\le w$ for real grid points $u_j$, $w\ge0$. Any two distinct unordered pairs of labels, repetitions allowed, have sums separated by more than $4w$. Suppose $\|A_s\|_{\rm op}\le K$ and $\|A_s\|_F^2\ge ad$ with $a>0$. For $M=\sum c_s A_s$, $S=\sum|c_s|^2>0$,
$$\#\{i:\sigma_i(M)\ge\sqrt{aS/2}\}\ge d\,a^2/(8K^4).$$

## Why it works

CHECKED. Different bands are disjoint by comparing pairs with a common extra label, so $\operatorname{tr}(MM^*)\ge adS$. In the fourth trace, the four differences of grid points telescope. Hence $s_1+s_3$ is within $4w$ of $s_2+s_4$, forcing a pairing. Each trace costs at most $dK^4$, so $\sum\sigma_i^4\le2dK^4 S^2$. Below threshold at most $adS/2$ of the second moment is spent. Cauchy–Schwarz on the rest gives the count.

In the paper $s=\log p-6L$, $p\le R^{0.08}$, $w=R^{-1/2}$. Unequal products differ by an integer step and hence in log by at least $R^{-0.16}$. Unique factorization gives the pairs. There the second moment lower bound is on the sum, which suffices verbatim.

## Limits

Prime powers must be removed or counted for extra collisions. Truncation errors of small trace norm may be handled by counting singular values of the error and lowering the threshold. The prime correlation asymptotics and ensuing zero count were not checked.

## Tried on

- Yang–Mills (2026-12-28). ARGUED — Open as a falsifier. For an off-diagonal block of a normalized transfer power compressed away from the vacuum, many singular values force a large Hilbert–Schmidt trace. First measure the additive coincidences of the actual shifts. Equally spaced flux labels fail immediately. This gives a lower bound and cannot prove small trace.
- Pair correlation of zeta zeros (2026-12-28). ARGUED, untested. Try separated prime diagonals for rank bounds and stop when products fit inside the smoothing width.
