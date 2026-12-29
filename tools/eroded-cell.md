---
name: Packing a lattice quotient from an eroded cell
does: Transfers a finite coloring to disjoint translates in a quotient with loss inverse in the shortest period.
use_when: An exact periodic tiling is available upstairs but the coloring may not descend to the quotient.
kind: construction
field: Extremal combinatorics
status: proved
checked: Codex checked the projected-basis induction, boundary loss and injectivity by hand. No prime table replay.
source: https://doi.org/10.5281/zenodo.25648346 §2, pp. 2–3, Lemmas 3–4 and Theorem 1
found: 2026-12-26
---

## Statement

**PROVED** for prime multiplier sets. **CHECKED** in this form. Let \(\Lambda\subset\mathbb Z^d\) have finite index \(h\) and shortest nonzero Euclidean length \(\lambda\). Let \(0\in S\subset\mathbb Z^d\), \(|S|=k\), and let a homomorphism \(f:\mathbb Z^d\to G\) onto a group of order \(k\) be bijective on \(S\). One can choose at least
\[
 (h/k)(1-C_{d,S}/\lambda)
\]
centers in the quotient with all their sums with elements of \(S\) distinct modulo \(\Lambda\). No compatibility of \(f\) with \(\Lambda\) is needed.

## Why it works

**CHECKED.** Use a basis \(b_i\) with \(\prod|b_i|\le c_d h,\ c_d=(2/\sqrt3)^{d(d-1)/2}\). Project along a primitive shortest vector, induct on dimension, lift each projected vector with axial component at most half the shortest length. Its projection is then at least \(\sqrt3/2\) of its length. The projected covolume is the old one divided by the shortest length, proving the product estimate.

In the half-open basis cell the coordinate functionals have norms \(\le c_d/\lambda\) by the facet formula and Hadamard. Discard points within coordinate distance \(\eta=c_d\max_{s\in S}|s|/\lambda\) of a face, keeping a half-open interior. Center disjoint unit cubes at discarded integer points. With \(\delta=c_d\sqrt d/(2\lambda)\), their total volume is at most \(dh(2\eta+4\delta)(1+2\delta)^{d-1}\), by thickening the strips. Since \(\lambda\ge1\), this has the asserted order. Pick the most frequent color among surviving representatives. Coincident sums in the quotient agree upstairs because both remain in the cell. Their common center color then forces identical shifts and identical centers.

**PROVED · application.** For fixed \(k\ge2\), use the exponent vectors of \(1,\ldots,k\) on the primes \(p\le k\). Send a vector to the corresponding product modulo a prime \(q>k\). A nonzero period gives two distinct positive integers agreeing modulo \(q\) and bounded by \((\prod_{p\le k}p)^{\|v\|_\infty}\). Thus \(\lambda\ge\log q/\log\prod_{p\le k}p\). Copy the packing to each multiplicative coset of the image. For \(k=3\) the color \(x+2y\bmod3\) suffices and the density tends to \(1/3\).

## Limits

A short direction can make the estimate vacuous. The basis constant grows rapidly in dimension. The paper credits an earlier covering argument for the geometric ingredients. The useful point is exact disjointness by choosing the color only after excluding wraparound.

## Tried on

- **ARGUED · Yang–Mills (2026-12-26), failed as a direct free-energy estimate.** A fixed-range coloring can schedule disjoint blocks. On a \(D^4\) torus an \(O(1/D)\) discarded fraction still costs order \(D^3\) at unit cost per site. Test for exact cancellation of those boundary terms before further packing work.
- **ARGUED · splitter sets for larger multiplier sets (2026-12-26), open in individual cases.** Seek a group coloring injective on the exponent vectors. Its failure only eliminates this sufficient criterion.
