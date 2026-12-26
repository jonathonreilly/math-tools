---
name: Isolating one shuffle by interpolation and translation
does: Extracts a product in a block ideal without inverting cross differences.
use_when: A shuffle identity holds integrally but localization would lose the parameter power being measured.
kind: algebraic
field: Cohomological Hall algebras
status: proved
checked: Codex checked the off-assignment zeros and leading coefficient extraction
source: https://hexagonmath.org/2612.08095v1 §4, block separation lemma, especially the second assertion
found: 2026-12-26
---

## Statement

**PROVED** in the paper's shuffle algebra. **CHECKED** usable polynomial version. Over a commutative $\mathbb Q$-algebra $A$, split distinct formal variables by colour and by ordered block $X^j$. Let $R$ be the ring of polynomials symmetric within each colour of each block. Let $N$ be an ideal stable under $X^j\mapsto X^j+jz$ (image in $N[z]$). Let $f_j$ be symmetric in each colour and invariant under common translation of its block. Sum over ordered assignments $U$ of the variables to blocks preserving colour counts, once each. Write $D(U)$ for the product of $y-x$ over same-colour pairs in earlier and later blocks. Let $P(U)$ be a product of $y-x+w$ across distinct blocks, $w\in A$, with a fixed pattern symmetric within block colours. If $a\in A$ and for all colour-symmetric polynomial decorations $h_j$ over $A$,
$$aD(X)\sum_U\frac{P(U)}{D(U)}\prod_j f_j(U^j)h_j(U^j)\in N,$$
then $a\prod_j f_j(X^j)\in N$.

## Why it works

**CHECKED.** Extend decorations by $R$-linearity, keeping output variables as coefficients. For every input variable multiply by its differences with all same-colour output roots outside its intended block. Every wrong assignment now vanishes. On the sole survivor $D(X)$ cancels. Translate block $j$ by $jz$. Every extra factor has leading coefficient a nonzero integer, while the desired product is unchanged. Extract the coefficient at the number of extra factors and divide by the resulting unit.

## Limits

**ARGUED.** In finite characteristic block speeds may collide. Invariance of the desired product and coefficientwise stability of the ideal are essential. The paper uses vertex-word expansion for the hypothesis and a CITED block translation idea. I did not audit the geometric shuffle comparison or exact-power theorem.

## Tried on

- **Yang–Mills (2026-12-26), no direct use seen.** A blockwise shift generally changes the Wilson weight. Check invariance of a single cross-boundary plaquette before treating a translation as free.
