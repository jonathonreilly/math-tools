---
name: Ordering periodic window walks and recovering a spare period
does: Split a circulation into primitive layers preserving all edges and find a cross-layer contact while reserving one period of cost.
use_when: Closed walks wind several times over a common text and a budget must pay both for a join and for opening a cycle.
kind: construction
field: String algorithms
status: proved
checked: CHECKED by Codex by counting vertical edges, deriving both stopping inequalities and verifying the target-block charge. Full implementation not tested.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/A-Polynomial-Time-2-Approximation-for-Shortest-Common-Superstring-September-24-2026/paper.pdf §§3–6, ordered layers, collective link, threshold search and opening cycles.
found: 2026-12-26
---

## Statement

PROVED · In the substring circulation of [period-brackets](period-brackets.md), read appended letters of each nonempty closed walk cyclically in both directions. Align walks whose texts agree up to translation, with least period \(p\). A walk costing \(d p\) appends \(d p\) letters per turn. The group splits into \(\sum d\) layers of cost \(p\) with exactly the old edge multiset. Each layer at start \(x\) visits all windows \([x,e)\) with \(f_i(x)=z_i(x-1)\le e\le l_i(x)=z_i(x)\), then deletes the first letter. Here \(x\le f_i(x)\), \(z_i(x+p)=z_i(x)+p\), and layers are pointwise ordered.

Fix a start \(t\), top first end \(H\), and top \(n\ge1\) layers such that \(H>t+np\) and all other layers in this group have last end below \(H-np\) at \(t\). Stop at the first \(k\ge1\) with at most \(k\) layers having \(l_i(t)\ge H-kp\). Then \(k\le n\). For the bottom \(L\) of the top \(k\),
\[
 H-l_L(t)\le(k-1)p,\qquad f_{\rm top}(x)-l_L(x)\le kp\quad\text{for all }x .
\]
The top \(k\) can be joined for cost at most \((k-1)p\). There is an actual window \([a,b)\) on a different alignment agreeing with the top text and containing \([t,H-kp)\). If \(l_L(a)+kp\ge b\), they can instead all attach there for cost \(kp\).

## Why it works

CHECKED · For each original exit end \(Z(x)\) sort all \(Z(x+jp)-jp,\ 0\le j<d\), together across walks at each \(x\). Sorted entries cannot exceed corresponding exits. The number of vertical steps over height \(e\) equals the number of entries at most \(e\) minus exits at most \(e\). This preserves all edge labels. The previous failed stopping test gives the first inequality, with \(k=1\) immediate. Translate any \(x\) into \((t-p,t]\) for the second. Growing from the lowest last end to the highest first end when needed touches the band. Return to the initial window translated by \((k-1)p\). Nondecreasing starts and ends cost just the total end increase, by deleting then appending, using the empty word across gaps.

PROVED · A word is recorded if a visited window contains it. Count modulo the turn using the unique up-step reaching its right end. Telescoping gives precisely its forced multiplicity. At the stopping threshold only \(k\) copies can be aligned identically, whereas the period rule gives \(k+1\) unblocked copies. On an unblocked copy remove the nearest left mismatch before any right mismatch can enter. This gives the actual matching window. To attach, follow the ordered crossings of height \(\max(b,f_{\rm top}(a))\) from that record to its \(kp\)-translate.

For a cycle of planned links the paper chooses a source with lexicographically greatest forward rotation. A distinct target of period \(q\) cannot match \(q\) letters starting there, since repeating this prefix would equal the source or beat its maximum. The link can thus visit a word of length at most \(q\). On a nonsingleton cycle keep this link and omit the **target's** outgoing link. Joining its layers internally saves precisely the budget needed for the short trip to the empty word.

## Limits

The stopping conclusion uses forced counts. Arbitrary circulations get only the sorting statement. Requests failing the collective and individual link tests use the separate host construction in §4, with a strictly larger host period. Single-node cycles use a short record within the same group.

## Tried on

- Yang–Mills (2026-12-26) · ARGUED, no direct use. Sorting preserves local edges but can change how representation indices are contracted through a crossing. Test the trace of two noncommuting holonomies against the product of separate traces.
- Greedy superstring conjecture (2026-12-26) · ARGUED, untested. Compare the first greedy cycle with this spare-period bound. A nonmonotone contact order would block this particular accounting.
