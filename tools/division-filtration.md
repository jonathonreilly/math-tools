---
name: Betti comparison in a commuting division-algebra basis
does: Transfers a homogeneous ideal to one monomial ideal preserving its Hilbert function and increasing all graded Betti numbers.
use_when: A useful change of variables exists only after adjoining noncommutative coefficients.
kind: algebraic
field: Commutative algebra
status: proved
checked: Codex · Checked preservation of minimality, the coefficient dichotomy and the Koszul shifts. No audit of the existence construction.
source: https://hexagonmath.org/2612.07756v1 §12 Lemma 12.2 and Proposition 12.3, pp. 94–96
found: 2026-12-26
---

## Statement

**PROVED.** Let $\Delta$ be a finite-dimensional central division algebra over $F$, $S=F[x_1,\ldots,x_e]$, $V=\Delta\otimes_F S$. Suppose $t_i\in V_1$ commute pairwise and the $t^\alpha$ are a graded left $\Delta$-basis. Order equal-degree exponent vectors totally, compatibly with addition. For a homogeneous ideal $J\subset S$ form $I\subset P=F[y_1,\ldots,y_e]$ using the least exponent of every nonzero homogeneous member of $VJ$ in this basis. Then
\[
 H_{S/J}=H_{P/I},\qquad
 \dim_F\operatorname{Tor}^S_a(S/J,F)_b\le\dim_F\operatorname{Tor}^P_a(P/I,F)_b
\]
simultaneously for all $a,b$.

## Why it works

**CHECKED.** Right multiplication by $t_i$ makes $V$ free of rank $\dim_F\Delta$ over $P$ with basis in degree zero, and commutes with the central $S$-action. Tensor a minimal $S$-resolution with $V$. Positive-degree entries remain positive-degree matrices over $P$, hence the resolution stays minimal with all ranks multiplied by that factor. In the decreasing exponent filtration of $Q=V/VJ$, a coefficient subspace of $VJ$ is a left ideal of $\Delta$, hence zero or everything. Right shifts preserve least exponents. Thus $\operatorname{gr}Q=\Delta\otimes_F P/I$ as modules. Filter the degree-$b$ Koszul complex by exponent plus the indicator vector of the wedge indices. The differential respects this filtration and the graded complex computes the monomial side. Homology dimension cannot increase when passing from the graded complex back to the filtered one. Divide by $\dim_F\Delta$.

## Limits

A matrix algebra may have proper nonzero left ideals. The source first forces division by divisibility for **all** finite modules (§10). With least reversed lexicographic tuples, triangular relations with other terms divisible by later $t_j$ put pure powers into $I$. Constructing the basis and the relations is a separate major input.

## Tried on

- Yang–Mills (2026-12-26) — **ARGUED, no direct use.** The algebra filtration contains no transfer weights or control of representation multiplicity.
- Lex-plus-powers bounds in small characteristic — **ARGUED, open as a route.** The transfer has no characteristic constraint. Test whether the triangular construction loses its basis or pure powers when the characteristic divides a degree.
