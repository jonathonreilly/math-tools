---
name: Counting nearly silent phase paths by intervals and digits
does: Bound the number of integer parameters with few visits outside a small arc even without uniform expansion.
use_when: The slopes fluctuate and a later rational phase exposes consecutive low digits.
kind: counting
field: Arithmetic dynamics
status: proved
checked: CHECKED by Codex by bounding the number of children and the separation between digit arcs
source: https://doi.org/10.5281/zenodo.25649796 §5 Lemma 10 and Lemma 11(c) pp. 11–12
found: 2026-12-26
---

## Statement

PROVED, two deterministic forms. Write \(\|x\|_{\mathbb T}\) for distance to an integer, active if at least \(1/30\). Let \(W,R\ge1\) be integers.
1. On integers \(0\le m\le M\), evaluate \(x_s=\theta_s+ma_s,\ 0\le s<W\), with \(M|a_0|\le1/2,\ 0<|a_{s+1}|\le9|a_s|/4\) through s=W−1. Parameters with fewer than R active sites are covered by at most \(B=\sum_{j<R}\binom Wj4^j\) integer intervals, each having at most \(1+\lfloor1/(2|a_W|)\rfloor\) points.
2. For integers \(0\le m<4^W\) take \(x_s=\theta_s+mP_s/4^{s+1}+e_s(m)\), \(P_s\) odd and \(|e_s(m)|\le1/20\) for all s,m. At most B integers have fewer than R active sites. The source also splits into two parity classes when the initial denominator has only one factor of two.

## Why it works

CHECKED. Maintain interval image length at most 1/2. The quiet portion intersects at most one integer neighborhood, and its next image length is at most \(9/(4\cdot15)<1/2\). At most two active runs remain. Their next combined length is at most \(9/8\), so splitting into lengths at most 1/2 costs at most \(2+\lfloor9/4\rfloor=4\) children. In the second form expose base-four digits from the lowest. Higher digits contribute integers to the base phase. Four next-digit arcs are separated by at least \(1/4-2/20>2/30\), so at most one child can contain any quiet completion. Charge all other children as active, allowing the uncharged child to contain either kind of completion. Count the possible charged levels.

## Limits

Tiny final slope can erase the first bound. For the second, perturbations must be small uniformly over all unread digits. The excursion and adaptation estimates providing these conditions in the source were not checked.

## Tried on

- Yang–Mills (2026-12-26) — ARGUED, no present use. Even perfect counting for commutative phase paths would require an independent bound on their Wilson weights.
- Collatz conjecture (2026-12-26) — ARGUED, open beyond the source's typical-frequency regime. Reject a proposed extension if two or more children can remain silent indefinitely.
