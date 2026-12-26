---
name: Axial gauge walk test for a slow mode
does: Bounds a reversible link diffusion gap above by averaging a square along the common strong direction.
use_when: Two large plaquette couplings share a direction and the transverse coupling vanishes.
kind: counterexample
field: Lattice gauge theory and Markov processes
status: proved
checked: Codex checked the gauge reduction, four-walk covariance and energy normalization by hand. No proof replay.
source: https://doi.org/10.5281/zenodo.25644014 §8.2 Lemma 8.2 and Proposition 8.3(a), coefficient in (4)
found: 2026-12-26
---

## Statement

**PROVED.** On $\prod_{i=1}^3\{0,\ldots,L_i\}$ with free boundary and $L_i\ge1$, take independent Haar SU(2) links tilted by $\exp(\sum_p2b_p\operatorname{Tr}U_p)$ with $b_{13}=0$, $b_{12},b_{23}>0$. Write $L=L_2$, $c(b)=I_2(4b)/I_1(4b)$ with modified Bessel functions, $\kappa=c(b_{12})c(b_{23})$. For the form $\frac12\sum_e E|\nabla_e f|^2$ in the metric with $i\sigma_j/2$ orthonormal, even the gauge-invariant gap is at most
$$
 \frac{3}{2(L+1)}\kappa^{-2L}.
$$
It is at most $4.1/(L+1)$ if both nonzero couplings are at least $L$.

## Why it works

**CHECKED.** Axial gauge in direction 2 leaves independent walks on transverse links, each starting Haar and with mean increment $c(b)I$. The ordinary trace of one translated 13-plaquette has covariance $\kappa^{2|j-k|}$. Its average over levels has energy $3/[2(L+1)]$ because the link supports are disjoint. Use the largest distance for the first bound. For the second use Jensen at mean distance $L(L+2)/(3(L+1))$ and the cited $c(b)\ge e^{-1/(2b)}$.

## Limits

**CHECKED.** The product walks require the vanishing transverse term and free axial direction. A periodic line has residual holonomy. The stochastic generator is different from physical translation.

## Tried on

- Yang–Mills mass gap (2026-12-26). **ARGUED · failed for unrestricted stacks.** This defeats a size-independent Poincaré estimate extended from disjoint to overlapping strong orientations. Check whether actual transverse interactions still permit the trace covariance lower bound before using the obstruction.
