---
name: Extrema of signed partition prefixes
does: Computes every worst partial sum by retaining two extrema and one total per size and part cap.
use_when: Large parts multiply a summand by a fixed sign independently of the smaller parts.
kind: computation-to-proof
field: Enumerative combinatorics
status: proved
checked: CHECKED by Codex by separating the two consecutive blocks and reversing extrema for a negative sign. The supplied programs were not run.
source: https://doi.org/10.5281/zenodo.25653255 §8 p. 12, with the cycle expansion in §2
found: 2026-12-26
---

## Statement

PROVED for the character specialization. CHECKED general form. Order the partitions of \(n\) lexicographically by descending parts, smallest partition first. Give them real weights \(F(\nu)\) satisfying \(F((a)\cup\nu)=s_a F(\nu)\) whenever \(a>k\ge1\) and \(\nu_1\le a\), allowing the empty partition. Here \(s_a=\pm1\). For partitions of size \(n\) with largest part at most \(a\), store \((l,h,T)_a(n)\), minimum and maximum over **nonempty** prefix sums, and total. Initialize \(a=k\) by direct summation and \(n=0\) by three copies of \(F(\varnothing)\). For \(a>n\) copy the preceding cap. Otherwise put \((l,h,T)=(l,h,T)_{a-1}(n)\), \((b,c,U)=(l,h,T)_a(n-a)\). Return
\[
\big(\min(l,T+s_ab,T+s_ac),\ \max(h,T+s_ab,T+s_ac),\ T+s_aU\big).
\]
Through \(n=N\) this takes \(O(N^2)\) arithmetic after initialization, with two rows of storage.

## Why it works

CHECKED. All partitions omitting \(a\) come first. Delete one \(a\) from every partition in the following block, preserving order and permitting repeated \(a\). Every new prefix therefore starts at the old total. A negative sign swaps the extrema. For the long-column character expansion the remaining polynomial sees only multiplicities of parts at most \(k\), while a larger cycle changes the sign by \((-1)^{a-1}\).

## Limits

The first block can be expensive for growing \(k\). Count bit costs separately. Removing a part may leave the representation's stable range, so extend the weight by its polynomial formula down to size zero. The source's finite verifications are CITED.

## Tried on

- Yang–Mills (2026-12-26), ARGUED, no present use. Adding a large surface can alter the internal multiplicity along shared links. Two residual configurations with different multipliers kill this three-number recursion.
- Sundaram's conjecture (2026-12-26), CITED, worked in §8 for small fixed defects. Test any proposed new class by checking whether its largest unmarked cycle can be removed with constant multiplier.
