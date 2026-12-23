---
name: Paired links with residual incidence demands
does: Two low-degree links and local ceiling inequalities prune a covering search before the final blocks.
use_when: A point-degree budget has little slack and enumerating the remaining blocks dominates cost.
kind: counting
field: Covering designs
status: proved
checked: Residual bound and relative symmetry accounting by Codex (hand check)
source: https://hexagonmath.org/2612.05802v1 §§1–3, Lemma 2 and pairing table, pp. 1–3
found: 2026-12-22
---

## Statement

PROVED. For a family $\mathcal U$ of four-sets on $V$ put $s_{ij}=|\bigcup_{Q\in\mathcal U,\ \{i,j\}\subset Q} Q\setminus\{i,j\}|$. If $b$ blocks of size $k\ge4$ cover $\mathcal U$, necessarily
$$\sum_i\left\lceil\frac{\sum_{j\ne i}\lceil s_{ij}/(k-2)\rceil}{k-1}\right\rceil\le kb.$$
Apply after enumerating all blocks incident to a distinguished pair, deleting the pair and retaining only uncovered four-sets. If $A$ denotes common rows and $B,C$ the exclusive rows, for fixed $A$ use one representative per $\mathrm{Aut}(A)$-orbit of $B$ and **all** labelled $C$ (or quotient the latter by the joint stabilizer).

## Why it works

CHECKED. A block through $i,j$ can service at most $k-2$ distinct third points. Summing pair multiplicities at $i$ counts each occurrence $k-1$ times. Round before summing at each level. An automorphism sending $B$ to its representative also moves $C$, so independently canonicalizing the two lists can discard relative positions.

## Limits

PROVED by computer-assisted enumeration in the paper. In the 23-block case the chosen degree-13 points meet six times, leaving $23-26+6=3$ rows. The reported minimum demand is 27 against capacity 24. I did not regenerate the orbit table, verify every equality case or certify the construction.

## Tried on

- Yang–Mills (2026-12-22) — ARGUED. No direct use seen. The integer demands have no immediate analogue for signed or continuous weights.
- Covering design numbers (2026-12-22) — ARGUED. Screen near-equality cases of the Schönheim bound with this residual test before completing either link search.
