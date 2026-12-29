---
name: Streaming a permutation square through Lehmer digits
does: Check two coupled avoidance conditions with a finite automaton at bounded decreasing height.
use_when: The same permutation supplies both the order of extraction and the letters being extracted.
kind: counting
field: Permutation patterns
status: proved
checked: CHECKED by Codex by tracking the unread suffix and the rank adjustments
source: https://doi.org/10.5281/zenodo.25649470 pp. 3–6 Lemmas 5–7 and §2.3
found: 2026-12-26
---

## Statement

PROVED. Fix \(h\ge1\). The Lehmer codes of permutations \(\pi\) avoiding 312 with longest decreasing subsequence of length at most h and \(\pi^2\) avoiding 132 are accepted by a deterministic partial automaton with at most
\(h(2h+1)\sum_{k=0}^{h-1}h^{2k}\)
states. Thus the ordinary generating function by length is rational.

Number positions from zero. State \((p,t,Q,B)\) starts at \((0,0,\emptyset,\emptyset)\). Read \(c\in\{0,\ldots,h-1\}\), rejecting if \(p>c+1\). Set \(p=c\) and append c to both words. While Q starts with \(i<|B|\), pop i, compute \((r,U)=S(i,B)\), reject if \(t>0,\ r\ge t\), and replace \(t,B\) by \(r+1,U\). Accept at end iff \(p=0\) and Q is empty. Use
\[
 S(0,dB)=(d,B),\quad
 S(i+1,dB)=(r+[d\le r],(d-[r<d])U),\quad(r,U)=S(i,B),
\]
where concatenation is understood.

## Why it works

CHECKED. A Lehmer digit counts later smaller letters. On restoring the head, increase the returned rank by one if the tail rank r is at least d. Otherwise the removed letter was smaller than the head, so decrease its digit d by one. No unread digit changes. With unread suffix X, outstanding position requests are QX and the remaining code is BX. Ordinary decoding on positions visits \(\pi(i)\), so the output letters are \(\pi(\pi(i))\). Failure to finish detects invalid code bounds. A forbidden triple admits an adjacent crossing of its last letter's level. Hence input digits may fall by at most one for 312 avoidance, and output digits must be nonincreasing for 132 avoidance. The smaller followers of an input letter decrease, giving the height condition. A stalled queue has length at most its head digit, and a returned rank is at most \(2h-2\).

## Limits

A fixed alphabet is essential for this state bound. Recurrence certificates and the unrestricted exponential complexity bound were not checked.

## Tried on

- Yang–Mills (2026-12-26) — ARGUED, no use seen. There is no bounded delay or corresponding order code.
- Enumerating pattern-avoiding powers (2026-12-26) — ARGUED, untested for cubes. Check whether the second queue has bounded outstanding requests under the original height restriction.
