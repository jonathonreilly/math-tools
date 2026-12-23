---
name: Product bounds from coset invariance
does: Bound a box event for dependent coordinates by multiplying maximal one-coordinate densities on subgroup cosets.
use_when: The joint law admits every independent coordinate translation from a smaller subgroup, including at a composite modulus.
kind: bound
field: Finite rings and probability
status: proved
checked: CHECKED by Codex by averaging shifts and deriving the chain-ring criterion. Conditional refinements not replayed.
source: https://github.com/anthropics/crypto-notes/blob/a9d52cd52f439085d5bcb306a8c318cd258878e9/notes/000013-pq-vrf/lean/Vrf/Math/Cosets/Statement.lean#L37-L51 Contains, Invariant and Box | https://github.com/anthropics/crypto-notes/blob/a9d52cd52f439085d5bcb306a8c318cd258878e9/notes/000013-pq-vrf/lean/Vrf/Math/Cosets/Chain.lean#L40-L159 two, ideals and contains | https://github.com/anthropics/crypto-notes/blob/a9d52cd52f439085d5bcb306a8c318cd258878e9/notes/000013-pq-vrf/designs/d-lattice/proofs.md#4-responses-stay-unpredictable §4 Lemma 7
found: 2026-12-22
---

## Statement

**PROVED.** Let \(q=2^e,\ e\ge1,\ d\) a power of two, \(R=(\mathbb Z/q)[X]/(X^d+1)\). Take a fixed vector \(x\) of integer polynomials of degree \(<d\), some coefficient nonzero modulo \(2^s\), \(1\le s\le e\). Let \(A\) have independently uniform entries in \(R\) with matching column count, \(o\) a fixed offset. For arbitrary sets \(B_i\subseteq\mathbb Z/q\) indexed by all output coefficients, put \(H=2^s(\mathbb Z/q)\). Then
\[
 P((Ax+o)_i\in B_i\ \forall i)
 \le\prod_i \max_b\frac{|B_i\cap(b+H)|}{|H|}.
\]
In particular a cyclic interval of \(w\le q\) residues costs at most \(2^s\lceil w/2^s\rceil/q\).

## Why it works

**CHECKED.** For \(d>1\) put \(\pi=1+X\). The expansion of \(\pi^d\) has endpoints cancel and is \(2(X^{d/2}+2u)\) for a polynomial \(u\), by repeated squaring modulo 4. The parenthesis is a unit since \(X\) is a unit and 2 nilpotent. Thus \(\pi\) is nilpotent and the quotient by it is \(\mathbb F_2\). Every nonzero element is a unit times a power of \(\pi\). The case \(d=1\) uses generator 2. An entry outside \(2^sR\) therefore generates an ideal containing \(2^sR\). Translate one column of \(A\) to translate each output row by any prescribed element of \(2^sR\), preserving its law. Now average over an independent uniform shift in the product of all the \(H\)'s. Conditional on the original vector, the shifted coordinates are independent on their own cosets.

## Limits

Identical uniform marginals do not suffice. For \((U,U)\) the two singleton probabilities cannot be multiplied. The bound ignores the distribution of the cosets and becomes trivial when \(s=e\). General composite moduli need a new ideal argument.

## Tried on

- **Yang–Mills (2026-12-22) · ARGUED, failed for independent link flips.** An isolated center flip changes neighboring plaquette weights at positive coupling. Gauge transformations preserve them but constrain the joint shifts. Check this on one plaquette before using any product of marginal costs.
