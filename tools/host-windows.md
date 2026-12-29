---
name: Pooling many periodic requests on one host walk
does: Connect several groups of periodic walks in one tour by clipping their contacts in a common ordering.
use_when: Separate connections would each spend a full period of the receiving walk.
kind: construction
field: String algorithms
status: proved
checked: CHECKED by Codex by deriving the clipped endpoint ranges and the strict short-contact inequality. No algorithm execution.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/A-Polynomial-Time-2-Approximation-for-Shortest-Common-Superstring-September-24-2026/paper.pdf §4, host requests, used in §5 after the individual link test.
found: 2026-12-26
---

## Statement

PROVED · Work in a substring-closed dictionary including the empty word. One may delete a first letter for free and append a last letter for cost one, staying in the dictionary. A periodic layer is a closed window walk on a two-sided text, advancing both endpoints by its least period per turn. On a host of period \(q\) take one actual record \([a_i,b_i)\) per nonempty child group \(i\). Each child text has least period \(p_i\), agrees with the host on its record, and differs up to translation from the host and all other child groups. Each requesting layer in group \(i\) visits an actual window \([a_i,e)\) with
\[
 a_i+p_i<e\le b_i-p_i.
\]
The host and all requesters can be joined to the empty word by closed walks costing at most \(q+\sum_i n_i p_i\), where \(n_i\) counts requesting layers.

## Why it works

PROVED · In a common text, a list of windows ordered in both endpoints can be traversed between successive vertices by deleting then appending. A gap uses the empty word. Cost is bounded by end increase. Distinct periodic texts of periods \(p,q\) agree for less than \(p+q\) consecutive positions by periodicity. Thus \(b_i-a_i<p_i+q\) and for successive different records \(i,l\) in a host lift, \(b_i-a_l<p_i+p_l\).

Start at a minimum-period child \(j\) and order all records before its next copy. Translate child alignments along with their records. Let \(T=a_j+q\). At \(a_j\) visit all child ends in increasing order, then \(b_j\). For each subsequent record visit the clipped contacts
\[
 Q_{i,e}=[\min(a_i+p_i,T),\ \max(e,b_j))
\]
in increasing end order. Return to the first child window shifted by \(q\).

CHECKED · Before clipping, \(a_i+p_i<e_i\le b_i-p_i<a_l+p_l<e_l\). Clipping preserves order and keeps contacts inside records. Comparing with the next \(j\) gives \(e_i<T+p_j\), and \(b_j<T+p_j\). Thus the last deletion reaches length below \(p_j\) before reaching the return end. The host excursion costs at most \(q\). Each other contact lies between starts \(a_i,a_i+p_i\) and ends \(e,e+p_i\). Indeed \(b_j<a_i+p_j+p_i\le a_i+2p_i<e+p_i\). On the child text visit \(Q_{i,e},[a_i+p_i,e+p_i),Q_{i,e}+p_i\) for cost at most \(p_i\). Group \(j\) was already touched. One saved budget \(p_j\) connects the short vertex to the empty word by a round trip.

## Limits

The request inequalities force \(q>p_i\), so processing by increasing period is legitimate. A different record per layer of the same child text can break the strict overlap bound. Ordinary links in [period layers](period-layers.md) do not spend host budgets.

## Tried on

- Yang–Mills (2026-12-26) · ARGUED, no direct use. Overlapping loop segments lack the common ordered lift and the two independent monotone endpoints.
- Greedy shortest common superstring conjecture (2026-12-26) · ARGUED, untested. Search for a greedy merge history whose requests from one primitive text need two incomparable host intervals. It would defeat this grouping rule.
