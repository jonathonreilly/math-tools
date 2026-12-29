---
name: Reconstruction of abelian orbit supports by triangle tests
does: Recover a labeled vertex configuration up to a common translation and sign from a set of distinct edge labels.
use_when: Counting distinct events loses multiplicities because edges are recorded only by orbit or unsigned difference.
kind: rigidity
field: Ramsey theory
status: proved
checked: CHECKED by Codex on star identification, common signs and the involution exception.
source: https://github.com/llopez-s/erdos-1029-ramsey/blob/af96087cedac770611741944c16419e194486856/abelian.pdf §4.3, Lemma 4 and extension test, pp. 7–8
found: 2026-12-28
---

## Statement

PROVED. Consider $k\ge5$ vertices in labeled copies of an abelian group $H$, at most one vertex per coordinate within a part. Each edge label determines its unordered pair of parts and its coordinate difference up to sign. Assume labels in the clique are all distinct and every triple of distinct edges whose differences can be signed to sum to zero is a triangle. Two such representations of the same label set are related by a part-preserving vertex bijection carrying coordinates to $x\mapsto h+x$ or $h-x$ for a single $h\in H$. In the orbit-label setting a prescribed edge with distinct coordinates and difference $d_0$ has at most two such extensions for a fixed support if $2d_0\ne0$ or $2H=0$.

## Why it works

Actual triangles give zero sums. Thus the label bijection preserves edge incidence, and stars are exactly the pairwise intersecting sets of $k-1\ge4$ edges. Part multiplicities at a star recover its vertex's part by subtracting the global count of that part and dividing by $k-2$. Subtract matched origins. CHECKED if two non-2-torsion coordinates $a,b$ were assigned opposite signs one would need $a+b=\pm(a-b)$, forcing $2a=0$ or $2b=0$. On the torsion subgroup signs agree anyway. Fixing the prescribed edge leaves at most one translation and one inverted translation if $2d_0\ne0$. In exponent two inversion is trivial and two translations may preserve the edge.

## Limits

The zero-sum test is a hypothesis. To check generic extensions count accidental signed relations on two- or three-edge forests. A random leaf is determined by the others. If the only leaves are the prescribed endpoints, solving for a middle vertex may have $|H[2]|$ choices. I did not recheck the earlier stabilizer estimates or asymptotic thresholds.

## Tried on

- Yang–Mills (2026-12-28) — ARGUED no use seen. Noncommutative parallel transport is not recovered from unordered additive differences.
- Erdős 1029 (2026-12-28) — PROVED a support-multiplicity bound for the local lemma obstruction. It does not bound the Ramsey number itself.
