---
name: Recovering diagonal blocks from punctured line sums
does: Bounds the sum of individual matrix ranks by the ranks of overlapping local sums.
use_when: A sparse incidence system must support both a global independence test and very low rank after local aggregation.
kind: bound
field: Finite geometry and geometric group theory
status: proved
checked: Codex checked the degree threshold, tensor identity, alteration exponents and shifted block factorization by hand.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/a-torsion-free-hyperbolic-group-that-is-not-residually-finite-September-23-2026/paper.pdf §2.2–2.3 and §2.5, punctured lines, triangle blocks and tensor certificate
found: 2026-12-28
---

## Statement

**PROVED.** Over a prime field $\mathbb F_q$, let affine lines $\ell_i\subset\mathbb F_q^h$ have distinct marks $a_i\in\ell_i\cap S^h$ for $S\subseteq\mathbb F_q$, with $2h(|S|-1)<q-1$. For matrices $Y_i$ of one size over the field, set $Z_z=\sum_{i:z\in\ell_i\setminus\{a_i\}}Y_i$. Then
\[
 \sum_i\operatorname{rank}Y_i\le\sum_z\operatorname{rank} Z_z .
\]
A point on other lines keeps **all** incidences except the puncture of its own line. More generally one only needs polynomials $f_i(a_j)=\delta_{ij}$ with every product $f_if_j$ of degree $<q-1$ along each line.

## Why it works

**CHECKED.** Use products of coordinate Lagrange polynomials on $S$. Put $H(z)=f(z)f(z)^t$ for the column of evaluations. Every entry sums to zero on a whole line by the power sums (including the constant since $q=0$ in the field). Puncturing leaves $-e_ie_i^t$. Hence
\[
 \sum_z H(z)\otimes Z_z=-\bigoplus_iY_i .
\]
Each weight costs at most one in rank. This uses cancellation before estimating norms or ranks.

**PROVED** design. For $h=20$, $|S|=\lfloor q/100\rfloor$, $c=100^{-20}$ and fixed integer $r$ with $cr\ge100$, take one independent uniform direction per mark in $S^{20}$. With $m=q^{20}$ and large enough $q$, one can keep $(c+o(1))m$ lines of incidence girth at least 14 and degree $\ge4r^2$ away from $o(m)$ points. Indeed mean degree is asymptotic to $cq$, variance at most the mean. The expected number of $2s$-cycles for $2\le s\le6$ is at most $q^{2s}$ by choosing the ordered points, then marks on the forced lines. Delete all labels of at most $q^{13}$ such cycles and flag their at most $6q^{14}$ points as well as initially low degrees.

At a regular point partition degree $d=r n_1+(r+1)n_2$, choosing $n_2\in[r,2r-1]$ congruent to $d$ modulo $r$, so $n_1\ge r$. Label each Cartesian block by $(j,k)$ modulo its two side lengths. If $Y_{jk}$ has $r$ by $r$ blocks of size $D$ with
\[
 (Y_{jk})_{uv}=A_{u,j+v} B_{v,k+u},
\]
its sum over $j,k$ factors through dimension $D$ by summing each factor independently. The shifts preserve the sums while making each opposite index recoverable locally. Thus cost is at most $2D$ per regular point, $rD$ elsewhere.

## Limits

At degree $q-1$ the power sum need not vanish. Real positive weights have no analogous cancellation for constants. The incidence design uses asymptotically large primes after fixing $r$. I did not calculate a minimal field size.

## Tried on

- **ARGUED · Yang–Mills (2026-12-28), failed directly.** Replacing a doubled box by sums over seam labels would require small rank of those sums and a real trace estimate. Already a constant real input fails the line cancellation. Exact finite-field rank has no control on the spectrum of a positive real kernel.
- **PROVED · Separating words by finite quotients (2026-12-28), worked in §2.** Combine with the [rectangle bound](rectangle-rank.md). The exceptional points must still contribute to the tensor identity.
