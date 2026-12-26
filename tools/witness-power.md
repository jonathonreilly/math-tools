---
name: Vanishing positive powers for projection witnesses
does: A positive inner power removes extensive witness entropy while preserving a one-sided distance penalty.
use_when: An existential projection is easy to encode with auxiliary vectors but counting the witnesses would change the variational value.
kind: construction
field: Orthogonally invariant random systems
status: proved
checked: CHECKED by Codex — derived the finite-dimensional sandwich and order of limits, without checking the full Gaussian coefficient limit.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/The-spherical-perceptron-with-bi-orthogonally-invariant-disorder-September-24-2026/build/paper.tex#L184-L220 §2, distance tests | https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/The-spherical-perceptron-with-bi-orthogonally-invariant-disorder-September-24-2026/build/paper.tex#L964-L1018 §8, powered coefficient integral | https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/The-spherical-perceptron-with-bi-orthogonally-invariant-disorder-September-24-2026/build/paper.tex#L1019-L1056 §8, truncation and order
found: 2026-12-22
---

## Statement

**PROVED, finite estimate used in the shell comparison.** Let \(M\ge1\), \(Y\) a measured space with \(0<\int e^{F(y)}dy<\infty\), and \(\mu_y\) a probability kernel on witnesses. For a measurable nonnegative penalty \(g\), a measurable lower bound \(g_*(y)\le g(y,z)\), and \(\lambda,\theta>0\), put
\[
 Q=\frac1M\log\int e^{F(y)}
       \left(\int e^{-M\lambda g(y,z)/\theta}\,d\mu_y(z)\right)^\theta dy.
\]
Then \(Q\le M^{-1}\log\int e^{F-M\lambda g_*}dy\). If on a measurable target \(S\) the good witnesses \(g\le\epsilon\) have conditional mass at least \(e^{-MC}\), then
\(Q\ge M^{-1}\log\int_S e^Fdy-\lambda\epsilon-\theta C\).

## Why it works

**CHECKED.** Integrate over all witnesses for the upper bound, only the good ones for the lower. The exponent on their volume is \(\theta\) while the penalty keeps coefficient \(\lambda\). For nested subspaces and \(u_i\) in the first \(i\) blocks, \(\|y-u_i\|^2/M\) bounds the entire remaining squared mass from below. A projected witness attains equality. In a coefficient ball of dimension \(n\) and radius \(\kappa\sqrt M\), a contained witness ball of radius \(\delta\sqrt M\) costs \(n\log(\kappa/\delta)/M\) in \(C\).

**PROVED.** Row 12 controls inverses of the Gaussian span map for a fixed dimension fraction below one. It first takes the dimension limit, then \(\theta\downarrow0\), then removes a squared-norm truncation and finally sends \(\lambda\to\infty\). The one-sided tests identify the desired shell through weighted majorization. The algebraic sandwich itself needs no Haar assumption.

## Limits

**CHECKED.** A single witness of measure zero is insufficient. In a comparison of unnormalized logarithms the loss is \(M(\lambda\epsilon+\theta C)\). A dimension-limit statement discards precisely such subextensive errors.

## Tried on

- **ARGUED · SU(2) (2026-12-22), untested.** For existential gauge choices on a block, compare an admissible gauge neighborhood with an integral over auxiliaries. Reject a direct pressure estimate if the neighborhood cost in total log units cannot be made uniformly small on both boxes with a common positive power. Nothing here proves that uniformity.
