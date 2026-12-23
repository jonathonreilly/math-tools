---
name: Large product atom from balanced information sets
does: Force a heavy single configuration from the mass of a structured set under a product law.
use_when: Small coordinate sets determine the configuration and can be chosen with equal inclusion frequencies.
kind: rigidity
field: Coding theory and harmonic analysis
status: proved
checked: Codex rederived the extension to weighted determining sets and checked sharpness on uniform linear codes.
source: https://github.com/anthropics/crypto-notes/blob/a9d52cd52f439085d5bcb306a8c318cd258878e9/notes/000096-shamir-prime-field-leakage-resilient/shamir-prime-field-leakage-resilient.pdf §16.1, Lemma 16.1, p. 36
found: 2026-12-22
---

## Statement

**PROVED** (Lemma 16.1). For an MDS linear code $H\subseteq\mathbb F_p^n$ of dimension $0<k<n$ and nonnegative site weights $\chi_i$ of sum at most one at each site, put $F(x)=\prod_i\chi_i(x_i)$. Then
$$
 \sum_{x\in H} F(x)\le(\max_{x\in H}F(x))^{1-k/n}.
$$
**CHECKED**. More generally take any nonempty subset of a finite product and a random subset $J$ of coordinates whose projection is injective on $H$ almost surely. If each inclusion probability is at most $0<\alpha<1$, replace $k/n$ by $\alpha$.

## Why it works

**CHECKED**. For $F(x)>0$, $F(x)^\alpha\le\exp(\mathbb E_J\log\prod_{i\in J}\chi_i(x_i))\le\mathbb E_J\prod_{i\in J}\chi_i(x_i)$, since every site weight is at most one. The last bound remains true for zero mass. Sum using injectivity and pull out $(\max F)^{1-\alpha}$. In the paper a uniformly translated cyclic interval of length $k$ is an information set since any $k$ coordinates determine an MDS word. Uniform weights give equality. This converts a sum of products of Fourier weights into one simultaneous choice.

## Limits

A deterministic indispensable coordinate forces $\alpha=1$. If projections have fibers of size at most $M$ the right side gains a factor $M$, potentially fatal for many hidden degrees of freedom. The product law matters.

## Tried on

- Yang–Mills (2026-12-22) — **ARGUED**, untested for positive product weights on closed binary surfaces. Determine plaquette bits from the complement of an independent set of columns of the cellular boundary matrix, then average lattice translates and rotations. First test whether the absolute weights admit that product bound without an extensive normalization loss. Center data alone leave neutral excitations unconstrained.
