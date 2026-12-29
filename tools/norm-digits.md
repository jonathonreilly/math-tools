---
name: Isolating a field norm in a determinant digit
does: Turns distinct extension-field labels into a lower bound on every integral determinant lift while preserving independent digit choices.
use_when: A scalar obstruction must survive lifting and repeated labels must still leave randomness.
kind: construction
field: Discrete geometry
status: proved
checked: Codex · Checked matching, signed carry bounds and the conditional four-entry tail by hand.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/A-power-improvement-in-the-Heilbronn-triangle-lower-bound-September-25-2026/main.pdf §§3–4, determinant obstruction and conditional digit estimate
found: 2026-12-27
---

## Statement

PROVED · Take an odd prime $r$, $d=41$, $M=\binom{4d-1}d$, $T=\binom M3$, $k=T^2+1$, $L=r^{10}$, and a prime $100k^2L^3<B\le200k^2L^3$. Put $h=B^k$. One can prescribe the residues mod $r$ of all $3k$ base-$B$ digits of a column as functions of a label in $\mathbb F_{r^d}$ so that the following hold.

* Independently fill each digit uniformly from $1,\ldots,L$ in its residue class. For three distinct labels, every integral lift of the resulting matrix $C$ mod $h$, even after a common left action by $\mathrm{SL}_3(\mathbb Z/h)$, has $|\det|>\lfloor B^{k-1}/2\rfloor$.
* For **any** fixed labels, including coincidences, if $b$ is the largest $j\le k$ for which every two-row, two-column minor vanishes mod $B^j$, then $\Pr(b\ge j)\le(r/L)^{4j}$ for $1\le j\le k$. Thus $\mathbb E B^b\le(1-B(r/L)^4)^{-1}$ when the denominator is positive.

## Why it works

Use basis coordinates $X$ of $(1,\xi,\xi^2)$ over the prime field. Multiply the symbolic three-column determinant by its other coefficientwise Frobenius conjugates. This norm is alternating (odd $d$), with degree $d$ in each group. In its monomial expansion repeated indices vanish. Group the six permutations of each ordered-increasing triple of monomials into a determinant, absorbing its coefficient in the first row. This gives $T$ determinants, including zeros. For summand $a=0,\ldots,T-1$, prescribe its three row functions at digit positions $a,Ta,T^2-(T+1)a$ respectively, zero residues elsewhere.

CHECKED · An exponent sum $T^2$ forces $a+Ta'=(T+1)a''$, hence all indices agree by remainder and quotient. The coefficient there reduces to the norm of a nonzero Vandermonde. Each signed coefficient is at most $6k^2L^3$ in absolute value. Truncation through $k-1$ has size below $0.06h$, while the lower terms cost less than $0.06B^{k-1}$. Thus no wrap or cancellation can undo the obstruction. For the tail, expose the first row and column. Their corner is a unit. Each of the four remaining entries must hit a prescribed value mod $B^j$, costing $j$ independent digits each. Sum the tails with increments $B^j-B^{j-1}$.

## Limits

The degree cost is enormous. Reusing digits at equal labels breaks the conditional estimate. A collision probability alone is insufficient for alteration. In §6 the orbit loss cancels against two powers of the row lattice index except for $B^b$. The singular-lift count in §7 requires the auxiliary modulus. See [orbit density](orbit-divisor.md).

ARGUED · [A shorter version](../work/separated-digits.md) uses degree five, $13\cdot6^4$ determinants, and a progression-free set of positions. A free low block of width $w$ controls all conditional moments needed here because $4w>k$, while its mixed terms are smaller than the protected coefficient. The linked note includes a hand derivation, its dependence on §§2 and 4–7 and an exact small-field check.

## Tried on

- Yang–Mills (2026-12-27) — ARGUED, no direct use. Haar integration supplies neither digital separation nor a positive determinant threshold on a full-measure set.
- Higher-dimensional Heilbronn simplex bounds — ARGUED, open as a route. Test the analogue of the residual divisor moment after the higher-rank orbit count before increasing the norm degree.
