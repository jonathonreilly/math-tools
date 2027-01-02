---
name: Preserving a partial divisor under almost division
does: Build an approximate divisor whose remainder fits both a prescribed budget and a small fraction of the divisor.
use_when: One can cut small pieces in an ordered monoid but cannot divide inequalities of multiples.
kind: algebraic
field: Operator algebras
status: proved
checked: CHECKED by hand, residue sums and the final cancellation
source: https://arxiv.org/pdf/2612.35685v1 §§3–4, Proposition 3.3 and Theorem 4.2, pp. 7–10
found: 2026-12-26
---

## Statement

PROVED ([Theorem 4.2](https://arxiv.org/pdf/2612.35685v1#page=10)). Work in a positively ordered abelian monoid with increasing sequential suprema. Write \(u\ll v\) if any increasing sequence with supremum at least \(v\) has a term at least \(u\). Each element is the supremum of a sequence with successive terms related by \(\ll\). Addition preserves this relation and increasing suprema. Require

- \(u'\ll u\le v\) implies \(u'+r\le v\le u+r\) for some \(r\), and \(u+w\ll v+w\) implies \(u\ll v\).
- Binary meets exist and translate by addition. Every nonzero \(a\) has \(\sup_j ja\) dominating everything and contains \(kb\le a\) with \(b\ne0\) for every positive integer \(k\).

Given nonzero \(x,t\), integers \(n,m\ge1\) and \(y_0\ll y,\ ny\le x\), there exist \(z,e\) with
\[
 nz\le x\le nz+e,\quad 0\ne e\ll t,\quad me\ll z,\quad y_0\le z+e .
\]

## Why it works

PROVED. For \(r'\ll r\) and nonzero \(a\), Lemma 3.2 peels a finite descending chain \(a=z_0\gg z_1\gg\cdots\) whose tail sum fits in \(r\) and full sum covers \(r'\). CHECKED taking \(s=\sum_{j\ge1}z_{jn}\) gives \(ns\le r\) by grouping blocks ending at multiples of \(n\), and \(r'\le ns+na\) by starting there. Dropping \(z_n\) gives \(c\ll s\le c+a\). Proposition 4.1 repeats on residuals with \((2n+1)a_i\le a_{i-1}, a_0=h\), obtaining \(nd\le r\le nd+h\) for any nonzero budget \(h\).

CHECKED final step. Replace zero \(y\) by a nonzero preliminary divisor if needed. Choose tiny \(a>0\) and \(y_0\le y'\ll y\) with \((2nm+2)a\ll y',t\), using the nonzero meet. Use the peeling bound with multiplier **one** on \(y'\ll y\). Then \(y'\le s+a\le c+2a\), so \(2nma\ll c\) by cancellation. Split \(nc+r\le x\le ns+r\), divide \(r\) with \(h=na\), and take \(z=c+d,\ e=2na\).

## Limits

No unperforation follows. I did not independently derive the peeling lemma or the operator-algebra lifting steps.

## Tried on

- Unital Jiang–Su embedding problem (2026-12-26) — PROVED application in §5 for simple infinite-dimensional unital algebras of stable rank one. Retention lets successive divisors refine previous choices.
- Yang–Mills (2026-12-26) — ARGUED no use seen. Order in a Cuntz semigroup supplies no Boltzmann weights or quantitative energies.
