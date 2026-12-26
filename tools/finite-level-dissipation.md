---
name: Displacement from total loss in repeated averaging
does: Bounds every intermediate displacement by square loss and the number of coordinates, independently of the number of updates.
use_when: Many nearly invisible contact projections act on a fixed cluster and adding individual displacement bounds diverges.
kind: bound
field: Reflected diffusions
status: proved
checked: CHECKED by Codex by adding a cemetery value, computing the Jensen deficit and constructing a rotating-projection obstruction. Passage to reflected Brownian paths not independently verified.
source: https://github.com/openai/math/blob/25d68c071b/preprints/Uniform-real-Lipschitz-surfaces-on-the-triangular-lattice-October-6-2026/paper.pdf §4, averaging and cluster displacement, and §5, stable finite products
found: 2026-12-22
---

## Statement

**PROVED, matrix form.** Let \(v^j=A_jv^{j-1}\) in \(\mathbb R^H\), \(j=1,\ldots,m\). Each \(A_j\) is symmetric with spectrum in \([0,1]\), entrywise nonnegative and row and column sums at most 1. Put \(D=\|v^0\|^2-\|v^m\|^2\). Then
\[
 \max_{i,j}|v_i^j-v_i^0|\le (4H+1)\sqrt D.
\]
For doubly stochastic updates one may omit zero from the initial levels and shift all inputs by a common constant. The paper gives an absolute-constant version for cluster updates and one-sided tails.

## Why it works

**CHECKED.** Each jump has squared norm at most the loss at that step by \((1-\lambda)^2\le1-\lambda^2\). Each partial product is substochastic in rows and columns. Interpret each row as a distribution on the initial values with missing mass put at zero. The sum of the row variances is at most \(D\), since the column sums are at most one. Hence each coordinate is within \(\sqrt D\) of an initial level or zero. A gap greater than \(4\sqrt D\) between consecutive levels cannot be crossed by steps of size at most \(\sqrt D\). There are at most \(H\) gaps. The case \(D=0\) follows from zero jump size.

**PROVED application.** Synchronously reflected heights on a regular isolated contact episode lose their normal difference at first common activation. A free edge replaces its endpoint differences by their mean. Multiple active contacts give component projections or mixtures. For a nonnegative tail \(u'\le Au\), factor out a diagonal contraction as a separate step. Grouping a whole product as one self-adjoint matrix would be invalid.

## Limits

**CHECKED counterexample.** Without the coordinate-mixture constraint take lines in the plane at successive angles \(j\pi/(2m)\) and project onto each, starting at \((1,0)\). Final length is \(\cos(\pi/(2m))^m\to1\), but displacement tends to \(\sqrt2\). Even entrywise nonnegative projections here need not be substochastic. Positivity in Hilbert space alone is insufficient.

## Tried on

- **Yang–Mills (2026-12-22) · CHECKED, failed for unrestricted projections.** Gauge-covariant averaging may rotate frames across a path. Test a sequence of slowly rotating rank-one projections as above before summing squared errors. The example excludes that operator-only argument. It makes no assertion about an actual Wilson update.
