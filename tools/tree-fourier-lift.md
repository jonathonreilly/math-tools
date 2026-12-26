---
name: Uniform circle deformation on a tree
does: Encode an almost commuting pair in a near inclusion while retaining a finite-dimensional obstruction to small embeddings.
use_when: One needs a uniform estimate on the whole unit ball and a way to recover the original matrices.
kind: counterexample
field: Operator algebra perturbations
status: proved
checked: Codex checked the path estimate, Fourier reordering and joint compression by hand.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Near-Inclusions-of-von-Neumann-Algebras-Without-Small-Spatial-Embeddings-October-5-2026/near-inclusions.pdf §§2–4, circle family, near inclusion and finite corner
found: 2026-12-22
---

## Statement

PROVED. Let $F$ be the free group on $s_1,s_2,\ldots$, $K=\ell^2 F$, $p$ the root projection. There are representations $\pi_z(g)=\sum z^k A_k(g)$ for $|z|=1$ with $\|A_k(g)\|\le c_k=1_{k=0}+4\,2^{-|k|}$ for every $g$, and $\pi_z(s_j)\to zp/2$ weakly. Set $S_i=\sum_k |k|^i c_k$ for $i=0,1$ using weight one for $i=0$.

For unitary matrices $U,V$ on a common nonzero space $D$, substitute $U,V$ for $z$ on separate $K$ legs and the same $D$ leg to get representations $a,b$ on $L=K\otimes K\otimes D$. On $\ell^2(F^2)\otimes L$ let $W$ have diagonal $a(x_1)b(x_2)$, and $\lambda,\rho$ denote left and right translations. Then
\[
 M=W(\lambda(F^2)''\otimes I)W^*,\quad N=(\rho(F^2)\otimes I)',\qquad
 \sup_{X\in M_1}\mathrm{dist}(X,N)\le2S_0^2S_1^2\|UV-VU\|.
\]
For the clock and shift $Ue_j=e^{2\pi ij/n}e_j$, $Ve_j=e_{j+1\bmod n}$ this tends to zero, while $\inf_{uMu^*\subset N}\|u-I\|$ over unitaries stays bounded away from zero as $n\to\infty$.

## Why it works

CITED tree representation, derived again in the paper. Recursively set $\xi_e=\delta_e$, $\xi_x=(\xi_{\rm parent}+\sqrt3\,\delta_x)/2$. The Gram kernel is $2^{-d(x,y)}$, so translation on $\xi$ is unitary $\pi$. Twist by $z^{q(g)}D_z\pi(g)D_z^*$ with $q(s_i)=1$, $D_z\delta_x=z^{-q(x)}\delta_x$. CHECKED. $\pi(g)\lambda(g)^*$ differs from identity only along the root path to $g$. Its entries there decay as $2^{-|a-b|}$ and phase degree is at most $|a-b|$. Row and column sums give $c_k$. In the conjugated matrix reorder $U^kV^{m-p}U^{-h}$ to $U^{k-h}V^{m-p}$. Each term factors through left and right diagonals costing $c_kc_mc_pc_h$, with reordering cost $|m-p||h|\|[U,V]\|$. The resulting blocks depend only on $xy^{-1}$.

A small implementing unitary would give a representation after multiplying the conjugated left translations by right translations. The two factor algebras commute. Weak limits along generators recover half the clock and shift on their respective root supports (conjugation of nontrivial words escapes finite sets). Cut each rescaled limit's squared modulus at $1/2$. The product of these projections is close to the joint root and can be rotated back by the polar part of $PE+(1-P)(1-E)$ for new and old projections $P,E$. CHECKED. Compress each element first by its own projection, then the other. The results still commute across adjoints, so their polar parts commute. This contradicts the integer $\mathrm{Tr}\log(UVU^*V^*)/(2\pi i)$, one for the clock pair and zero for commuting matrices, constant on short paths avoiding the log cut.

## Limits

The approximant need not be contractive. Large implementing unitaries exist. The argument is one-sided and the obstruction uses growing matrix dimension. No independent audit of all weak-limit steps.

## Tried on

- Yang–Mills (2026-12-22) — ARGUED, no direct use for fixed SU(2). As a falsifier of dimension-uniform near-commuting replacements on larger spaces, first test whether admissible flux sectors contain the clock pair. A fixed two-dimensional color space does not.
