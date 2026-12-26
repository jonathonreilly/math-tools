---
name: Full positive and negative parts in a maximal tensor power
does: Convert absence of characters into two orthogonal elements each generating the whole ideal in a finite tensor power.
use_when: Every representation sees some noncommutativity but the witnessing coordinates depend on the representation.
kind: algebraic
field: Operator algebras
status: proved
checked: CHECKED by Codex via commutator width, the product norm in commuting factors and telescoping compression errors.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Nuclear-dimension-and-Jiang-Su-stability-without-elementary-subquotients-September-23-2026/paper.pdf — §§7–8, tensor theorem (https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Nuclear-dimension-and-Jiang-Su-stability-without-elementary-subquotients-September-23-2026/build/sections/08_tensor.tex#L11-L111)
found: 2026-12-26
---

## Statement

PROVED. For a nonzero unital complex $C^*$-algebra $D$ without a character (a unital $*$-homomorphism into $\mathbb C$), there are $n\ge1$ and $H=H^*$ in $D^{\otimes_{\max} n}$ with $H_+$ and $H_-$ both full. Each generates the whole closed two-sided ideal, and $H_+H_-=0$. A character obstructs this for every $n$ by tensoring it with itself.

## Why it works

The commutator ideal is full since a nonzero abelian unital quotient has a character. Find selfadjoint contractions $s_i,t_i$ and coefficients $v_i,w_i$, $1\le i\le m$, with $\|1-\sum v_i[s_i,t_i]w_i\|<1/2$. Put $M=\sum\|v_i\|\|w_i\|$. In every nonzero unital representation one commutator has norm $>1/(2M)$. Subtracting the spectral midpoint from its first entry bounds this norm by that entry's spectral diameter. Pure states in the image attaining the two endpoints give expectation vectors on $(1,s_1,\ldots,s_m)$ separated in one coordinate. The first coordinate one rules out proportionality of either sign. Compactness after normalization gives one angle bound for every image.

Use [uniform tensor signs](uniform-tensor-signs.md) with these coordinates and substitute $s_0=1,s_1,\ldots,s_m$ in each slot of $G$ to make $H$. In an irreducible representation of the tensor product the slot von Neumann algebras are commuting factors, since each center commutes with the entire representation. For either chosen sign, excise the chosen pure states in the respective images by norm-one positive contractions $e_j$ with
$\|e_j s_i e_j-\rho_j(s_i)e_j^2\|<\epsilon$ in that slot. The excision proof uses CITED Kadison transitivity.

CHECKED the product $e=\prod e_j$ has norm one. Nonzero high spectral projections have nonzero product by induction, since restricting a factor to the nonzero range of the other projections has zero kernel by normality and factoriality. Thus $eH e$ in the representation is within $n\epsilon\sum_\alpha |G_\alpha|$ of $p e^2$ where $p$ is the scalar evaluation on the unnormalized vectors. Their norms are at least one. Taking this error below $1/2$ detects both signs in every irreducible representation, so neither part lies in a proper ideal.

## Limits

The result gives no trace mass, common lower spectral density or bound on the required tensor order suitable for a scaling limit. I did not check the subsequent central sequence absorption argument.

## Tried on

- Yang–Mills (2026-12-26). CHECKED on the bounded product $\prod_{d\ge2} M_d$ of nonsinglet SU(2) blocks. Already the rank $\lfloor d/2\rfloor$ projections and their complements are full, since at most three copies of either dominate the identity blockwise using norm-one partial isometries. Including the singlet gives a character. U(1) has only one-dimensional blocks. ARGUED the test detects a real distinction but says nothing about the weight left after deleting the singlet. Failed as a pressure bound.
