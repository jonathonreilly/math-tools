---
name: Variance of translated valuation windows
does: Transfer a sharp rational-approximation variance bound to visits of arbitrary measurable valuation events.
use_when: A random integer is shifted through a short interval and dependence between visits cannot be neglected.
kind: concentration
field: Metric number theory
status: proved
checked: CHECKED by Codex by verifying the fresh-prime truncation and the statement of the cited variance bound
source: https://hexagonmath.org/2612.09502v1 §5 Lemma 6 p. 10, also https://arxiv.org/pdf/2404.14628v2#page=3 Theorem 2
found: 2026-12-29
---

## Statement

PROVED using a CITED theorem. Let U be Haar uniform on the profinite integers and h a bounded nonnegative integer-valued measurable function of its prime valuations. Let N count integers j with \(1-h(U+j)\le j\le h(U+j)\). Then
\[
 EN=\lambda=2Eh,\qquad \operatorname{Var}N\le\lambda+C\lambda^{3/2}
\]
for an absolute C. Thus the count of visits to a valuation event of probability m in any even number L of consecutive shifts satisfies \(E[N(N-1)]\le(Lm)^2+C(Lm)^{3/2}\).

## Why it works

First let h depend on \(\gcd(U,D_0)\). For a multiple D of \(D_0\), write uniform \(x=(u+v)/D\) with u a uniform residue and v uniform in (0,1). At \(n=u+j\) the condition says \(|x-n/D|<h(n)/D\). In lowest terms \(n/D=a/d\) the radius parameter \(d h(n)/D\) depends only on d. The cited variance estimate requires this parameter at most 1/2. Enlarge D by multiplying \(D_0\) by a product M of fresh primes above \(2\max h\). Retain centers with \(\gcd(n,M)>1\), still a denominator condition. The parameter is now admissible. The omitted count is bounded by \(2\max h\) and has mean at most \(2(\max h)\varphi(M)/M\to0\). Pass in second mean, then approximate h by finite capped valuations. For visits take \(h=(L/2){\bf1}_S\). The exact linear coefficient disappears upon subtracting the mean.

## Limits

The cited [Koukoulopoulos–Maynard–Yang estimate](https://arxiv.org/pdf/2404.14628v2#page=3) is used at exponent 1/2. I checked its small-mean statement, not its proof. Arbitrary residue dependence need not survive reduction to denominators.

## Tried on

- Yang–Mills (2026-12-29) — ARGUED. No use seen. The translation law relies on profinite divisibility.
- Erdős's Mersenne subsum problem (2026-12-29) — §6 uses this to isolate a changed entry between two carry sequences. The rarity alone would not suffice.
