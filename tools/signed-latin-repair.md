---
name: Latin completion with signed distance control
does: Complete binned permutation rows to distinct column entries while bounding aggregate distance error.
use_when: Displacements are small and only nearly tied pairs can reverse order.
kind: construction
field: Combinatorial design
status: proved
checked: CHECKED by Codex from the covariance matrix of a random permutation and a reversal count
source: https://hexagonmath.org/2612.09586v1 pp. 7–9, (7), Lemma 7 and §§6.1–6.3
found: 2026-12-28
---

## Statement

**PROVED** (completion step). Let \(P_j(x)\) be positions of \(n\) symbols in \(1\le k\le n\) permutation rows. Partition the columns into consecutive bins of lengths \(d\le2w\), integer \(w\ge1\). Assign each symbol once per row to a bin, exactly \(d\) symbols per row in a bin of length \(d\) and at most \(d\) copies of each symbol per bin. Suppose the assigned bin midpoint \(c_j(x)\) is within \(2w\) of the old position. Define
\[
 B(F)=\sum_{x,y}\left|\sum_j\epsilon_j(x,y) F_j(x)\right|,\qquad
 \epsilon_j(x,y)=2{\bf1}_{P_j(x)\ge P_j(y)}-1 .
\]
Some Latin filling \(Q\) satisfies
\[
\sum_{x<y}\left|\sum_j(|Q_j(x)-Q_j(y)|-|P_j(x)-P_j(y)|)\right|
\le B(c-P)+n^2w\sqrt{2k}+136knw^2.
\]

## Why it works

**PROVED.** Edge-color each bin's row–symbol bipartite graph with \(d\) colors by completing to a regular multigraph and removing perfect matchings. Colors are columns. Randomly permute columns once per bin, independently across bins.

**CHECKED.** For a fixed symbol the offsets from the bin center are sampled without replacement. Variance \(v\le w^2\), off-diagonal covariance \(-v/(d-1)\), give operator norm at most \(2w^2\) (zero for singletons). Apply to the old signs, then sum expected absolute values. Distance changes linearize with those signs except at reversals. Each move is within \(4w\), so at most \(8nw\) unordered pairs per row can reverse, at cost \(\le16w\) each, even giving 128 in place of 136.

## Limits

Still need the load and signed center bounds. The paper randomizes exchanges across bin edges for this. I did not replay the cyclic layout or Lean development.

## Tried on

- **ARGUED** Yang–Mills (2026-12-28) — No direct use. A Wilson character sum has no evident permutation bins in which only short-distance pairs can change sign.
