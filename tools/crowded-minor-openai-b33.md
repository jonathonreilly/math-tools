---
name: A common Taylor chart obstruction for a nonzero minor
does: Turn crowding of selected jet rows into a global determinant contradiction despite different local frames.
use_when: Many rows come from a single chart at a positive fraction of embeddings.
kind: rigidity
field: Arithmetic geometry
status: proved
checked: Codex checked both determinant estimates including row factors and different frame changes.
source: "[Product formula for the interpolation determinant](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/The-Mumford-Tate-conjecture-for-abelian-varieties-December-11-2026/build/main.tex#L1161-L1241)"
found: 2026-12-26
---

## Statement

PROVED, finite form. Let $A$ be nonsingular of size $n$ over a number field with product formula weights $d_v$ and usual absolute values. At selected archimedean places take $m_v$ marked rows simultaneously of form $BC+E$ with $C$ having $r_v\le m_v$ rows. Bound the Euclidean norms of row $i$ of $BC$ by $b_{iv}>0$, its error by $b_{iv}\epsilon_v$, $0<\epsilon_v\le1$, and each unmarked row by $b_{iv}$. At other places use determinant upper bounds $D_v$, one almost everywhere. Then
$$1\le\prod_{v\ {\rm selected}}\left(2^{m_v}\epsilon_v^{m_v-r_v}\prod_i b_{iv}\right)^{d_v}\prod_{\rm other}D_v^{d_v}.$$
For a whole matrix of operator norm $\le B$ approximable within operator error $\epsilon$ by rank $\le r$, one can instead use $B^r\epsilon^{n-r}$ at that place.

## Why it works

CHECKED. Expand the marked rows multilinearly. More than $r_v$ unperturbed marked rows force dependence. Apply Hadamard to the remaining terms and multiply over places. For the operator version use the singular values beyond $r$. In $N$ variables a **single** truncation to degrees below $P$ costs $\binom{N+P-1}N$ rows of coefficients. Take those as $C$. For each separate center compose its chart with these monomials, multiply by its own change of frame and take the requested derivatives to build $B$. No common derivative coordinates are needed. The paper chooses $P$ so the rank is at most half the local conditions.

## Limits

An approximating chart per row loses the common rank bound. Bounds for frame changes and a globally nonzero determinant remain essential. I did not check the Hecke orbit or interpolation estimates producing those inputs.

## Tried on

- Yang–Mills (2026-12-26) · ARGUED, failed directly. A nonsingular real diagonal with entries $\exp(-D^3)$ has negligible determinant. No matching product formula for Wilson kernels is supplied.
- Mumford–Tate type normalizer problems (2026-12-26) · CITED use. Compare total frame height to the saved error exponents across embeddings.
