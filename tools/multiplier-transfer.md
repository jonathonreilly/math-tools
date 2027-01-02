---
name: Transferring a positive coefficient certificate to a new multiplier
does: Turns one positive coefficient calculation into an explicit exponent bound for a different full-support multiplier.
use_when: A single certified multiplier works but the application imposes another one or the number of variables grows.
kind: bound
field: Positive polynomials and toric geometry
status: conditional
checked: CHECKED by the reader, the coefficientwise comparison, the exponent dependence and a separate way to construct the starting certificate.
source: https://arxiv.org/pdf/2612.40499 Thm. 1.4, pp. 11–15, qualitative conclusion. The quantitative argument below is a reader extension.
found: 2026-12-26
---

## Statement

**PROVED** The paper establishes the qualitative eventual positivity in [toric-denominator](toric-denominator.md). **CHECKED** Here is a quantitative implication I derived separately. Write \(\preceq\) for coefficientwise order of real Laurent polynomials. Let \(s\ne0\) have nonnegative coefficients, \(d,h\ge0,\ e\ge1\) be integers, and suppose
\[
 -K s^d\preceq p,\qquad s^h p\succeq\delta s^{h+d},
 \qquad \alpha s^e\preceq r\preceq M s^e
\]
with \(K\ge0,\ \delta>0,\ 0<\alpha\le M\). Put \(J=\lceil h/e\rceil\). For all integers \(m\ge0\),
\[
 r^m p\succeq
 \left[\delta-(K+\delta)2^{J-1}(1-\alpha/(2M))^m\right]r^m s^d.
\]
For \(J=0\) omit the subtracted term. For \(s=\sum_{a\in A}t^a\) and finite nonempty \(A\subset\mathbb Z^n\), a positive bracket gives strictly positive coefficients on every sum of \(me+d\) letters of \(A\).

## Why it works

**CHECKED** Write \(r=u+v\) with \(u=\alpha s^e\), \(v\succeq0\). In the binomial expansion of \(r^m\), terms with \(j\ge J\) factors of \(u\) contain enough copies of \(s\) to use the second certificate. Terms with \(j<J\) have total polynomial \(B_m\). For \(J\ge1\), since \(2^{J-1-j}\ge1\) on this range,
\[
 B_m\preceq 2^{J-1}(v+u/2)^m\preceq 2^{J-1}(1-\alpha/(2M))^m r^m.
\]
The last step uses \(u\succeq(\alpha/M)r\). Charge \(-K\) on the bad terms and \(+\delta\) elsewhere, each times \(s^d\). All comparisons used for multiplication have nonnegative multipliers.

**CHECKED** A way to build the starting certificate for strictly toric positive \(p\) uses the simplex in the linked card. Lift \(p\) to a homogeneous polynomial \(P(y)\) of degree \(d\) by choosing one word per exponent. Write \(S=\sum y_a\). Choose \(\delta>0\) with \(P>2\delta\) on the normalized toric set. On the compact part of the simplex where \(P\le2\delta\), finitely many equal-word binomials \(L_i\) have no common zero by the open cover of their nonzero sets. For \(D\ge\max(1,d,2\deg L_i)\) and a large enough \(c\ge0\),
\[
 F=S^{D-d}P+c\sum_i L_i^2 S^{D-2\deg L_i}
\]
is at least \(2\delta\) on the simplex. Indeed the sum of squares has positive minimum on that compact part if nonempty. The extra terms vanish on substituting \(y_a=t^a\).

Let \(B\) bound all absolute coefficients of \(F\) divided by their degree-\(D\) multinomial coefficients. For \(N\ge D\), the similarly normalized coefficient at counts \(\gamma\) of \(S^{N-D}F\) is the mean of the normalized coefficient of \(F\) at the counts from \(D\) draws **without** replacement from \(N\) labeled balls of color counts \(\gamma\). This follows by expanding the product, with probabilities \(\prod_a\binom{\gamma_a}{\lambda_a}/\binom ND\) at counts \(\lambda\). Drawing with replacement gives \(F(\gamma/N)\). The two laws can be coupled to agree unless a ball repeats, of probability at most \(D(D-1)/(2N)\). Thus \(N\ge B D(D-1)/\delta\) ensures coefficients at least \(\delta\) times those of \(S^N\). Substitute the monomials and take \(h=N-d\). Exponent collisions preserve the inequality.

## Limits

**CHECKED** This proof gives a sufficient exponent once bounds on the displayed data are available. It does not bound the complexity of finding the correcting binomials. The estimate deteriorates if \(\alpha/M\) or the margin collapses. For a signed multiplier the two-sided comparison can fail.

## Tried on

- **ARGUED** Yang–Mills (2026-12-26) — In a proposed finite slab polynomial certificate, measure \(J,K/\delta,M/\alpha\) along the cutoffs at each fixed tolerance. Uniform bounds would make the exponent independent of the number of variables. A missing coefficient of \(r\) on the full sumset kills this comparison at once. No Wilson certificate is established. See [the shape test](../work/2026-12-25/b22/wilson.md).
- **ARGUED** Toric denominator characterization (2026-12-26) — apply this estimate to one certified positive power of a signed multiplier. A second coprime positive power can fill residue classes, but finding the initial powers remains open in general.
