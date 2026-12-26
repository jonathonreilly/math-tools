---
name: Graded density by shifting the derivation
does: Recover the whole submodule lattice after forgetting a grading derivation from a single finite full weight space.
use_when: The ungraded commutant might contain shifts and ordinary scalar density no longer applies.
kind: algebraic
field: Representation theory
status: proved
checked: Reader checked the homogeneous decomposition, simultaneous interpolation and graph argument
source: https://arxiv.org/pdf/2612.40827 §2.1 Theorem 2.1, pp. 3–4
found: 2026-12-26
---

## Statement

PROVED for twisted loop algebras. CHECKED the following version by the same argument. Let $\mathfrak l$ be a complex $\mathbb Z$-graded Lie algebra and $[D,x]=j x$ on degree $j$. Let $V$ be nonzero simple for $\mathfrak l\rtimes\mathbb CD$, with diagonalizable $D$ and a nonzero finite simultaneous eigenspace of $D$ and some commuting degree-zero elements. Put $R=\mathrm{End}_{\mathfrak l} V$.

Either $R=\mathbb C$ and restriction is simple, or $R=\mathbb C[P,P^{-1}]$ for an invertible homogeneous map of least positive degree. In both cases $V$ is free over $R$ and for any $R$-module $X$ all $\mathfrak l$-submodules of $V\otimes_R X$ are uniquely $V\otimes_R Y$ for $Y\le X$. This tensor functor is exact and fully faithful. Taking $X=R$ classifies submodules by ideals.

## Why it works

CHECKED. Any homogeneous nonzero vector generates under $U(\mathfrak l)$ alone because its cyclic subspace is $D$-stable. Thus a commuting map has finitely many homogeneous parts, determined on that vector. Each nonzero part is invertible by graded simplicity. A degree-zero map acts as a scalar by subtracting an eigenvalue on the small space. Nonzero degrees therefore form, together with zero, a subgroup of $\mathbb Z$, with a one-dimensional space per supported degree. Pick a basis in a fundamental strip of degrees, or in all degrees in the scalar case.

For distinct basis vectors shift $D$ separately on their copies so the tuple has one eigenvalue. Its cyclic submodule is now graded. If proper, semisimplicity of this finite sum of simples gives a nonzero map to one summand killing the tuple, an impossible $R$-linear relation. Thus one can isolate and replace any basis entry in a tensor. This recovers $Y$, and applying the result to graphs recovers maps.

## Limits

Diagonalizable means an algebraic direct sum. Completion may allow infinite shift series. The proof needs neither a uniform multiplicity bound nor one-dimensional weight spaces. I did not audit the later affine classification.

## Tried on

- Yang–Mills (2026-12-26), ARGUED. No direct use. An infinite-volume transfer spectrum need not be discretely graded or algebraically simple.
