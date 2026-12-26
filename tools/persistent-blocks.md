---
name: A noise window for a hidden common block decomposition
does: Witness a macroscopic entropy deficit by detecting retained block energy after Gaussian noise.
use_when: Many matrices share an unknown decomposition before smoothing and a single unitary net can search for it afterward.
kind: comparison
field: Random matrices and free entropy
status: proved
checked: Codex checked the net radius, chi-square scaling, binary entropy loss and the order of limits by hand.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/A-finite-entropy-separation-of-microstates-and-nonmicrostates-free-entropy-September-25-2026/paper.pdf §§4–6, two noise scales, specified ensembles and block event
found: 2026-12-22
---

## Statement

PROVED (event estimate with its sufficient inputs). Fix integer $p\ge2$, $0<h<1$, $t>0$, $v=1+h+t$, with
\[
 32t/p<1/8,\qquad p/(256v)>2\log(1+128\sqrt v)+\log2+8 .
\]
For a Hermitian $p$-tuple of size $d$ put $\|A\|_2^2=\sum_i d^{-1}\mathrm{Tr}(A_i^2)$, $\mathcal D_P A=(\sum_j P_j A_iP_j)_i$. Suppose $\mathbb E\|A\|_2^2\to(1+h)p$ and before independent noise one has a measurable partition $P$ of the identity into $p$ orthogonal projections with ranks $\le2d/p$ and $\|\mathcal D_P A\|_2^2>p/2$ almost surely for large $d$. Add $\sqrt t G$, where the $p$ independent GUE coordinates have variance $1/d$ in each unnormalized real Hilbert–Schmidt direction. Consider
\[
 \|D\|_2\le4\sqrt{vp},\quad
 \exists P\text{ with those rank bounds and }\|\mathcal D_P D\|_2\ge\sqrt p/4 .
\]
For large $d$ the event has probability at least $1/2$ for $A+\sqrt tG$ and at most $e^{-4d^2}$ for $\sqrt v G$. Thus the liminf of relative entropy divided by $d^2$ is at least two.

## Why it works

The witness fixed before noise sees projected noise energy in expectation at most $tp\sum(\mathrm{rank}(P_j)/d)^2\le2t$. Markov bounds that loss and total energy. CHECKED. Under the reference law use at most $(d+1)^p$ rank lists and one operator norm $1/(64\sqrt v)$ net on $U(d)$ of size $\le(1+128\sqrt v)^{2d^2}$. The norm cap makes the approximation loss at most $\sqrt p/8$. For fixed blocks the squared norm is $(v/d^2)\chi_q^2$, $q\le2d^2$. The exponential moment at $1/4$ costs at most $2^{d^2}$ against the exponent $-pd^2/(256v)$. Binary data processing then costs at most $\log 2$.

PROVED use. Take $p$ free standard semicirculars and one commuting tensor-independent uniform $p$-point marker in $[-1,1]$ with equal spacing. Small free noise $h$ keeps the marker cuts in gaps. Fixed-cutoff microstates approaching the resulting joint law inherit the block bounds by continuous approximation at those cuts. With $t=p^{3/4}$ and $p$ sufficiently large, [squared cumulants](wick-fisher.md) also give a small analytic deficit. The classical heat-flow identity and polynomial score tests lower-bound the normalized entropy gain on the **same** sequence of near-maximal initial ensembles by half the integrated free Fisher information. Subtract this gain from the terminal bound. Reoptimizing after noise would lose the comparison.

## Limits

Fix $p$ first, then $h$, then let $d$ grow. The witness may depend on the initial sample but must be independent of the added noise conditionally on that sample. I did not audit the CITED matrix convergence inputs or formalize the entropy comparison.

## Tried on

- Yang–Mills (2026-12-22) — ARGUED, no literal GUE model for Wilson data. As a falsifier for a Gaussian replacement, first identify a common gauge-covariant decomposition and prove the retained-energy event under the Wilson ensemble. If it needs an independent basis for each matrix, the net cost erases the advantage.
