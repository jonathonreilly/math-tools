---
name: Hermite repair of a spectral predictor
does: Correct exceptions whose locations vary with frequency using one narrow spectral transform.
use_when: A cheap diagonal surrogate is exactly right on most rows in each frequency.
kind: algebraic
field: Fourier algorithms
status: proved
checked: Codex checked the two inverses, factorization and call count over rings.
source: "[Hermite repair lemma](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/The-logarithmic-exponent-of-finite-Fourier-transforms-November-24-2026/build/repair.tex#L177-L241) · [Tape application, swap spectrum](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/The-logarithmic-exponent-of-integer-multiplication-on-tapes-November-24-2026/build/interchange.tex#L358-L376)"
found: 2026-12-26
---

## Statement

PROVED. Work over a commutative unital ring where $\ell\ge1$ is a unit and $W$ nodes have pairwise invertible differences. There is one invertible spectral transform on each of $W$ input rows. At each frequency $F$ acts on every row by the same known $z$, $z^\ell=1$. Predictor $P$ acts diagonally there by known $p_i$, with $p_i=z$ off a known frequency-dependent set $J$ of size at most $s\le W$. Compute $FX$ by $\ell+2$ or fewer calls to $P$, fixed row mixing and one table converting $2s$ rows to spectral coordinates, doing linear operations there and returning $2s$ rows. When $s=0$ just use $P$.

## Why it works

CHECKED. Let $H$ have Vandermonde columns of heights $s$ starting at degree zero. Transform $HPX,HX$. Subtract $z$ times the second from the first to recover $He$, $e_i=(p_i-z)\widehat X_i$. The top $|J|$ rows invert on $J$. Set
$$g(y)=y-\ell^{-1}y(y^\ell-1),\qquad g(y)-z=(y-z)^2D_z(y).$$
Value and first derivative at $z$ give the monic division even with zero divisors. Solve $(H^Ta)_J=(D_z(p_i)e_i)_{i\in J}$ by the transposed inverse. Return $a,za$, inverse transform and mix by $H^T$ to obtain $Z,FZ$. Output $g(P)X-PZ+FZ$. The residual is $(p_i-z)(D_z(p_i)e_i-\widehat Z_i)$, zero on either set for different reasons. Reuse $PX$ in the degree $\ell+1$ polynomial.

## Limits

The table needs the exact exceptions. No stability constant follows for a noisy transform or nearly commuting multipliers. The tape paper applies this to simultaneous sum and difference coordinates of disjoint swaps in odd characteristic. I did not verify the asymptotic machine schedules.

## Tried on

- Yang–Mills (2026-12-26) · ARGUED, failed directly. Nontrivial positive transfer eigenvalues below one cannot be roots of unity. A finite symmetry action could satisfy the hypothesis but repairing it gives no bound on propagation.
- Fourier circuit complexity (2026-12-26) · ARGUED, open for sharper overhead. Measure the largest exceptional column population, since an average sparsity bound alone is insufficient.
