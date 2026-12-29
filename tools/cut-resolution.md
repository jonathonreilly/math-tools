---
name: Resolving a seam by all compatible cuts
does: Compute a stretched complex from local cut complexes when the admissible cuts of each generator have acyclic nerve.
use_when: Each diagram admits some cuts, but no common cut works for all generators and their boundaries.
kind: local-to-global
field: Blob complexes and excision
status: conditional
checked: Codex proved the based subcomplex criterion by a first-quadrant filtration. It is a sufficient model, not a verification of the blob gluing lemmas.
source: https://github.com/formal-math-library/quantum-topology/blob/4934c65b02a1a91fbdcd7ddc4a69bfd1e335ccbf/wiki/papers/blob-complex.html §§7–8, BQ 3.2, citing BQ 3.7 and 3.17–18
found: 2026-12-28
---

## Statement

**PROVED** strategy of BQ 3.2. For a gluing of compact unoriented PL manifolds over a field with compatible split boundary values, stretch the seam by a cylinder. **CITED** invariance under stretching and comparison of the glued tensor product, modeled by a homotopy colimit of cuts, to that same stretched complex.

**CHECKED** standalone sufficient criterion for using this comparison. Let \(S\) be a nonnegative chain complex over a field with chosen graded basis. Let \(P\) be a small poset of cut configurations, with subcomplexes \(S_p\subset S\) spanned by subsets of that basis and \(S_p\subseteq S_q\) if \(p\le q\). Suppose for each basis vector \(v\), \(P_v=\{p:v\in S_p\}\) is nonempty and has zero reduced homology over the field. Then the augmentation
\[
\operatorname{Tot}\Big(\bigoplus_{p_0<\cdots<p_r}(S_{p_0})_s\Big)_{r,s\ge0}\longrightarrow S
\]
is a chain homotopy equivalence. Use alternating face deletion (inclusion at face zero), plus \((-1)^r\) times internal differential. Augment by the sum of inclusions in column zero, zero elsewhere.

## Why it works

**CHECKED.** For fixed \(s\), split the horizontal augmented complex over basis vectors. The summand for \(v\) is exactly the augmented simplicial chains of the nerve of \(P_v\). Thus each augmented row is exact. Before augmentation the horizontal homology is \(S_s\) in column zero alone. First-quadrant convergence proves the quasi-isomorphism, and acyclic complexes over a field split. For example, order nonempty finite sets of admissible cut locations by reverse inclusion. If every nonempty finite union of sets valid for \(v\) remains valid for it, any finite chain support can be coned to such a union.

## Limits

Covering the generators alone fails. Two unrelated copies of a single generator give two independent classes in degree zero. The subcomplex and basis conditions can fail when cut gluing has relations. The source uses a separate cocone theorem for its modules. No operator norm estimate follows from the chain equivalence.

## Tried on

- **ARGUED — Yang–Mills (2026-12-28), open as bookkeeping only.** Index a winding diagram by every transverse empty slice. Test closure under the differential or local rewrite first. A diagram meeting every slice has empty cut poset, so one needs separate control of precisely that remainder.
