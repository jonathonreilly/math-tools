---
name: Endpoint cancellation by simultaneous rotations
does: Identify two maps on odd Roe K-theory through componentwise deformations of unbounded length.
use_when: The endpoints separate arbitrarily far but consecutive slices stay close and fit in orthogonal summands.
kind: comparison
field: Coarse K-theory
status: proved
checked: Codex checked mixed-block propagation, the uniform continuity estimate and the role of odd parity.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Failure-of-rational-injectivity-for-maximal-coarse-assembly-October-5-2026/paper.pdf §6, stacks, rotation and cancellation, with §4.1
found: 2026-12-26
---

## Statement

PROVED (slice argument). Let Y and X be coarse disjoint unions of finite metric spaces $Y_j,X_j$, uniformly discrete with bounded geometry and only finitely many cross-component pairs at each bounded distance. On the stabilized vertex Hilbert modules $\ell^2\otimes H$, H separable infinite dimensional, take covering isometries $D_{jt}$ over 1-Lipschitz maps $Y_j\to X_j$, $0\le t\le m_j$ with $1\le m_j<\infty$. Each vertex summand maps into the prescribed vertex summand. Distinct t have orthogonal ranges and consecutive images of each vertex have distance ≤ 1. Assume the assembled endpoint maps are coarse. Conjugation by the two endpoint isometries gives equal maps on $K_1$ of the maximal locally compact Roe algebras (universal completions of bounded finite-propagation matrices of compact entries).

## Why it works

PROVED. For an algebraic T compress to each $Y_j$ obtaining $T_j$. Repeat $T_j$ for all $t<m_j$ and conjugate the sum into the doubled target by the columns
$$
 W_{jt}(\theta)=(\cos\theta\, D_{jt},\,\sin\theta\,D_{j,t+1})^{\mathsf T}.
$$
Modulo compacts these are homomorphisms. The compression defect involves a cross-component entry, so only finitely many j occur, each copied finitely often. CHECKED. Orthogonality holds separately in each row. The column operator difference has norm $2|\sin((\theta-\phi)/2)|$, so conjugation costs at most $2\|T\|\,|\theta-\phi|$ independently of the copy count. A mixed block travels at most $R+1$ for propagation R. Splitting support into matchings bounds each block's universal norm by $(2\sup_x |B_{R+1}(x)|-1)$ times concrete norm. Universality and density now give a continuous path.

At the two ends of this rotation the interior summands agree. Additivity for orthogonal homomorphisms cancels them. CITED. Exactness and $K_1(\mathcal K)=0$ lift equality out of the compact quotient.

## Limits

The compact-quotient argument alone leaves a possible $K_0(\mathcal K)$ contribution in even degree. Infinitely many copies of a single nonzero compact defect can cease to be compact. I did not recheck the general maximal index construction.

## Tried on

- ARGUED · Yang–Mills (2026-12-26) · No direct use. A single finite-rank excess is invisible modulo compacts but changes a partition trace. Orthogonal repetition controls operator norm while multiplying trace.
