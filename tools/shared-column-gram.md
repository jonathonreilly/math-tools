---
name: Shared-column Gram forms for mixed character moments
does: Make three-factor invariant moments into positive Gram constraints using a single shared random column.
use_when: The factors transform by phases and a one-matrix relaxation loses joint information.
kind: computation-to-proof
field: Harmonic analysis and quantum information
status: proved
checked: CHECKED by Codex by conditioning and counting the equal and unequal label pairs, plus an exact substitution argument.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Exact-Fourier-certificates-for-complex-Hadamard-matrices-of-order-six-September-24-2026/Exact-Fourier-certificates-for-complex-Hadamard-matrices-of-order-six-September-24-2026.pdf — §5, Gram entries and mixed certificate, §6, substitutions (https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Exact-Fourier-certificates-for-complex-Hadamard-matrices-of-order-six-September-24-2026/build/sections/04-mixed.tex#L13-L99)
found: 2026-12-26
---

## Statement

PROVED for six transition matrices. CHECKED general form. Let $H_0,\ldots,H_m$ be random $d\times d$ unit-modulus matrices with labels $1,\ldots,m$ exchangeable jointly with $H_0$, $m\ge2$. For balanced integer $a$ (sum zero) let $g_s(a)$ be the mean of $z^a=\prod_i z_i^{a_i}$ over columns of $H_s$. Draw **one** uniform column $z$ of $H_0$ conditionally on the matrices. Set
$$
 F_0(a)=g_0(a)z^{-a},\qquad F_1(a)=m^{-1}\sum_{j=1}^m g_j(a)z^{-a}.
$$
For every finite charge list the real Gram matrix $G_{sa,tv}=\Re\mathbb E F_s(a)\overline{F_t(v)}$ is PSD. Put $M_{ij}=\Re\mathbb E[g_i(a)g_j(-v)g_0(v-a)]$ at each pair. Then $G_{sa,tv}=M_{st}$ except for $s=t=1$, where it is $M_{11}/m+(1-1/m)M_{12}$.

## Why it works

Conditioning on the column produces $g_0(v-a)$ and balances total charge. In the double average $m$ ordered pairs are equal and $m(m-1)$ distinct. Independent columns would replace the third factor by two separate averages. Real linear combinations preserve Gram positivity.

For a proposed certificate, keep the constant one as a coordinate. Select integer moment relations $Wx=0$ and a square full row size minor on columns $J$ nonsingular modulo one prime. For the complementary indices $F$, check rational substitutions $P_{*,J}=0$, $P_{F,F}=I$, $WP=0$ exactly. CHECKED $x-Px$ is then supported on $J$ and killed by $W$, hence zero even for real $x$. If a nonnegative combination of PSD tests reduces to $c+\sum b_j x_j$ in original moments of modulus at most one, $c+\sum |b_j|<0$ excludes feasibility.

## Limits

The unit bound must hold for retained coordinates, not arbitrary changes of basis. For $m=5$ weights are $1/5,4/5$. The paper reports six positive forms and a negative residual after using additional full-family identities. I did not rederive the full rational tables. A complete-family contradiction alone does not exclude four bases.

## Tried on

- Yang–Mills (2026-12-26). CHECKED in the [heat-score calculation](heat-score-purity.md) two common observations produce the conditional variance of one score. Resampling them separately removes the Gram square. ARGUED test the ordered derivatives of that score first on two adjacent plaquettes and require a bound summable over the boundary. Open.
- Mutually unbiased bases in dimension ten (2026-12-26). ARGUED try mixed forms after testing which character vanishings truly hold for that dimension. The six-dimensional coefficients have no automatic extension.
