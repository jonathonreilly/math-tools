---
name: Two-sided enumeration by the first covered prefix
does: Cover feasible pairs of binary assignments by a polynomial number of full assignments on one side or the other.
use_when: Every pair of small coordinate sets admits an incompatible pair of patterns, but neither side has bounded shattering dimension alone.
kind: counting
field: Graph algorithms and VC theory
status: proved
checked: Codex checked the first-exit logic and the reduction for coincident common neighbors.
source: https://arxiv.org/pdf/2612.40639#page=5 §3, Lemmas 3 and 5, Claim 6, pp. 4–7
found: 2026-12-26
---

## Statement

**PROVED** inside Lemma 5. **CHECKED** abstract statement. For disjoint finite coordinate sets \(A,B\), feasible pairs belong to \(\{0,1\}^A\times\{0,1\}^B\). Fix \(s\ge1\). For every \(s\)-set \(T\subset A,W\subset B\) one is given patterns \(\alpha_{T,W},\beta_{T,W}\) which no feasible pair extends simultaneously. In \((|A|+|B|+2)^{O(s)}\) time output two lists of full one-sided assignments such that every feasible pair has its left member on the first list or its right member on the second. With an extension oracle on either full side this decides feasibility.

## Why it works

If one side is smaller than \(s\), list it exhaustively. Otherwise order \(A\). For each \(W\) enumerate all prefixes avoiding every \(\alpha_{T,W}\) in the prefix. Grow one bit at a time. No \(s\)-set is shattered, so Sauer–Shelah (CITED) bounds the count at length \(r\) by \(\sum_{j<s}{r\choose j}\). Union these lists over \(W\) and all lengths. Output its full left assignments.

Inspect each one-bit extension first leaving this union. For every \(W\) the new prefix realizes some \(\alpha_{T,W}\). Pick one and forbid its paired \(\beta_{T,W}\) on \(B\). Enumerate all avoiding right assignments by the same argument. **CHECKED.** Any feasible left member missing from the first list has a first exit because the empty prefix belongs to the union. Its right partner survives that exit's entire set of prohibitions. Testing the right side alone suffices.

## Limits

For list 3-colouring in diameter two, fix adjacent colors 1,2. Exclusive neighborhoods have palettes 23 and 13. Pair their \(s\) chosen vertices. An adjacent pair forbids 3,3. Otherwise prescribe a missing pattern on their common neighbors, using inconsistent values for repetitions. Force colors 1,2,3 by the ordered pairs (2,3),(3,1),(2,1), respectively. A full side fixes a closed neighborhood, leaving at most two colors per remaining vertex and hence a 2-SAT test. This reduction needs the missing patterns supplied by [the collision construction](collision-quotient.md). Large fixed \(s\) makes the bound impractical.

## Tried on

- Yang–Mills (2026-12-26) — ARGUED, failed for exact binary restrictions of positive Wilson weights. Every pair of positive-volume cylinder patterns on disjoint free links has positive probability at finite coupling, so the hard exclusion oracle is absent.
- Constraint satisfaction with few colors (2026-12-26) — open transfer to other bounded-diameter list problems when fixing either side admits a polynomial extension oracle.
