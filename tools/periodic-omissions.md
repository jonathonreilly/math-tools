---
name: Extremal residue witnesses for binary omissions
does: Convert a finite covering obstruction into distinct subsequential limits for a squarefree remainder problem.
use_when: Many choices have the same congruences but legality depends monotonically on their size.
kind: counting
field: Analytic number theory
status: proved
checked: Codex checked the residue compression, strict translate gain and order of sieve limits by hand.
source: https://doi.org/10.5281/zenodo.25646559 §§1–3, pp. 1–3, Theorems 1–2
found: 2026-12-26
---

## Statement

PROVED. For odd \(n\) put \(m=\lfloor\log_2 n\rfloor\). Choose distinct powers among \(2^1,\ldots,2^m\). A success leaves a positive squarefree remainder after subtracting the chosen powers. Fix \(r\ge0,\ d=r+1\). Failure for choosing \(r\) powers has density \(a\) among odd inputs. It is positive exactly if there are finitely many odd primes and a target \(x\) such that every sum of \(r\) distinct positive-exponent powers agrees with \(x\) modulo at least one of those prime squares.

Let \(\delta_d(N)\) count the fraction of failures among the first \(N\) odd inputs when choosing \(\max(m-d,0)\) powers. There is \(2^{-d}a\le b\le a\) with
\[
 \delta_d(2^h)\to b,\qquad
 \delta_d(2^h+2^{h-d})\to(2^d b+a)/(2^d+1).
\]
If \(a>0\) then \(b<a\). Otherwise \(\delta_d(N)\to0\).

## Why it works

CHECKED. Keep primes through \(B\), put \(Q=\prod_{2<p\le B}p^2\) over primes, \(T=\operatorname{ord}_Q(2)\), \(B\ge3\). Normalize omitted sums by \(2^m\). Replace each distance below the top by the earliest unused representative modulo \(T\). Congruences persist, legality improves, and only \(dT\) distances matter. In a block the threshold \((2^{m+1}-2-n)/2^m\) becomes uniform on \([0,1]\) independently of its modular counterpart. Keep one maximal admissible witness per residue.

Write \(A_B\) for the obstructed residues for choosing \(r\) powers. The first \(2^{-d}\) of a block forces omission of the top power. In the latter half the second-highest can replace it, translating the bad set by \(1/2\). If \(A_{B_0}\ne\emptyset\), its lifts ensure the first \(Q(B_0)\) translates cover all residues. Each successive translate adds at most the first difference in normalized size, hence the gain on that half is at least \((1-a_B)/(Q(B_0)-1)\), \(a_B=|A_B|/Q\). Testing one fixed subtraction keeps \(1-a_B\) bounded below by the odd squarefree product.

For \(B<p\le C\) count along each residue progression with step \(2Q\), losing at most \(\sum p^{-2}+o(1)\). Larger primes cost \(O(Q/C)\) by injectivity for each of the at most \(Q\) fixed subtractions. Take the block limit, then \(C\to\infty\), then \(B\to\infty\).

## Limits

The argument does not decide existence of the cover. The separate variance results and author Lean archives were not replayed.

## Tried on

- Erdős problem 11 (2026-12-26) PROVED density reduction at \(r=1\). Each prime gives at most one exponent class modulo its order, and CRT gives the converse. Isolated failures remain possible at density zero.
- Yang–Mills (2026-12-26) ARGUED. No direct use. There is no monotone replacement of a winding path by an earlier residue representative preserving Wilson weights.
