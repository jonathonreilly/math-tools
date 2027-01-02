---
name: Reconstructing a current algebra action from the lowering maps
does: Upgrade a grading-preserving comparison to an intertwiner, with a uniform error bound on its failure to intertwine the even action.
use_when: The negative weight generators are geometric while raising operators depend on auxiliary choices.
kind: rigidity
field: Annular link homology and representation theory
status: proved
checked: CHECKED by Codex on the Hom representation and by an independent adjoint identity. The quantitative extension is derived here.
source: https://github.com/formal-math-library/quantum-topology/blob/4934c65b02a1a91fbdcd7ddc4a69bfd1e335ccbf/wiki/papers/annular-khovanov-sl2.html §7, AO 1.78–80
found: 2026-12-28
---

## Statement

**PROVED** AO 1.79 uses the qualitative implication on annular homology. **CHECKED** version independent of links. Let \(V,W\) be finite-dimensional complex supermodules for
\(\mathfrak{sl}_2\otimes\Lambda(\eta)\) with \(\eta\) odd and \(\eta^2=0\). Normalize \([h,e]=2e,\ [h,f]=-2f,\ [e,f]=h\). If an even linear map \(T:V\to W\) intertwines \(h,f,f\otimes\eta\), it intertwines the whole superalgebra.

**CHECKED** quantitative even part. Choose unitary compact-form metrics, so \(e^*=f,\ h^*=h\). For \(X\) even write \(D_X T=X_W T-TX_V\), and let \(P\) be the Hilbert–Schmidt projection onto the even \(\mathfrak{sl}_2\) intertwiners within the space of parity-preserving maps. When \(D_hT=0\),
\[
\|D_eT\|_2=\|D_fT\|_2,\qquad
2\|T-PT\|_2^2\le\|D_fT\|_2^2 .
\]

## Why it works

**CHECKED**. On the Hom representation the weight-zero part is a sum of weight-zero lines in integer spins \(j\). On each, \(D_eD_f=j(j+1)\), so the first positive cost is 2. Equivalently the norm difference follows directly from \(D_e^*=D_f\) and \([D_e,D_f]=D_h\). In the exact case this recovers \(e\). Commuting \(e\) successively with \(f\otimes\eta\) gives \(h\otimes\eta\) and \(-2e\otimes\eta\). The induced homology operators in the paper avoid a chain-level equality requirement.

## Limits

The last two commutators need control of the generator norms for an approximate odd conclusion. The constant 2 is sharp at spin one and uses weight zero. On the lowest vector of a nontrivial spin, lowering alone vanishes. An intertwiner can have arbitrarily large rank on multiplicity spaces.

## Tried on

- **ARGUED · Yang–Mills (2026-12-28).** Resolve a seam function into torus weights first, then use the single lowering derivative on the neutral component. Test the invariant subspace immediately. For simultaneous conjugation every class function survives, so that version fails. Independent left actions have much smaller fixed space but the seam law need not preserve them. See the [transfer test](../work/2026-12-24/b00/transfer.md).
