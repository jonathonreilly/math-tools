---
name: Simultaneous descent of projective binary intertwiners
does: Remove independent arrow scalars over an extension and obtain an exact common isomorphism over the binary field.
use_when: Comparisons on repeated endpoints must agree even around cycles, but maps are defined only up to units.
kind: algebraic
field: Floer homology
status: proved
checked: Codex multiplied the three intertwining equations and checked finite-extension descent.
source: Hexagon 2612.05904v2 [§2.3, Lemma 2.2 and Proposition 2.3](https://hexagonmath.org/pdf/2612.05904v2#page=8)
found: 2026-12-22
---

## Statement

PROVED. Let $D,E$ assign finite-dimensional $\mathbb F_2$ spaces to vertices of a finite directed graph and linear maps to arrows. Suppose over some common extension field there are vertex isomorphisms $P_x$ and nonzero scalars $c_e$ such that $P_yD_e=c_e E_eP_x$ for every $e:x\to y$. Then there exist vertex isomorphisms over $\mathbb F_2$ satisfying these equations with every $c_e=1$. Loops and parallel arrows are allowed.

## Why it works

CHECKED. Square each entry, writing $P^{[2]}$. Binary arrow matrices stay fixed. In $Q_x=P_x(P_x^{[2]})^{-1}P_x$ the factors for an arrow multiply to $c_e c_e^{-2}c_e=1$. The exact equations are linear over the ground field. In coordinates on their solution space the product of determinants is a nonzero polynomial by this witness. It is nonzero somewhere over the infinite algebraic closure, hence over a finite extension of degree $n$. Restrict scalars to get $D^{\oplus n}\cong E^{\oplus n}$. CITED Krull–Schmidt for finite-length modules over the image of the path algebra cancels $n$ by comparing multiplicities.

## Limits

A nonzero polynomial need not be nonzero at a binary point. The cancellation argument is essential. For $\mathbb F_q$, $q>2$, one-dimensional loops with different nonzero eigenvalues are projectively equivalent but genuinely different. For an infinite diagram with fixed finite vertex spaces require simultaneous solvability on every finite subdiagram, then use compactness of the product of finite choices. I did not check the paper's analytic gluing results.

## Tried on

- **Yang–Mills (2026-12-22)** ARGUED, no use for complex transfer operators. Two one-dimensional representations of the same loop acting respectively by 1 and 2 already defeat the analogous scalar removal over $\mathbb C$.
