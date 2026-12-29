---
name: Counting failures along nested sets in two parameters
does: Bound the number of positions where a positive share of heights fail stability or density tests.
use_when: Exceptional labels recur a bounded number of times but the sets carrying them keep growing in both directions.
kind: counting
field: Time-frequency analysis
status: proved
checked: CHECKED by Codex, two telescoping sums, entry-rank charge and the last-position boundary condition
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/An-L3-bound-for-the-trilinear-Hilbert-transform-October-5-2026/paper.pdf §8, entry rank and bad-density chains
found: 2026-12-26
---

## Statement

**PROVED** Use positions \(1\le i\le N\) and heights \(0\le h\le J\). Let nonempty sets \(P_{ih}\subseteq C_{ih}\) have size at most \(M\ge1\), be increasing in \(h\), and satisfy \(C_{ih}\subseteq P_{i+1,h}\) for \(i<N\). Each element belongs to at most \(B\) exceptional sets \(X_i\). At fixed \(i\), each element outside \(X_i\) belongs to at most \(A\) of the sets \(Y_{ih}\). Fix integers \(1\le\Delta\le J\) and \(0<\delta,\beta<1\).

A height fails at \(i\) if \(h<\Delta\), or the floors of the base-1.1 logs of \(|P_{i,h-\Delta}|\) and \(|C_{ih}|\) differ, or the fraction of \(C_{ih}\) in \(X_i\cup Y_{ih}\) exceeds \(\beta\). Put \(L=\lfloor\log_{1.1} M\rfloor,\ H=\sum_{r=1}^{\lfloor M\rfloor}1/r,\ Q=\Delta(L+1)+AH/\beta\). If each position fails at more than \(\delta(J+1)\) heights and \(J+1\ge 2Q/\delta\), then
\[
 N < 2(L+BH/\beta)/\delta .
\]

## Why it works

**CHECKED** In any increasing chain order the elements by first appearance. Each appearance of rank \(r\) has weight at most \(1/r\) in the ambient fraction. Sum \(Y\setminus X\) in height at fixed position and \(X\) in position at fixed height. This costs at most \(NAH+(J+1)BH\) before dividing by \(\beta\). Write \(p,c\) for the two floor-log arrays at the same height. The indicator of mismatch is at most
\[
 (p_{ih}-p_{i,h-\Delta})+(c_{ih}-p_{ih}).
\]
The first sum costs \(N\Delta L\) by counting increments, the second \((J+1)L\) by nesting across positions. Include \(N\Delta\) initial failures. Compare \(NQ+(J+1)(L+BH/\beta)\) with the assumed lower count.

## Limits

**CHECKED** Require \(P_{Nh}\subseteq C_{Nh}\) too. The printed chain has an \(i<N\) qualifier, so this endpoint is made explicit here. If it were dropped, the last difference could be negative. For non-nested sets of fixed size one, use a fresh exceptional element at every position. Then even \(B=1\) permits arbitrarily long chains.

## Tried on

- **ARGUED** Yang–Mills (2026-12-26) · Untested. In a nested list of discarded boundary channels this could count scales where many labels have poor estimates. Reject if one channel stays exceptional through arbitrarily many refinements, or if population fractions give no mass control. Neither requirement is established.
