---
name: Mass-weighted rank approximation of ordered kernels
does: Convert a bounded number of permuted sums of sign kernels into factorial decay for all compressed Pfaffians.
use_when: A time order couples labels by permutations and the total label mass is bounded as their number grows.
kind: bound
field: Operator estimates in cyclic homology
status: proved
checked: Codex checked the block norms, rank budget and determinant factor and tested a discrete SU(2) application.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/The-l1-Bass-Conjecture-for-Discrete-Groups-October-5-2026/l1-bass-conjecture.pdf §6, compression and last-stage singular values
found: 2026-12-28
---

## Statement

**PROVED** in §6 for the last stage with one or three contributions. **CHECKED** with explicit constants in this general form. On \(\bigoplus_y L^2(\mu_y;\mathbb R)\), take countably many finite nonatomic Borel measures on the line of total mass \(M=\sum_y\mu_y(\mathbb R)<\infty\). Sum \(h\ge1\) operators, each mapping source block \(z\) to target \(\pi(z)\) for a permutation \(\pi\) of labels. Each block kernel is \(\operatorname{sgn}(s-t),1_{s<t}\) or \(1_{s>t}\) times a constant of modulus at most 1, with input \(s\), output \(t\). Then any finite orthogonal compression of the sum \(T\) has
\[
 s_j\le 4h^2 M/j .
\]
If \(T\) is skew, any even \(k\) vectors give
\[
 \left|\operatorname{Pf}(\langle X_i,T X_j\rangle)_{i,j\le k}\right|
 \le (4h^2M)^{k/2}(k!)^{-1/2}\prod_i\|X_i\|.
\]

## Why it works

For a pair of measures set \(b=(\|\mu_z\|+\|\mu_{\pi(z)}\|)/2\), using total masses. Split their sum into \(N\) consecutive intervals of equal mass. Zero the within-interval kernels. The range now has at most \(N\) step coordinates. The error is a direct sum of norm at most \(b/N\) by the geometric mean bound on each interval. The whole block has norm at most \(b\). For tolerance \(\delta\) discard \(b\le\delta\), and take \(N=\lceil b/\delta\rceil\) elsewhere. Source and target blocks are separately orthogonal, so errors take the maximum and ranks sum to at most \(2M/\delta\). Use \(\delta=x/h\) and add the \(h\) approximants. Rank is at most \(2h^2M/x\), error at most \(x\). At \(x=4h^2 M/j\) the rank is less than \(j\) (zero mass is trivial). Compress to the span of the vectors, factor the determinant into the squared volume of their parallelepiped times the compressed determinant and take a square root.

## Limits

**CHECKED.** Fan-in without a permutation decomposition can make block errors add. The price for \(h\) growing is real in this estimate. Nonatomicity is used for equal intervals. A discrete sign matrix with uniform mass can instead be compressed from a nonatomic interval model by averaging on cells, since the same-cell sign average is zero. A symmetric product of two skew factors needs a determinant estimate, not the Pfaffian formula.

## Tried on

- **Yang–Mills (2026-12-28), worked for a normalized single loop, failed for unscaled link variations.** [Wilson test](../work/wilson-test.md) gives the mixed Hessian and a cutoff-independent normalized tail. On the zero-sum compression the root mean square of the unscaled operator norm grows as \(\sqrt3\,N/(2\pi)\) under Wilson probability when \(N/(1+\beta)\to\infty\). Try only after deriving the physical normalization and controlling the remaining modes.
- **Constructive field theory (2026-12-28), open.** For a fermionic time-ordered expansion first count how many permutations are required after spatial decomposition. Unbounded branching can erase the gain before summing diagrams.
