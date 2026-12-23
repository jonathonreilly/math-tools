---
name: Angular rigidity from a second positive frame
does: Eliminates every nonconstant angular mode using positivity at two angle origins and an integer slope bound.
use_when: Moments are trigonometric polynomials after continuation and a diagonal reflection is available.
kind: rigidity
field: Euclidean quantum field theory
status: proved
checked: Codex checked the extremal coefficient argument and equality example, and proved the slope step in standalone Lean (work/Angular.lean). The analytic construction was not fully audited.
source: https://hexagonmath.org/pdf/2611.00321v2 §15, Theorem 15.1 p. 161, Propositions 15.21, 15.25, 15.32–33 and Lemma 15.35 pp. 174–183.
found: 2026-12-22
---

## Statement

**PROVED · algebraic core.** Consider families of angular trigonometric polynomials of order $n=0,1,\ldots$ with frequencies in $4\mathbb Z$, $|\ell|\le3n$. Let $M_n$ be the largest absolute frequency occurring at order $n$, zero for a constant or empty family. For every split $n=a+b$, a nonzero extremal frequency, if present, must be realized by a cross entry of a $2\times2$ matrix of such polynomials, diagonal orders $2a,2b$, both cross orders $n$. Require this matrix to be positive semidefinite at $\theta=i s$ for all real $s$, and for $a=b$ also at $\pi/4+i s$. Then all polynomials are constant.

**PROVED · application.** HP Theorem 15.1 takes a translation-invariant probability law of tempered distributions on $\mathbb R^3$ valued in two-forms, optionally plus a scalar. Assume $\mathbb E e^{F(f)}\le e^{C(\|f\|_1+\|f\|_2^2)}$ for all real Schwartz tests and reflection positivity of the characteristic functional in the three coordinate and six $x_i=\pm x_j$ planes. That is, $[\mathbb E e^{iF(f_a-\theta^* f_b)}]$ is positive semidefinite for each finite list supported strictly on one side, with the tensor pullback. Then all moments on pairwise disjoint test supports are $O(3)$ covariant.

## Why it works

**CHECKED** Choose the sign of $s$ amplifying the extremal cross mode. Cauchy–Schwarz gives $2M_{a+b}\le M_{2a}+M_{2b}$. At the equal split divide the matrix by $e^{M_{2a}|s|}$ and take the limit. A positive matrix with nonzero cross term has positive diagonal. The second origin multiplies its leading coefficient by $(-1)^{M_{2a}/4}$, forcing $8\mid M_{2a}$. Now $g(j)=M_{2j}$ is discretely convex by the split $(j-1,j+1)$. One positive increment forces every subsequent one to be at least eight, impossible since $g(j)\le6j$. Use $(n,0)$ for odd orders.

**PROVED** HP first obtains a spectral cone, then glues ordered kernels into an entire angular function on tuples ordered in a planar cone of half-angle $\pi/4$. Exponential type bounds the degree. Positivity is continued as a kernel by derivative Gram matrices. The rotated law still has the same four reflecting lines in that coordinate pair. Testing realizes each split, and separate translations propagate invariance to distinct points.

## Limits

**CHECKED** The algebra works with $|\ell|\le c n$ for $c<4$. At $c=4$ take entries $e^{4i(a+b)\theta}$ indexed by nonnegative lengths $a,b$. Both required matrices are positive outer products at the indicated imaginary angles, including the equal split at the shifted origin. Cubic symmetry alone does not provide the second positivity. Coincident supports need a separate argument.

## Tried on

- **ARGUED · Four-dimensional Yang–Mills (2026-12-22), open for reconstruction.** LANE ro1-vs-ca.md line 119 already uses top harmonics and convexity. Here one extra frame gives a short divisibility proof. Test the actual angular growth of a renormalized scalar observable first. Degree four per insertion exhausts this bound. This cannot produce a gap.
- **ARGUED · Three-dimensional Ising scaling limit (2026-12-22), untested.** Test diagonal positivity and the uniform exponential-moment hypothesis on an infinite-volume limit before using the scalar specialization.
