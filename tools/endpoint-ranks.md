---
name: Koszul ranks from two boundary slices
does: Compare every Betti number by retaining only two face modules after a regular hyperplane reduction.
use_when: Middle slices carry socle modules and the boundary comparisons run in opposite directions.
kind: comparison
field: Commutative algebra
status: proved
checked: Codex · Checked the shift at the top and monotonicity for both submodules and quotients.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/The-Artinian-Lex-Plus-Powers-Betti-Theorem-September-23-2026/paper.pdf §7, with §6 for lex compression
found: 2026-12-27
---

## Statement

PROVED · Let $R=k[x_1,\ldots,x_m]$, $A=R[z]$ standard graded. For a monomial ideal $H\subset A$ with $z^a\in H$, $a\ge2$, write $H_s=\{u\in R:uz^s\in H\}$. Assume $R_+H_s\subset H_{s-1}$ for $1\le s<a$. For any finite graded $R$-module $U$, put
$$
D_{p,j}(U)=\binom mp\dim_k U_{j-p}-\beta^R_{p,j}(U).
$$
For all $p\ge0,j\in\mathbb Z$, with out-of-range binomials zero,
$$
\beta^A_{p,j}(H)=\binom mp(\dim_k H_{j-p}^{\rm tot}-\dim_k H_{j-p-1}^{\rm tot})
-D_{p,j}(H_0)-D_{p,j-a}(R/H_{a-1}).
$$
Here the superscript denotes ordinary graded pieces of the whole ideal. Thus for two such ideals of equal Hilbert function, shrinking the bottom module by inclusion and the top quotient by surjection weakly increases every Betti number. CHECKED · This identity uses no field restriction, though the paper works over $\mathbb C$.

## Why it works

$z$ is regular on $H$, so reducing its minimal resolution modulo $z$ computes the same Betti numbers over $R$. The coefficient decomposition of $H/zH$ is $H_0$, the shifted quotients $(H_s/H_{s-1})(-s)$ for $0<s<a$, and $(R/H_{a-1})(-a)$. The adjacent Koszul ranks sum to $D$. Each rank can only decrease for submodules or quotients. All middle ranks vanish, though their Tor groups can be large. The Hilbert function of $H/zH$ is the first difference in the formula.

CHECKED · For $H=(z^a)$, the top quotient is $R$ at shift $a$, giving exactly one generator at $a$. An $a-1$ shift would already fail. In the source, stability in an exponent box forces the middle annihilations. Apply induction separately to the two faces and then the opposite inclusions supplied by lex compression.

## Limits

Reducing $A/H$ instead can introduce extra Tor since $z$ is nilpotent there. For proper ideals pass to quotient Betti numbers by shifting homological degree up one and inserting the degree-zero generator. Without annihilation, dropping middle ranks gives just an upper bound.

## Tried on

- Lex-plus-powers (2026-12-27) — PROVED in §7 for stable ideals with nondecreasing prescribed degrees. ARGUED, the face induction also works with unsorted capacities once stability is assumed, since §6 allows those capacities.
- Yang–Mills (2026-12-27) — ARGUED, no use seen. There is no analogous annihilation of all intermediate transfer states. Even small nonzero weights accumulate with their multiplicities.
