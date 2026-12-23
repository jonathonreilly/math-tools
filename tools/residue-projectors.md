---
name: Residue classes of spectral projectors
does: Exclude an eigenvalue by cancelling paired spectral weights before testing integrality.
use_when: An unknown spectrum contains many cyclotomic terms but only a few exceptional orbits.
kind: algebraic
field: Spectral graph theory
status: proved
checked: CHECKED local projector argument over a splitting field by polynomial interpolation in blocks
source: https://hexagonmath.org/2612.05817v1 §§4.9–4.10, (4.12)–(4.14), pp. 30–31
found: 2026-12-22
---

## Statement

PROVED in the paper's integral ring setting. CHECKED matrix version. Let $A$ be a symmetric integer matrix, $K$ a splitting number field and $\mathfrak p$ a finite prime. For each distinct eigenvalue $z$ write $w_z=(E_z)_{oo}$ for its spectral projection at a fixed coordinate. For any $R\in\mathcal O_K[T]$ and residue $s$,
$$\sum_{z\bmod\mathfrak p=s}R(z)w_z\in(\mathcal O_K)_{\mathfrak p}.$$
In particular if the fibres over two residues can be paired with equal weights except for one term, that term must be integral there.

## Why it works

Group the linear factors of the minimal polynomial by residue. Across groups all differences are units, so the two products for one group and its complement are comaximal over the local ring. The CRT idempotent evaluated at $A$, multiplied by $R(A)$, has integral entries. Inside a group never divide by a difference of roots. In Prop. 4.11 the unwanted terms are $2+\xi+\xi^{-1}$. A power automorphism of roots of unity matches the fibres, preserving their rational weights, leaving a weight with a forbidden denominator.

## Limits

Rationality or another proof of weight matching is essential. Galois conjugate need not mean equal. A root invisible at $o$ has zero weight. I did not verify all candidate lists, codegrees or conductor computations.

## Tried on

- Yang–Mills (2026-12-22). ARGUED. No clear use for continuously varying Wilson weights. Try spectral exclusion in the small-index subfactor classification.
