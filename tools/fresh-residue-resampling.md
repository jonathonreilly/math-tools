---
name: Resampling large prime residues outside a prescribed set
does: Replace unused congruence tests under a signed progression expansion by independent Bernoulli variables with negligible moment error.
use_when: Large moduli make direct joint equidistribution implausible but each prime sees few residues in the expansion.
kind: comparison
field: Probabilistic number theory
status: proved
checked: CHECKED by Codex — derived the monomial comparison, the independent-copy estimate and the second-moment error
source: https://github.com/Javilop/erdos-826-divisor-envelopes/blob/7caecea0a11c657ed762dfb1facb685b8a514a55/paper.pdf §§5–6 pp. 7–10, especially Lemma 4 p. 8
found: 2026-12-26
---

## Statement

PROVED for the polynomials of Lemma 4. CHECKED general form of the same proof. Give integers in $[X,2X]$ nonnegative weights $w(n)=\sum_\alpha c_\alpha\mathbf1_{n\equiv v_\alpha\bmod D_\alpha}$ with $Z=\sum_n w(n)>0$, $D_\alpha\ge1$ and $\sum|c_\alpha|\le ZX^{-\eta}$ for fixed $\eta>0$. Put $T=\log X,\ Y=\exp(T^{2/3})$. At any subset of primes $Y<p\le X$ form
$$ B_p=\{v_\alpha\bmod p:p\mid D_\alpha,\ c_\alpha\ne0\},\qquad |B_p|\le T^A $$
for fixed $A$. Test one or two distinct residues per prime outside $B_p$.

Let $U$ be a multilinear combination of products of these hit indicators and congruence indicators on moduli coprime to the tested primes, with absolute coefficient sum $\le X^\delta$ for fixed $\delta<\eta$. Assume $\mathbb E|U|^2\le T^C$ in both the refreshed model below and the independent model, for fixed $C$. Replacing every tested hit by an independent Bernoulli variable of mean $1/p$, independent also of $n$, changes its expectation under $w/Z$ by $o(T^{-100})$. All other indicators still use $n$.

## Why it works

CHECKED. Conditional on $n$, retain a tested prime's residue if in $B_p$, otherwise resample it uniformly in the complement, independently across primes. For a compatible monomial the refreshed probability averages over all allowed assignments of its prescribed residues. A weight term sharing a tested prime of the monomial vanishes for every such assignment. Otherwise the Chinese remainder theorem gives an interval count changing by at most one, with the other congruences fixed. An impossible pair of hits stays impossible in this step. Thus the polynomial's error is at most $X^{\delta-\eta}$.

Couple refreshed and independent indicators conditionally prime by prime. At a resampled prime the total variation cost is $O((1+|B_p|)/p^2)$, including the independent double hit. At a retained prime it is $O(1/p)$. Take an independent copy $n'$ and use Cauchy–Schwarz within each prime and across primes to obtain
$$
\sum_p\frac{\Pr(n\bmod p\in B_p)}p
\le\left(\sum_p |B_p|/p\right)^{1/2}
\left(\sum_p\Pr(n\equiv n'\bmod p)/p\right)^{1/2}.
$$
The first sum is $O(T^A\log T)$. Distinct integers have $O(T)$ prime divisors of their difference. The diagonal costs at most the largest atom $X^{-\eta}$. The second sum is $O(T/Y+X^{-\eta}\log T)$. Hence the probability of any mismatch is $O(Y^{-1/3})$ and its expectation cost is $O(T^{C/2}Y^{-1/6})$.

## Limits

ARGUED. Without moment control a rare mismatch may dominate a polynomial. The paper controls polynomials for exact hit counts with caps by $6^t$ for $t$ actual hits. Bounded expected hits per band and total mean $O(\log T)$ then suffice. A general weight may have no expansion of small enough coefficient mass. No total variation claim is made for the original law and arbitrary tests.

## Tried on

- Yang–Mills (2026-12-26) · ARGUED. No direct use seen. Conditional resampling of a shared Wilson link would have to preserve gauge constraints and give a summable cost. Adjacent plaquettes share the same link, so independent replacement has no such evident estimate.
- Erdős–Straus shift bounds (2026-12-26) · PROVED ingredient of a converse for a restricted class of weights. Existence of exceptional centers of vanishing probability is left open.
