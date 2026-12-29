---
name: Translating only genuine additive collisions
does: Bounds solutions of a short reciprocal-square congruence by packing their nondegenerate fourth moments into disjoint translation windows.
use_when: A whole-interval moment loses on repeated entries and exceptional primes vary with each tuple.
kind: counting
field: Analytic number theory
status: proved
checked: Codex checked injectivity, sparsity absorption and the exceptional-prime accounting by hand.
source: https://doi.org/10.5281/zenodo.25646957 §§3–4, inequalities (2)–(4) and Lemma 4, pp. 5–11.
found: 2026-12-26
---

## Statement

PROVED (packing step). Take positive integers \(Q,W,H\), prime \(v>2W\), \(q=v^2,\ 8Q^2W<q\), and \(v\nmid t\). For a set of \(r\) primes \(2Q<u\le QW,\ u\ne v\) choose \(1\le h_u\le H\) integral with \(h_u u^2\equiv t\bmod q\). Let \(M\) count ordered quadruples in \([1,2W]^4\) with at least three distinct coordinates, together with \(0\le a<q\) making all denominators units and
\[
 (n_1-a)^{-2}+(n_2-a)^{-2}\equiv(n_3-a)^{-2}+(n_4-a)^{-2}\pmod q.
\]
Then \(QW r^4\le16384Q^5WH^2+32HQ^3M\).

## Why it works

CHECKED. For each \(Q<l\le2Q\), partition by \(u\equiv fq\bmod l\) with reduced \(f/l\) in \((0,1)\). In a part of size \(b\), Cauchy on sums of two \(h\)'s gives \(b^4\le2H(16b^2+G)\) where \(G\) counts additive collisions using at least three entries. Absorb to get \(b^4\le1024H^2+4HG\) **before** enlarging the set. For \(0\le d<W\), take \(a=\lceil fq/l\rceil+d,\ n=(u-fq)/l+a\). Reduced fractions differ by at least \(1/(4Q^2)\), so \(a\) recovers the part and \(d\). All \(n\) fit the short interval. This injects \(W\) copies of all collisions into \(M\). Use \(r^4\le(2Q)^3\sum_f b^4\) and sum over \(l\).

## Limits

PROVED in Lemma 4 that the reduced rational numerator has simple roots for the stated pattern, via elimination and descent. I did not verify the entire descent. Given simplicity, for fixed tuple its nonzero resultant has polynomial height, hence only boundedly many prime divisors in \((V,2V]\) for \(V\ge2W\). At these allow \(6v\) lifts, elsewhere six. Average over primes **after** fixing the tuple. A multiple-root family would defeat this step.

## Tried on

- Yang–Mills (2026-12-26) — ARGUED, no use seen. There is no short congruence identifying a translated configuration.
- Squarefree pairs with variable shift (2026-12-26) — PROVED for the intermediate range in the source. For higher moments first test whether multipole numerators acquire repeated roots.
