---
name: Balancing star swaps with one unit of quotient rotation
does: Constructs a Hamilton cycle with a prescribed cyclic colour symmetry using neutral blocks and one exceptional detour.
use_when: Two fixed symbols can select representatives and opposite-parity ends can be joined within each layer.
kind: construction
field: Combinatorial Gray codes
status: proved
checked: Codex checked the quotient voltage, parity necessity and the block recursion by hand.
source: https://doi.org/10.5281/zenodo.25647359 §§2–4, Theorem 3, pp. 2–4.
found: 2026-12-26
---

## Statement

PROVED. On permutations of \(n\ge6\) letters in a centre and \(m=n-1\) cyclic leaves, allow swaps of the centre with any leaf. Let \(t^m=1\) on the letters and let \(t\) fix two distinct letters \(M,N\). The map \(f\) applying \(t\) and advancing all leaves one place preserves some Hamilton cycle iff \(\operatorname{sgn}t=(-1)^{n-2}\). Each such cycle uses each leaf \(n!/m\) times.

## Why it works

CHECKED. The leaf position of a fixed letter makes the action free. A symmetry of order \(m>2\) on a cycle is a rotation, necessarily through a multiple of \(n!/m\) steps, even. Thus it preserves parity. For sufficiency normalize \(N\) to leaf zero. Ordinary swaps have zero rotation. With \(N\) central there is one extra vertex \(H\) per orbit of \(g\), the cycle of the remaining slots (centre first) combined with \(t\). Traversing \(a,H,g^ja\) adds \(-j\bmod m\).

PROVED in §3. Index by permutations \(u\) of the other \(k=n-2\) letters. Put \(A_u=(M,u),B_u=gA_u,C_u=\) the centre–last swap of \(A_u\). Along a path of last-slot swaps, use \(A_aH_aB_a,B_bH_bA_b,C_bC_c\) then recurse at \(c\). At four indices end instead after \(C_c\) with \(C_dA_dH_dB_d,B_cH_cA_c\). This omits just the initial \(C_a\) and costs zero total rotation. A full block uses \(A_bH_bB_b,B_aH_aA_a,C_aC_bC_c\), then recurse at \(c\) with the first construction. Splice using Hamilton paths of opposite-parity ends in the other layers. Reserve one \(g^2 A_x,H_x,A_x\) and a forward passage at a neighbour. They add \(2-1=1\). Repeating the lifted circuit \(m\) times therefore visits all representatives and cycles each edge through all colours.

## Limits

The short paths need four or six indices. The sign condition alone outside these hypotheses is not asserted. I did not replay Lean or exhaustively check all exceptional small cases.

## Tried on

- Yang–Mills (2026-12-26) — ARGUED, no use seen. A transitive cycle balances occurrences, with no estimate of their Boltzmann weights.
- Balanced multiset star Gray codes (2026-12-26) — ARGUED, untested. Check freeness and parity of layer endpoints first. Repeated letters can destroy both.
