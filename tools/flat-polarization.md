---
name: Rational polarization by moving the filtration
does: Replace a real polarization by a rational one while preserving the lattice representation and the real filtered bundle up to isomorphism.
use_when: An arithmetic period theorem requires rational data but the desired output only uses holomorphic Hodge bundles.
kind: algebraic
field: Kähler geometry
status: proved
checked: Codex checked the equivariant square root for both symmetries and its extension in logarithmic frames.
source: [Manuscript](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/B-semiampleness-for-compact-log-smooth-Kahler-fibrations-September-10-2026/paper.pdf) §7, first lemma on changing polarizations [TeX lines 25–85](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/B-semiampleness-for-compact-log-smooth-Kahler-fibrations-September-10-2026/build/sections/periods.tex#L25-L85)
found: 2026-12-22
---

## Statement

PROVED. Let a pure variation of Hodge structures of weight $w$ on a connected complex base have a finite free integral local system, Hodge filtration $F$, and flat real polarization $B$. There is an invertible flat real $C$ such that the same lattice local system with filtration $C^{-1}F$ is polarized by a rational $B'=C^tBC$. It has isomorphic real polarized variation and holomorphic Hodge bundles, including their canonical extensions in unipotent normal-crossing charts. One may make $B'$ integral by rescaling.

## Why it works

CHECKED. In a lattice basis solve $g^tB'g=B'$ for all monodromies and $B'^t=(-1)^w B'$. The rows span a finite-dimensional rational space, so choose a rational solution arbitrarily near $B$. Then $J=B^{-1}B'$ commutes with every $g$, and $J^t B=BJ$ since both forms have the same symmetry. For $\|J-I\|<1$, the binomial series gives a real $C=\sqrt J$ commuting with monodromy and satisfying $C^tB=BC$. Hence $C^tBC=BJ$. Reality preserves opposedness, flatness preserves transversality, and the pairing identity transfers positivity at all points. The same constant matrix commutes with all monodromy logarithms and therefore acts in the extension frames. Scaling $C$ by $\sqrt d$ clears denominator $d$ without moving the new filtration.

## Limits

The map need not preserve the lattice. This does not rationally polarize the **original** filtration or produce an algebraic correspondence. I did not check the arithmetic compactification or the compact family of product covers used later.

## Tried on

- Yang–Mills (2026-12-22) — ARGUED no use seen. Conjugating a positive form without preserving the chosen observables need not retain Wilson expectations.
- Kähler versions of the abundance conjecture — ARGUED, open as a broader application where the target line depends only on the holomorphic filtration.
