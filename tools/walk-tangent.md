---
name: Eliminating a boundary residue by a Laurent derivation
does: Prove a fixed coefficient identity at every walk length after reflected endpoint sums telescope.
use_when: Several Weyl-orbit sums cancel except for a short signed list of coefficients.
kind: counting
field: Enumerative combinatorics
status: proved
checked: CHECKED by Codex (extracting the general determinant coefficient and reducing the indicated six terms).
source: https://hexagonmath.org/2612.07486v1 §§2–4, reflection, endpoint sums and the final derivation
found: 2026-12-27
---

## Statement

PROVED in the displayed walk case. CHECKED general form. For a bivariate Laurent polynomial $S=\sum_{a,b}s_{ab}x^ay^b$ over a characteristic-zero field and $c_n(i,j)=[x^iy^j]S^n$, all integers $i,j$ and $n\ge0$ satisfy
$$\sum_{a,b}(bi-aj)s_{ab}\,c_n(i-a,j-b)=0.$$
Consequently every fixed linear combination of such stencils and coefficient symmetries vanishes for all lengths. For $S=2+x+y+x^{-1}+y^{-1}+x/y+y/x$, $(i,j)=(2,1)$ gives, writing $c=c_n$,
$$2c(2,0)+3c(3,0)-c(1,1)-3c(2,1)+c(3,1)-2c(2,2)=0.$$

## Why it works

With $\theta_x=x\partial_x$ and similarly for $y$, the derivation $(\theta_y S)\theta_x-(\theta_x S)\theta_y$ kills $S$ and every power. CHECKED. A shift contributes $b(i-a)-a(j-b)=bi-aj$. At the stated site, exchange of coordinates identifies $c(1,2)=c(2,1)$.

PROVED application. Pair steps $(e,0),(0,-f),(e,-f)$ with $e,f$ positive coordinate units. Reflection in the shifted octant walls yields a twelve-term image sum. On $x=y$, antisymmetry pairs a forbidden two-step overshoot with a forbidden stationary pair. Summation along $x=y,y+1$ leaves exactly the displayed difference from quadrant excursions. Thus octant endpoints on those two lines have the same total count as quadrant returns, from the origin in $2n$ steps.

## Limits

The symbol must encode the unrestricted recurrence. Intermediate points require their own boundary check. The calculation gives equality of counts, leaving the direct bijection open. I did not replay the source Lean.

## Tried on

- Yang–Mills (2026-12-27). ARGUED, no direct use. A character expansion would first need a common scalar Laurent symbol for both endpoint sums. Noncommuting recouplings obstruct that reduction.
