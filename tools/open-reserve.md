---
name: Reversible repair through an uncovered clique
does: Complete a near triangle decomposition with a short decoding record by moving defects into a reserved clique.
use_when: A partial triple system leaves a dense reserve and a clean pool of helper vertices.
kind: construction
field: Design theory
status: proved
checked: Switch reversibility, majority count, deficit arithmetic and decoding (Codex, by hand)
source: https://hexagonmath.org/2612.08276v1 §7 Lemma 7.1 pp. 25–27 and §8.4
found: 2026-12-26
---

## Statement

PROVED using a CITED dense triangle decomposition theorem. Partition $n\equiv1,3\bmod6$ vertices into ordinary vertices and a reserve of sufficiently large size $H$. Take edge-disjoint triangles in $K_n$. All reserve pairs must be uncovered. Of the uncovered edges, let $m\le4\cdot10^{-5}H^2$ meet ordinary vertices. Every ordinary vertex has uncovered degree at most $H/100$, and a fixed $\lfloor H/5\rfloor$ reserve vertices have no uncovered ordinary neighbor. Then at most $30m$ path switches and insertions suffice before one dense completion inside the reserve. The initial packing can be recovered from the result and the fixed sets with $O(H^2+(m+1)\log n)$ bits.

## Why it works

Call the uncovered graph the leave, with neighborhoods $U$. Two anchors' link matchings (omit their common triple) pair the endpoints in $U(a)\triangle U(b)$ outside the anchors by alternating paths. Swap anchor names along one path. Only the two endpoints change leave incidence and the same starting endpoint reverses it, however long the path. A strict majority of good endpoints contains a paired pair.

Put $s=\lceil\sqrt{m+H}\rceil$ and measure each reserve vertex's deficit from full internal leave degree. Switch ordinary edges against clean helpers of deficit at most $s$. If a helper acquires a cross edge, a second helper and a majority pair allow a switch and triangle insertion moving that edge outside the clean pool. Retire helpers above $10s$. The first phase costs at most $5m$ operations and $14m$ total positive deficit increments. For excess above $10s$, switch against a reserve vertex of deficit plus cross degree at most $s$. Its exclusive reserve neighbors outnumber the bad endpoints, so one transfer lowers total excess. At an ordinary vertex $v$ with two remaining neighbors $a,b$ in the reserve choose another light helper $t$. A majority pair in $U(t)\cap U(a)\cap U(b)$ inside the reserve outside $U(v)$ gives new leave edges $vp,vq$ by switching $v,t$. Insert $vap,vbq$. Restore the deficit cap.

CHECKED. Ordinary degrees are even, so at most $m$ pair steps at three operations and eight further deficit units each suffice. At most $22m$ balancing transfers are needed, giving $5m+3m+22m$. Since $s/H\le0.0064$ eventually, the final minimum degree exceeds $0.93H$ and the remaining edge count is divisible by three. Tag the triangles inserted in the final decomposition with a bit each, then reverse the short switch log.

## Limits

The threshold is not made effective. The paper invokes Barber–Kühn–Lo–Osthus and Dross for completion. I did not check those theorems or all asymptotic counting estimates. The clean helper pool is an extra input.

## Tried on

- Yang–Mills (2026-12-26) — ARGUED. No direct use seen. An alternating path can be encoded cheaply while still incurring arbitrarily large action cost.
