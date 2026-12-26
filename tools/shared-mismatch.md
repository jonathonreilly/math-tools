---
name: Let the outer witness select every inner search list
does: Use one dense choice of a first message to shorten all costly follow-up games simultaneously.
use_when: One player controls many legal witnesses and knows the possible future positive inputs before an adversary chooses a branch.
kind: counterexample
field: Communication complexity
status: proved
checked: Codex checked the disperser union bound, branch orientation and bit accounting.
source: https://arxiv.org/pdf/2612.41222v1, pp. 4–9, Lemma 5.1, Figure 7 and §§7–8
found: 2026-12-26
---

## Statement

PROVED. For \(N=2^r,\ r\ge1,\ 0<\delta\le1\) there exist fixed lists \(J_i\subseteq[N]\) of size at most \(\lceil8r/\delta^2\rceil\) such that for any \(S_0,S_1,\ldots,S_m\subseteq[N]\), \(m\le r\), all of size at least \(\delta N\), more than half the \(i\in S_0\) have \(J_i\cap S_j\ne\emptyset\) for every \(1\le j\le m\).

Application with fixed \(\delta=1/400\). Let \(C\) be a binary linear code of length \(N\), distance at least \(\delta N\), specified by \(N/2\) parity checks of width at most 12. Let \(T\) map \(r\)-bit addresses into \(C\), and \(F(a,x)=1[x\ne T(a)]\). For the function obtained by applying \(F\) to each of \(N+r\) rows and then to the results, the deterministic positive-versus-negative input difference game costs at most \(3r+O(\log r)\) bits. Yet for some such tables the single function needs depth \(2r-O(\log r)\) or more in the fan-in-two De Morgan model.

## Why it works

CHECKED sample each list independently with replacement. Any fixed \(\lceil\delta N/(2r)\rceil\) lists miss a fixed dense set with probability at most \(e^{-4N}\), beating \(4^N\) choices. Union over the \(m\) possible continuations now discards less than \(\delta N/2\) first indices.

In a full inner game the positive player sends the address. If the two addresses differ, the other player names a differing address bit. Otherwise the negative player's data are the known table row and the positive player can name a mismatch. The larger cost is \(2r+O(1)\).

For the outer game, a positive player outside the code sends a violated check and its bits. Different address weights permit sending the address directly. Both branches cost \(r+O(\log r)\) before a full inner game. Otherwise choose an outer mismatch indexing a good list for every positive address row with codeword data, and send its index and bit. If the other bit differs, play the full inner game there. If it matches, the addresses must differ. Equal weights force an address position positive for the first player and negative for the second. After the outer address is sent and this row named, the restricted inner game uses a violated check or a mismatch rank in the known list with the mismatching bit. If that bit agrees with the opponent's data, send the inner address and locate a differing address bit. This costs \(r+O(\log r)\) for the inner game.

CHECKED the counting step. The checks leave dimension at least \(N/2\), so there are at least \(2^{N^2/2}\) tables giving distinct functions, since the unique rejecting word at each address recovers the row. Depth \(d\) unfolds to a formula with at most \(2^d\) leaves. Its shape, gate labels and literals use \(O(2^d\log(N+r))\) bits. Counting forces \(2^d\gtrsim N^2/\log(N+r)\) for some table. The protocol works before this table is chosen.

## Limits

Existential public lists. The code distance is needed for both levels, and the positive-side orientation is essential. The source counts tables separately and uses the CITED Karchmer–Wigderson correspondence. I did not recheck Appendix A's code construction.

## Tried on

- Yang–Mills (2026-12-26) ARGUED, no direct gap use. A cover of many branches does not bound their signed total weight.
- KRW composition problem (2026-12-26) — PROVED in this source for the negative near-additivity result. ARGUED the test for weaker variants is whether the same witness can cover further levels without shrinking the admissible set.
