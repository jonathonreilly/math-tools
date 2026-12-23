---
name: Exact product laws under randomized bias rounding
does: Use only a finite grid of Bernoulli biases in a binary recursion while preserving the exact target product law after averaging.
use_when: A recursive parity split creates real conditional probabilities that are expensive to store exactly.
kind: construction
field: Probability and sampling
status: proved
checked: CHECKED by Codex by multiplying the two conditional probabilities, including deterministic endpoints.
source: https://github.com/anthropics/crypto-notes/blob/a9d52cd52f439085d5bcb306a8c318cd258878e9/notes/000025-kem-from-constant-noise-lpn/tex/compression.tex#L30-L45 bias and recursion | https://github.com/anthropics/crypto-notes/blob/a9d52cd52f439085d5bcb306a8c318cd258878e9/notes/000025-kem-from-constant-noise-lpn/tex/compression-proof.tex#L22-L42 ideal process lemma
found: 2026-12-22
---

## Statement

**PROVED** for the ideal process in 000025 with scale 64. For a bit \(X\) write \(a=E(-1)^X\). To sample independent bits of biases \(a,b\in[-1,1]\), first sample their parity \(U\) with bias \(ab\). Given \(U=u\), sample \(Y\) with bias
\[
 c_u=\frac{b+(-1)^u a}{1+(-1)^u ab}
\]
and return \((U\oplus Y,Y)\). A denominator zero belongs to an impossible branch. Both \(ab\) and \(c_u\) can be replaced at use time by fresh random grid values in \([-1,1]\) of the correct conditional means. Apply this to a vector of pairs, recursively sampling the parity vector and then the conditional second vector. With independent rounding across positions given the current inputs and a correct independent sampler at each leaf, the output has the original product law. If the biases within a node are iid and the rounding rule is identical at every position, the biases within each child node are iid, separately.

## Why it works

**CHECKED.** \(P(U=u,Y=y)\) is
\((1+(-1)^u ab+(-1)^y(b+(-1)^u a))/4\), exactly the product of the two specified bit masses. A Bernoulli law is affine in its bias. Round between adjacent grid points with barycentric probabilities, averaging one child at a time. Compute the second bias from the parent values and the observed parity. Reusing the rounded first bias can spoil this identity. Induct from the leaves for the output law and from the root for the within-node assertion.

## Limits

Rounding two zero biases to a shared fair sign gives identical deterministic bits after conditioning, hence destroys the product law. Independence between different child nodes is not asserted. Approximate digits and possible failed leaves need separate couplings.

## Tried on

- **Yang–Mills (2026-12-22) · ARGUED.** Possible for conditionally independent center signs on disjoint plaquette neighborhoods. The quickest failure is a plaquette containing both updated links, as their signs enter through a product. Exact sampling alone gives no contraction.
