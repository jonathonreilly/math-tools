---
name: Boundary partners in a singleton-free dissection
does: Force six exceptional squares when both board dimensions vanish modulo the tested modulus.
use_when: A sparse defect set has no singleton row or column and no two pieces have equal lengths.
kind: counting
field: Discrete geometry
status: proved
checked: Codex checked the five-piece exclusion including the even-modulus case by hand
source: https://hexagonmath.org/2612.05700v1 §4, Lemma 4.1 and Theorem 4.2, pp. 4–5
found: 2026-12-22
---

## Statement

PROVED. Tile a positive integer \(W\)-by-\(H\) rectangle by at least two axis-aligned squares of distinct positive integer sides and integer corners. If their gcd is 1 and \(m\ge2\) divides \(W,H\), at least six tile sides are not divisible by \(m\).

## Why it works

CHECKED. The exceptional set is nonempty. In each unit row or column its sides sum to zero modulo \(m\), excluding singletons. The largest exceptional square of side \(i\) needs distinct partners \(a,b\) at its first and last columns, since no other exceptional side is as long. The first and last rows need two more \(c,d\), disjoint from those partners because simultaneous projection overlaps would force interior overlap.

If these five exhaust the set, all four partners have residue \(-i\). The column spans of \(a,b\) cannot intersect, since the overlap would meet \(i\) and neither row partner and have sum \(-i\). If \(2i\equiv0\), the modulus divides twice every side, hence \(m=2\). Five odd squares contradict area modulo four on an even-by-even board. Otherwise each column through \(c\) misses \(i\) and meets at most one of \(a,b\). Without \(d\) its sum would be \(-i\) or \(-2i\), impossible. Interchange \(c,d\) to force identical column spans and equal lengths.

## Limits

The two divisibilities are essential to this proof. A separate residue argument is needed for square boards coprime to the prime. The stronger eight-exception statement for all primes is conditional or computational in the source. I did not check the enumeration or replay Lean.

## Tried on

- ARGUED — Yang–Mills (2026-12-22), no direct use. Closed surfaces also lack some singletons, but repeated local lengths and unbounded multiplicity defeat the distinct-partner step.
- ARGUED — the paper's seven-deletion question. Try endpoint partners at the two largest exceptional squares, then test which partners can coincide.
