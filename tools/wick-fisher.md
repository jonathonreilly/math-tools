---
name: Squared free cumulants bound the Fisher deficit
does: Control excess free Fisher information after semicircular smoothing by an orthogonal series of higher cumulants.
use_when: A sparse cumulant array is much smaller in square sum than after taking absolute sums over indices.
kind: bound
field: Free probability
status: proved
checked: Codex checked adjacent-pair cancellation, coefficient order, variance normalization and summation by hand.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/A-finite-entropy-separation-of-microstates-and-nonmicrostates-free-entropy-September-25-2026/paper.pdf §§3–4, Wick testing and squared-cumulant Fisher proposition
found: 2026-12-22
---

## Statement

PROVED. In a von Neumann algebra with faithful normal tracial state let $C$ be a bounded centered self-adjoint $n$-tuple with $\tau(C_iC_j)=\delta_{ij}c_i$. Add a standard semicircular family $S$ free from the tuple, $Z=C+\sqrt u S$, $u>0$, $v_i=c_i+u$. The free Fisher information $\Phi^*(Z)=\sum_i\|\xi_i\|_2^2$ uses conjugate variables defined by $\tau(\xi_i P(Z))=\sum_{P=Lx_iR}\tau(L(Z))\tau(R(Z))$ on monomials, $\xi_i\in L^2(W^*(Z))$. Then
\[
 \sum_i v_i^{-1}\le\Phi^*(Z)\le n/u,\qquad
 0\le\Phi^*(Z)-\sum_i v_i^{-1}
 \le u^{-2}\sum_{r\ge2}u^{-r}\|\kappa_{r+1}(C)\|_2^2
\]
when the latter series is finite. Here $\kappa_m$ are free cumulants (moments sum products over noncrossing partitions), and the squared norm sums all ordered entries. The first bounds need no summability.

## Why it works

For an index word $J$ of length $r$, form $U_J$ by summing over disjoint **originally adjacent** pairs deleted from the corresponding $S$ word, each deletion weighted by minus its Kronecker delta. CHECKED. Any internal pairing has an innermost originally adjacent pair, so inclusion-exclusion cancels it. In $\tau(U_J^*P(Z))$ the remaining initial letters pair outward, selecting $J$ in order and giving $u^{r/2}$ times the sum of products of the $r+1$ gap traces. This also proves Wick orthonormality and gives $\xi_i=u^{-1/2}E[S_i\mid W^*(Z)]$.

Expand the cumulant block containing $Z_i$ in $\tau(Z_iP(Z))$. Its covariance term is $v_i\tau(\xi_iP(Z))$. The remainder $Z_i-v_i\xi_i$ is the orthogonal projection of
$\sum_{r\ge2,J}u^{-r/2}\kappa_{r+1}(C_i,C_J)U_J^*$.
The trace pairing is bilinear. Its projected squared norm equals $v_i^2(\|\xi_i\|_2^2-v_i^{-1})$. Bessel's inequality gives the result. For $\|\kappa_m\|_2\le K^m p^{m/4}$ and $u>2K^2\sqrt p$ the deficit is $\le2K^6p^{3/2}u^{-4}$.

PROVED · Sparse input in §4. Append to $p$ free standard semicirculars a single commuting, tensor-independent marker $Y$, uniform on the $p$ equally spaced points of $[-1,1]$, $p\ge2$. Then the preceding estimate holds with $K=128$. CHECKED. In each product of block moments from Möbius inversion, delete marker positions. Every remaining block needs an equal-index noncrossing pairing. Pairings from different blocks cannot cross, so on $b$ unmarked positions at most $4^b p^{b/2}$ assignments contribute. This bounds the total support by $(1+4\sqrt p)^m$ at order $m$. Each entry costs at most $32^m$ from the CITED Catalan bounds $4^m$ on both the number of partitions and the absolute Möbius coefficient, and a $2^m$ norm bound. Taking the square root of the support size gives the stated estimate. The marker simultaneously supplies the common cuts in [persistent-blocks](persistent-blocks.md).

## Limits

No small-noise control from a divergent series. Ordinary Gaussian noise and classical cumulants would require a different calculation. CITED cumulant calculus was not independently derived.

## Tried on

- Yang–Mills (2026-12-22) — ARGUED, no direct application to finite-color Wilson links. Test the free fourth-moment rule before adopting a free expansion. A centered real Gaussian of variance one has fourth moment three versus two for the semicircle.
