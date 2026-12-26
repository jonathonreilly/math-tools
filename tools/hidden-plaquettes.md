---
name: Invisible interactions on unions of lines
does: Constructs a binary Gibbs field indistinguishable from fair coins on any prescribed number of lines.
use_when: Testing many straight sections may still miss high-order local dependence.
kind: counterexample
field: Statistical mechanics
status: proved
checked: Codex — checked extremal monomials, consistent square laws and the entropy count
source: https://hexagonmath.org/2612.08313v1 §3, Theorem 3 and the interaction moments
found: 2026-12-26
---

## Statement

PROVED. Fix integers \(L,B\ge1\), inverse temperature \(\beta>0\), zero field on \(\mathbb Z^2\). In binary Laurent polynomials put
\[
 d_0=(0,1),\quad d_j=(1,j)\ (1\le j\le L),\qquad P=\prod_{j=0}^L(1+z^{d_j}).
\]
Let \(\chi_Q\) multiply the spins at the support of \(Q\). Charge \(B\) at every translate with \(\chi_{z^xP}=-1\). The unique Gibbs law clusters exponentially and has
\[
 E\chi_Q=0\ (P\nmid Q),\qquad E\chi_{Pf}=\tanh(\beta B/2)^{|\operatorname{supp} f|}.
\]
On any union of \(L\) affine lines it is independent fair signs, while its entropy per site is the binary entropy of \((1+e^{\beta B})^{-1}\).

## Why it works

CHECKED. In a square multiply the fair law by \(1+\tanh(\beta B/2)\chi_{z^xP}\) for each internal translate. Expansion gives at most one contributing subset since Laurent polynomials form a domain. Coordinate extremes add under products, so if \(Pf\) fits, all the translates used fit. These laws are consistent. The internal plaquette bits are independent with uniform conditional fibres. Only boundary-order dimension is lost, giving the entropy density.

The Newton polygon of a nonzero multiple has at least \(2(L+1)\) exposed vertices. In directions between the segment normals the extreme term is a product of extreme terms, with the chosen endpoints changing around the circle. Each line contains at most two vertices. Thus every nonempty parity on the observed lines vanishes in expectation.

## Limits

PROVED. Uniqueness uses additional boundary flips, first along lines and then to erase internal plaquettes. I checked the parity mechanism, without a full boundary proof replay. The interaction order grows with \(L\). The statement does not compare pressures.

## Tried on

- Yang–Mills (2026-12-26) — ARGUED. A warning against inferring a full trace from sparse loop tests. This example changes the interaction. It does not refute a claim using the actual Wilson weight. Test whether the proposed observables generate every necessary product before transferring.
