---
name: A neutral component that reverses the twist test on doubling
does: Force opposite twist behavior at adjacent box sizes while preserving locality and untwisted reflection positivity.
use_when: An argument infers long-scale flux suppression from one small twist without bounding neutral states.
kind: counterexample
field: Lattice gauge theory and random clusters
status: proved
checked: Codex checked the exponent competition, directed exit count and limiting sign argument by hand. The auxiliary enumeration was not run.
source: https://zenodo.org/records/25653821/files/01_The_Yang_Mills_Mass_Gap.pdf?download=1 (Paper I pp. 38–39)
found: 2026-12-26
---

## Statement

PROVED. In dimensions \(d=3,4\), fix \(L\ge2\), \(k=\binom d2\), and \(\alpha<1/k\) with \(L^d<(1-k\alpha)^{-1}<(2L)^d\). Give sites independent uniform neutral spins of \(q\) colors and links compact-group Haar variables. Each elementary plaquette carries
\[
 q^\alpha\,\mathbf1_{\text{all four colors equal}}+w(U_p),
\]
where \(w\) is a continuous real central positive-type function with \(0<w\le1\). Apply a center twist only to the gauge term. The untwisted model is reflection positive. At side \(L\), the negative logarithm of the twisted to untwisted partition ratio tends to zero as \(q\to\infty\). At side \(2L\) it tends to the twist cost of the pure \(w\) model there. The latter can be made arbitrarily large for a nontrivial binary flux in a \(\mathbb Z_2\) gauge theory.

## Why it works

CHECKED. Reflection across a plaquette splits the spin condition as a sum over a common label of products of half-conditions. Positive-type character expansion supplies the gauge part. On expanding, a set \(P\) of selected spin faces has weight proportional to \(q^{\alpha|P|+c(P)-V}\) with \(c(P)\) the number of connected components including isolated sites and \(V\) the number of sites. The gauge integral is positive and independent of \(q\).

For a proper component of \(h\ge2\) sites, at least \(k+1\) of the \(kh\) labeled anchored faces are missing. If \(j\ge1\) coordinate steps preserve it, every pair involving a noninvariant direction misses at least \(2^j\) anchors by translating an exit. Then \(2^j(k-\binom j2)\ge k+1\) for \(1\le j<d\). Otherwise every direction has an exit. Exactly \(k\) missing faces would force all exits to share one vertex, by comparing each pair of directions. Delete that vertex. The remaining directed torus is strongly connected. To reach a fixed site differing from the deleted one in two coordinates, hold one differing coordinate fixed until all others are set, then adjust it. Reverse the construction with negative steps for the return. This rules out the single exit vertex.

Since \(\alpha>1/(k+1)\), a proper nontrivial component contributes \(1+\alpha[kh-(k+1)]<h\) as an upper bound on its exponent before normalization. A spanning component is maximized only by all faces. The two competing exponents are therefore \(V\) and \(1+\alpha kV\). The winner switches on doubling. For the binary example take \(w(1)=1,\ w(-1)=\epsilon>0\) small. Flux forces at least one unsatisfied plaquette while the untwisted identity field has positive measure.

## Limits

ARGUED. Fix the finite boxes and \(w\) first, then choose \(q\) large enough. The extra site variables are essential. No failure is established for the pure Wilson action.

## Tried on

- Yang–Mills (2026-12-26). PROVED rejection of any size-doubling inference using only these positivity, symmetry and first-size twist hypotheses. Test a proposed argument by inserting the neutral factor. If its premises survive without a neutral trace estimate, the inference fails.
