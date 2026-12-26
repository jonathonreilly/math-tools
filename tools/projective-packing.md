---
name: Tensor powers for packing normalized polynomial outputs
does: Bounds covering numbers of normalized multilinear images even arbitrarily close to the zero locus.
use_when: Postselection or division by a tiny norm invalidates parameter rounding.
kind: bound
field: Quantum circuit complexity
status: proved
checked: Codex — checked the Gram bound, dimension count and passage to closure
source: https://hexagonmath.org/2612.08322v1 §5, net lemma
found: 2026-12-26
---

## Statement

PROVED, fixed-pattern form. For integers \(s,m_1,\dots,m_s\ge1\), let \(P:\prod_{j=1}^s\mathbb C^{m_j}\to\mathcal H\) be multilinear into a finite-dimensional complex Hilbert space. Consider the closure of \(P(x)/\|P(x)\|\) for nonzero outputs, with distance \(\min_{|\alpha|=1}\|u-\alpha v\|\) between representatives \(u,v\). For \(0<\delta<1\), any \(L\ge2\) points pairwise at distance at least \(\delta\) satisfy
\[
 L\le\prod_{j=1}^s\binom{h+m_j-1}{m_j-1},
 \qquad h=\lceil4\delta^{-2}\log(2L)\rceil.
\]
For \(m_j\le16\) a \(\delta\)-net has log size \(O_\delta(s\log(2+s))\). For a union of \(B\) patterns add \(\log B\).

## Why it works

CHECKED. Unit representatives have absolute inner products at most \(1-\delta^2/2\). After tensoring \(h\) times, off-diagonal row sums are at most \((L-1)/(2L)^2<1\), hence independence. The powered unnormalized map factors through a tensor product of degree-\(h\) symmetric powers. Scalar normalization cannot leave this linear image, which is closed. Taking logs gives \(u=\log L\le15s\log(C_\delta(1+u))\). Divide by \(s\) and absorb the sublinear logarithm of \(1+u/s\). Use a maximal packing.

## Limits

This bounds metric entropy of the parameterized image. It does not approximate a target without a representation theorem. I did not verify the chain’s Galois group calculation or the exceptional-time bounds.

## Tried on

- Quantum circuit lower bounds (2026-12-26) — PROVED use in the paper. With small overlap probability against each fixed net point, take a union bound. A small target orbit kills this strategy.
- Yang–Mills (2026-12-26) — ARGUED, worth testing for normalized boundary tensor families. Compare log packing cost against the decay available per fixed probe after gauge projection. Reject if the necessary number of local parameter blocks grows like boundary area at fixed physical scale or the family misses low-energy vectors. The [finite family estimate](packed-shell.md) gives the exact mean square tolerance.
