---
name: Recovering three-move mex values from a Boolean window
does: Decodes every sufficiently late Grundy value using just the losing indicators in a bounded past interval.
use_when: A coarse eventual period might omit the phase of an alternating run.
kind: rigidity
field: Combinatorial game theory
status: proved
checked: Codex checked reverse coverage by inclusion-exclusion, phase use and the earliest queried position
source: https://arxiv.org/pdf/2612.36820v1 Theorems 3.1–3.2, 5.1, 6.3 and 7.1, pp. 5–11
found: 2026-12-28
---

## Statement

PROVED. In normal play on the nonnegative integers with legal subtractions \(0<x<y<z\) integral, write \(b(n)\) for the least nonnegative integer missing from the legal option values. Put \(p=1_{b=0}\) (zero at negative indices), \(H(n)=1-p(n)-p(n-x)\) for \(n\ge0\). Suppose \(p\) is periodic from \(\mu\). Set \(M=(y+z)/\gcd(x,y+z)\). For \(n\ge\mu+y+(M-2)x\) return 0 if \(p(n)\), 1 if \(p(n-x)\), and otherwise
\[
 k=\min\{j\ge0:p(n-jx)=1\},\quad r=n-(k-2)x,\quad
 b(n)=2+((k\bmod2)\mathbin{\mathrm{xor}}H(r-y)).
\]
Here \(2\le k\le M-1\). The least eventual periods coincide.

## Why it works

CITED pairing gives \(b(n)=1\) iff \(p(n-x)=1\). PROVED. From a loss \(u\), exactly one of \(u+y+z-x,u+y+z\) loses. Iteration returns to the same residue mod \(x\) within \(Mx\). Values 2 and 3 alternate along high edges, as does \(1-p(n-y)\). Their relative bit is conserved. Theorem 5.1 forces a phase-one vertex to have a low \(z\)-predecessor and successor value \(3-b(n)\) at distance \(z\). This orients high \(z\)-edges and rules out a reversed high \(y\)-edge once both a 0 and a 1 must occur among the successors. Thus a run starts at 3 exactly for a high \(y\)-predecessor.

CHECKED that last successor requirement. On the period group, losing set \(A\), moves \(S\), the union of \(A+s\) equals the complement. The union of \(A-s\) lies in it. Single and pair sizes match, and if every \(r-s\) loses then every \(r+t-s\) wins, so every \(r+t\) loses. The reverse triple intersection is therefore at least as large. Inclusion-exclusion forces reverse coverage. Apply to a high vertex and its \(x\)-predecessor, then pair. The earliest test \(r-y-x\) is at least \(n-y-(M-2)x\).

## Limits

Three sets give a positive final inclusion-exclusion sign. This argument supplies no four-move rule. I did not replay the full induction behind Theorem 5.1 or the appendices.

## Tried on

- Yang–Mills (2026-12-28) · ARGUED. No use seen. There is no deterministic bounded return or binary label for transfer eigenstates.
- Ward's three-move period conjecture (2026-12-28) · ARGUED. Reduce a proposed period to checking a Boolean cycle and excluding each prime-factor shortening. The recurrence only needs the last \(z\) Boolean values. A smaller repeating Boolean block immediately defeats the proposed least period. The uniform classification mentioned on p. 3 remains untested here.
