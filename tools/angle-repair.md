---
name: Repairing negative angles at two scales
does: Make squared distances satisfy triangles at bounded global cost and logarithmic relative cost on short edges.
use_when: A uniform correction would swamp the smallest interfaces but angle defects also admit a local bound.
kind: comparison
field: Metric embeddings
status: proved
checked: CHECKED by Codex — derived the positive kernel and the two edge costs, including distinct charts. No verification of the full random chart construction.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Near-square-root-logarithmic-integrality-gaps-for-uniform-sparsest-cut-September-24-2026/Near-square-root-logarithmic-integrality-gaps-for-uniform-sparsest-cut-September-24-2026.pdf §4, triangle repair lemma
found: 2026-12-26
---

## Statement

**PROVED.** Partition a finite set into charts. Within each chart let \(\delta\) be a nonnegative multiple of an \(\ell_1\) distance, and set it to infinity across charts. Suppose real Hilbert vectors \(P_x\) satisfy for all \(x,y,z\), with \(r>0\),
\[
 \langle P_x-P_z,P_y-P_z\rangle\ge-\min\{r,\delta(x,z),\delta(y,z)\}.
\]
Then \(d(x,y)=\|P_x-P_y\|^2+c(x,y)\) is a squared Hilbert distance satisfying all triangle inequalities, possibly vanishing off the diagonal. Here
\[
 c(x,y)=8\int_0^r(1-e^{-\delta(x,y)/s})\,ds\le8r .
\]
It vanishes at \(\delta=0\) and for \(0<\delta\le r\) is at most \(8\delta(1+\log(r/\delta))\).

## Why it works

**CHECKED.** Realize each scalar coordinate distance as the squared distance of two interval indicators. Thus \(e^{-\delta/s}\) is positive semidefinite by the Gaussian characteristic function, with independent blocks for different charts. Take added vectors with Gram matrix \(4\int_0^r e^{-\delta/s}ds\). At vertex \(z\) the angle integrand without the factor four is at least \((1-e^{-\delta(x,z)/s})(1-e^{-\delta(y,z)/s})\) by the triangle inequality for \(\delta\). On scales below the stated minimum this is at least \((1-e^{-1})^2>1/4\). Nonnegative total angle is precisely the squared-distance triangle condition. Integrate \(\min(1,\delta/s)\) to bound the loss.

## Limits

The local angle bound must hold against **every** third point, including other charts. Global error alone only licenses a uniform repair. No control of the rank of the corrected Gram matrix is promised.

## Tried on

- **ARGUED — SU(2) Wilson theory (2026-12-26), no direct use.** Repairing a distance between boundary states changes their inner products. It need not preserve the transfer semigroup or its normalization.
- **ARGUED — Sharp distortion of negative-type metrics into \(L_1\) (2026-12-26), open as an improvement.** Test any proposed log-free repair first on a chain with defects on every dyadic scale. In this construction the integrand above the edge scale is of order \(\delta/s\), which forces the logarithm.
