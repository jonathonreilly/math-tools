---
name: Prediction variance by translated strips
does: Bounds concentration of the variance assigned to wall strips by a normalized two-point function.
use_when: The half-space prediction is equivariant and one can reveal the same data in the same order for each translate.
kind: bound
field: Probability
status: proved
checked: Codex read file 04 and checked conditioning, the common order and the telescoping bound.
source: https://zenodo.org/records/25678277/files/04_Two_Wilson_Correlations.pdf (ST8)–(ST9)
found: 2027-01-01
---

## Statement

PROVED. In a law invariant under cyclic translation of $P$ strips of data, take a real centered square-integrable variable $F_0$ measurable in those strips and its translates $F_j$, $D=E F_0^2>0$. Choose an independent cyclically invariant random permutation of the strips. In this order let $\Delta_i$ be the conditioning increment when strip $i$ is revealed. Set $p_i=E|\Delta_i F_0|^2/D$ averaging also over orders and $g(j)=E F_0F_j/D$. Then
\[
 \sum p_i=1,\qquad \max_i p_i-1/P
 \le\tfrac12\sum_i|p_i-p_{i-1}|\le\sqrt{1-g(1)^2}.
\]

## Why it works

CHECKED. The increments are an orthogonal decomposition for each order. In the common direct sum over strips with the order included, the unit vectors for $F_0,F_1$ have squared block norms $p_i,p_{i-1}$ by symmetry. Their inner product is $g(1)$. Factor each difference of squared norms using the sum and difference vectors, then apply Cauchy over the blocks. The total upward variation on the cycle dominates the difference between maximum and mean.

## Limits

Correlated data are allowed. The permutation must be common and independent. Uniformly allocated variance is compatible with perfect prediction. This alone gives no bound on $D$.

## Tried on

- Wilson field (2027-01-01), CHECKED. In even periodic time with reflection through two spatial slices, condition an interior centered observation on both slices. Its predicted covariance with a spatial translate equals the covariance of the observation and the translated reflection by conditional independence of the halves. Group the wall links by spatial position into equal strips. The result applies to SU(2) and U(1). For a spatially averaged energy every $p_i=1/P$ irrespective of how much the wall predicts.
