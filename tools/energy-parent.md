---
name: Low-energy parents in multiset enumeration
does: Build all low-cost multisets by reverse deletion while optionally preserving a negative core.
use_when: A quadratic cost spectrum is sought over arbitrarily large multiplicities and exhaustive search needs a hereditary bound.
kind: computation-to-proof
field: Graph drawing
status: proved
checked: CHECKED by Codex by counting internal and crossing pair contributions separately
source: https://doi.org/10.5281/zenodo.25657737 §4 Lemma 8 pp. 5–6 and following good-triple reduction
found: 2026-12-26
---

## Statement

**PROVED.** Use symmetric pair costs \(C_{st}\) on a finite alphabet including diagonal costs. For a multiset \(T\) of distinguishable occurrences set \(E(T)=|T|+\sum_{\{s,t\}\subset T}(C_{st}-1)\), counting unordered pairs of occurrences. If \(E(T)\le1,\ |T|\ge2\), deleting a maximum total cost occurrence keeps energy at most one. With \(T=P\sqcup R,\ R\ne\emptyset\), one may instead delete a maximum total cost occurrence among \(R\) if \(E(P)\le-1\) and \(E(R)\ge-1\). Its cost includes interactions with \(P\). A triple of pairwise zero cost whose total cost to every type is at least three may always be removed without increasing energy.

## Why it works

**CHECKED.** For \(k=|R|\),
\[
 \sum_{r\in R} E(T-r)=(k-1)E(T)+k-E(R)+E(P).
\]
Pairs internal to \(R\) disappear twice, cross pairs once. For empty \(P\) the sum is at most \(2k-2\), and with the stated core at most \(2k-1\). Maximum cost minimizes the remaining energy. A good triple has zero energy and nonnegative adjusted cross cost. In reverse search extend by an occurrence satisfying the maximum rule in the enlarged multiset. Handle ties by a fixed ordering.

## Limits

In the core version the complement bound must hold at every use, for example by induction on a minimal counterexample. This alone gives no finite stopping depth. I did not check the paper's exhaustive lists, flag certificates or Lean build.

## Tried on

- Yang–Mills (2026-12-26) — **ARGUED, no direct use.** Connected plaquette expansions have signs and higher interactions with no identified pair-energy deletion rule.
- Book crossing numbers for complete bipartite graphs (2026-12-26) — **ARGUED, open.** Try larger fixed part sizes after subtracting the quadratic leading term. Check that both the threshold and removable blocks survive the changed coefficients.
