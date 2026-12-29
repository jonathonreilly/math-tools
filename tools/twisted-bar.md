---
name: Removing contracting arrows from a twisted categorical trace
does: Reduce the twisted trace of a weighted differential graded category to lines indexed by fixed simple objects.
use_when: Inverse transport contracts every nonzero weight but no norm or completed chain space is available.
kind: algebraic
field: Categorical representation theory
status: proved
checked: CHECKED by Codex for the direction of transport, the local polynomial inverse and the fixed-label computation.
source: https://github.com/openai/math/blob/25d68c071b/preprints/Rationality-of-the-Canonical-Unramified-Arthur-Filtration-September-24-2026/paper.pdf §5, contracting the locally finite bar complex
found: 2026-12-26
---

## Statement

**PROVED.** Work over $\mathbb C$ with a small generating dg category and an autoequivalence modeled with locally finite cyclic action on morphism complexes. Identify transported generators with labels permuted in finite cycles. Use the direct-sum twisted Hochschild bar complex. Assume that for inverse transport $S$, after a common power fixing any chosen finite stable label set, morphism cohomology has only absolute weights $\le0$ (logarithms of eigenvalue moduli divided by that power). Composition adds weights. Assume the zero-weight morphism cohomology lies in degree zero, with split semisimple additive idempotent completion and scalar endomorphisms of simples. Then the twisted trace is in degree zero, one line for each simple fixed by the **original** permutation on isomorphism classes.

## Why it works

**PROVED.** Pass to nonpositive morphism weights by local finiteness and exactness of generalized weight decomposition. Identify the graph arrow $m:i\to\Phi j$ with $\alpha_j m$ for $\alpha_j:\Phi j\simeq\pi j$. A full cyclic rotation acts by forward transport $T$, and the paracyclic homotopy gives $dH+Hd=1-T$. 

**CHECKED.** With $S=T^{-1}$, multiplying by $-S$ gives $1-S$. On each finite invariant negative-weight span, the minimal polynomial is coprime to $1-X$. Bézout gives the inverse of $1-S$, compatible on overlaps by uniqueness. This contracts the whole negative part since rotations and unit insertion preserve weight. A total weight of zero requires each arrow to have weight zero. Truncate to cohomological degree zero and take simples by trace invariance under Morita equivalence (CITED). A cyclic string of scalar identity arrows closes only on a fixed label, where the normalized complex is one scalar line.

## Limits

Powers used to read weights cannot replace the twisting functor. A transposition would spuriously give two fixed lines after squaring. Products of infinitely many chain spaces or positive and negative weights together invalidate the argument. The geometric weight and generation assertions were not verified.

## Tried on

- Yang–Mills (2026-12-26) — ARGUED, no direct use. Eigenvalues $1-1/n$ allow algebraic inverses with norm $n$. Pointwise contraction is inadequate at a shrinking mesh.
- Categorical trace formulas in geometric Langlands (2026-12-26) — ARGUED, untested for more general ramification. Test local finiteness on the graph coefficient as well as ordinary arrows.
