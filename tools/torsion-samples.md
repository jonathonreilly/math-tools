---
name: Removing sign and translation from torsion samples
does: Recover a short symmetric integral Laurent polynomial from cyclic samples known up to one signed monomial.
use_when: Reciprocal polynomials have bounded support and topological data only determine Fourier values up to a unit.
kind: rigidity
field: Lens space surgery
status: proved
checked: Codex gave a parity argument and kernel-checked its integer core in Lean 4.33.1. Fourier inversion and the topology were not formalized here.
source: https://github.com/formal-math-library/quantum-topology/blob/4934c65b02a1a91fbdcd7ddc4a69bfd1e335ccbf/wiki/papers/berge-conjecture.html §§4–5, BH 1.2–3, 1.6 and the comparison in BH 3.6
found: 2026-12-28
---

## Statement

**PROVED** in the paper with further surgery inputs, equality of the normalized Alexander polynomials in the dual-class comparison. **CHECKED** the following sufficient lemma which removes the auxiliary Walker value from this last comparison only.

Let \(n\ge2\). Take \(P,Q\in\mathbb Z[t^{\pm1}]\), each symmetric under \(t\mapsto t^{-1}\), supported on \(|k|\le n/2\), with \(P(1)=Q(1)=1\). Suppose one \(\epsilon\in\{\pm1\}\) and one \(j\in\mathbb Z\) give
\[
P(z)=\epsilon z^j Q(z)\qquad (z^n=1,\ z\ne1).
\]
Then \(P=Q\). Neither nonvanishing at every sample nor an alternating sign pattern is needed.

## Why it works

**CHECKED.** Fold coefficients into arrays \(f,g\) on the cyclic group by summing in each residue class. Fourier inversion gives \(f(k)-\epsilon g(k-j)=(1-\epsilon)/n\). For \(n>2\) integrality forces the plus sign. Symmetry now makes \(2j\) a period of \(g\). A nontrivial period would partition the integer entries into equal cycles of length greater than one dividing their total \(1\). Hence \(2j=0\bmod n\). If \(j=n/2\), the even sum of the two equal endpoint coefficients of \(P\) would be the odd central coefficient of \(Q\). Thus \(j=0\). Unfold, halving the paired endpoint when present. For \(n=2\), each sample at \(-1\) is \(1\bmod4\), so the two cannot be negatives and the two polynomials agree.

**CITED** BH 1.2 gives \(qa^2=-1\bmod n\) and a torsion identity with factors \(z^a-1,z^{qa}-1\). Their exponents are \(a,-a^{-1}\) modulo \(n\). Sign or inversion of the dual class permutes them up to negation. Negation only adds a signed monomial to the product, and both factors are nonzero on the sampled set. Apply the lemma after BH 1.3 supplies the support bound.

## Limits

**CHECKED.** Enlarging the support can identify \(t^k+t^{-k}-1\) with \(t^{n-k}+t^{k-n}-1\) on every sample for \(0<k<n/2\). Over the rationals the half shift can take \(1\) to \((t^{n/2}+t^{-n/2})/2\). The [Lean check](../work/2026-12-24/b01/Parity.lean) covers offset, period production, parity exclusion given the modular condition, and \(n=2\). The finite-cycle argument is by hand. Nothing here removes the classification input that produces the support bound.

## Tried on

- **ARGUED — Yang–Mills (2026-12-28), failed as a trace reconstruction.** Wilson weights give unbounded harmonic support. The two central twists cannot separate the aliases even if one knows symmetry.
- **ARGUED — Berge conjecture (2026-12-28), limited use.** It recovers a polynomial, and hence data for the staircase comparison, without identifying the knot. A pair with coincident polynomials cannot be separated this way.
