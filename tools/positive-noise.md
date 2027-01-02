---
name: Polynomial approximation preserving positivity under cube noise
does: Approximate a noisy positive matrix function by a low-degree positive polynomial with exponentially small mean-square error.
use_when: Fourier truncation has acceptable norm error but introduces negative eigenvalues.
kind: bound
field: Analysis of Boolean functions
status: proved
checked: Codex checked the complex contraction, two-step coefficient rule and Gram approximation assuming the remaining recursion
source: https://arxiv.org/pdf/2612.35578v1 Theorem 3.4, §7 Lemmas 7.1–7.2 and equations (7.1)–(7.7), pp. 26–31
found: 2026-12-26
---

## Statement

PROVED. On the uniform sign cube let $T_\rho$ multiply Walsh coefficient $S$ by $\rho^{|S|}$. For $0<\rho<1$, integer $d\ge1$ and $Q$ taking real symmetric positive semidefinite $r\times r$ values, some degree-$\le d$ matrix polynomial $P$ is positive semidefinite at every vertex with
\[
 \|T_\rho Q-P\|_{2,F}\le C r e^{-c d(1-\rho)^{3/2}}\|Q\|_{2,\rm op}.
\]
Norms take the indicated matrix norm first and cube norm second. Constants are absolute.

## Why it works

PROVED. Write $N_u=T_{\exp(-u)}$, $[H]=HH^t$, normalize the rightmost norm to one. Lemma 7.1 gives $N_uQ=[N_aH]+R$ for any dyadic integer $p\ge2$, with $bu\le a\le u$, $R\succeq0$, $\|R\|_{2,\rm op}\le e^{-p}$ and $\|H\|_{4,F}\le\sqrt r\,2^{Dp}$ for absolute $b,D>0$. Expand the factor of a square after noise in the conditional orthonormal basis of products of centred normalized output signs. Keeping columns indexed by selected subsets preserves the semidefinite order. CHECKED. On character $L$ the $I$ column is zero unless $I\subseteq L$, else $(1-e^{-2u})^{|I|/2}e^{-u|L\setminus I|}\chi_{L\setminus I}$. Splitting time into $a',b'$ gives disjoint indices whose union has binomial split parameter $(1-e^{-2a'})/(1-e^{-2(a'+b')})$ for the squared weights. The proof uses this to truncate, repair factors by (7.7) and square the relative error while reserving noise time.

CHECKED. For Hilbert-valued $H$, complex $T_z$ contracts $L^4$ when $|z|<1$ and $4(\Im z)^2\le3(1-|z|^2)^2$. Expand one bit $v\pm zw$. The difference is bounded below by twice the form on real and imaginary parts of $\langle v,w\rangle$ with matrix $(1-|z|^2)I+2\operatorname{diag}(1,0)-2(\Re z,-\Im z)^t(\Re z,-\Im z)$, of nonnegative trace and determinant. Tensorize and set $(1+z)/(1-z)=((1+w)/(1-w))^{2/3}$. Modulo degree $\le k$ polynomials there is a zero of order $k+1$ at $w=0$. Schwarz gives distance at most $e^{-(k+1)((1-e^{-a})/2)^{3/2}}\|H\|_4$ at $z=e^{-a}$. Approximate $N_aH$ by $B$ with $k=\lfloor d/2\rfloor$ and $p$ a small constant times $d(1-\rho)^{3/2}$ rounded down dyadically. Take $P=BB^t$ and apply Hölder. For bounded exponent take zero.

## Limits

No pointwise approximation claim. The positive factor recursion is the main additional input. I did not verify every leaf and tail estimate or replay the paper's Lean files.

## Tried on

- Yang–Mills (2026-12-26) · ARGUED. Untested for centre signs conditioned on cosets. Test whether the relevant smoothing is independent sign noise and whether the residual is measured under uniform signs. A density conversion exponential in seam area or a growing matrix size can destroy the gain.
