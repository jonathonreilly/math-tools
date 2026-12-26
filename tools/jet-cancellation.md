---
name: Lifting a jet relation to raise a filtration
does: Replace cancellation in the lowest row degree by a strictly higher power of an area series.
use_when: A determinant becomes zero after passing to leading terms and the relations among jets may have extra components.
kind: algebraic
field: Invariant theory
status: proved
checked: CHECKED the kernel argument on all jet orders and the degree-raising substitution by hand. The later fusion-product presentation is cited, not checked.
source: https://arxiv.org/pdf/2612.39983 §3, Lemma 3.1, pp. 4–5
found: 2026-12-26
---

## Statement

PROVED. Let two columns $(x_i,y_i)$, $i=1,2$, have independent formal series entries over $\mathbb C$. Use polynomial functions in finitely many coefficients. Put $D=x_1y_2-x_2y_1$, $g_{ij}=x_ix_j+y_iy_j$. Grade by the number of $y$ coefficients. If an $SO_2(\mathbb C[[t]])$-invariant homogeneous of degree $2b+2c$ ($b,c$ nonnegative integers) vanishes in all row degrees below $b$, its row-degree-$b$ part is spanned by products of $b$ coefficients of $D$ and $c$ coefficients of the series $x_ix_j$. Each factor has its own index.

## Why it works

PROVED. Polarize and split the torus weights into positive and negative slots. Constant weights balance. Higher currents identify power sums of the two lists of mode variables. Equating monic root polynomials gives a free splitting algebra by successive monic divisions. Distinct generic roots detect it by permutations, hence specialization back by freeness and dualization give products of pairings, i.e. coefficients of $g$ and $D$.

CHECKED. Modulo $t^{N+1}$, the kernel on four formal series $(A,B,C,H)$ sent to $(x_1^2,x_1x_2,x_2^2,D)$ consists exactly of coefficients of $AC-B^2$. For the triple the nonzero constant locus is covered by the intersecting smooth charts $A_0\ne0$ and $C_0\ne0$ of dimension $2(N+1)$. The zero constant locus has dimensions 0 and 3 for $N=0,1$, then $2(N-1)+3$ by removing one $t$ from each series. Thus no component is hidden there by the height bound. Expected codimension gives a complete intersection without embedded primes, generically reduced, hence integral. On the first chart take a square root of $A$, solve for $x_2$ and realize arbitrary $H$ with $y_1=0,y_2=H/x_1$.

Now take terms with the fewest area factors $j<b$. Their leading specialization vanishes, so rewrite using that kernel with multipliers homogeneous of $H$-degree $j$. On restoring $g$, the determinant is $D^2$. This raises $j$ by two. Repeat, then take degree $b$.

## Limits

The jet ideal, not just its radical, is essential. A different determinantal variety can have extra jet components. The series identity is coefficientwise convolution, not an identity on matching single modes.

## Tried on

- Yang–Mills (2026-12-26). ARGUED, open for algebraic simplification only. A commuting background kills cross products of adjoint SU(2) variables. Check the corresponding three-component jet ideal before trying to raise the order of a remainder. The planar kernel does not cover it, and no spectral estimate follows.
