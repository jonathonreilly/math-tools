---
name: Breaking a large-sieve endpoint by repeating short factors
does: Force a hypothetical extremizer to saturate every factor and then move one factor into a strict Gram range.
use_when: A second moment is borderline, but products with repeated or omitted factors obey the same length-dependent estimates.
kind: bound
field: Analytic number theory
status: proved
checked: CHECKED by Codex for the exponent inequalities, including zero lengths, the long-factor case and both strict gaps.
source: https://github.com/openai/math/blob/25d68c071b/preprints/An-unconditional-first-moment-for-cubic-Gauss-sums-September-25-2026/paper.pdf §3, varying the product length and the two exceptional moment ranges
found: 2026-12-26
---

## Statement

**PROVED mechanism.** The following system of limiting exponents is impossible. Fix finitely many $0\le a_i<1$, $\sum a_i=1$, $v_i\le a_i$, and $r\ge0$. Interpret these as lengths $Y^{a_i+o(1)}$, sizes $Y^{v_i+o(1)}$ on $Y^{r+o(1)}$ common rows. Suppose $r+2\sum v_i\ge7/3$. For all fixed nonnegative integer multiplicities $k_i$ with $z=\sum k_i a_i\in[1/2,2]$, assume
$$r+2\sum k_i v_i\le 2/3+5z/3.$$
For a repeated single factor with $4/3<z<2$, assume also the Gram bound
$$2\sum k_i v_i-z\le\max\{z-r,\ (z+\max(1,2-2z/3)-r)/2\}.$$

## Why it works

**CHECKED.** Put $d_i=v_i-5a_i/6$. All ones gives equality. Adding one copy forces $d_i\le0$, removing one gives $d_i\ge0$ if $a_i\le1/2$. This includes $a_i=0$. At most one factor remains. Omit it and repeat a positive short factor until the length reaches $1/2$, giving $r\le2/3$. The original lower bound now forces $d_i=0$ for all and $r=2/3$. A positive short $a\le1/2$ has an integer multiple strictly between $4/3$ and $2$. For this product the Gram left side is $2z/3$. It beats the diagonal by $(2-z)/3$ and the second term by $(3z-4)/6$ up to $3/2$, then by $(z-1)/6$.

**PROVED bridge.** The paper obtains the [Gram input](cubic-gram.md) by deleting the common divisor of two squarefree cubic conductors and applying Poisson to the remaining primitive nonprincipal quotient. For row length $P$ and smooth radial length $Z$, the sum of squared off-diagonal correlations per row costs $\ll_\epsilon(PZ)^\epsilon Z(P+(P^3/Z)^{2/3})$. Cauchy on the chosen rows gives the second term above at $P=Y^{1+o(1)},Z=Y^{z+o(1)}$. The underlying cubic sieve is CITED. I checked the exponents, not all transform uniformities.

**PROVED second configuration, CHECKED algebra.** With the same $a_i,v_i$ put $v=\sum v_i$. Suppose instead $r\le2/3$, $r+4v\le4$, $r+2v\ge7/3$ and for every positive $a_i$ the ordinary repeated-factor bound $r+2(v+v_i)\le z+\max(4/3,z)$ holds with $z=1+a_i$. These hypotheses are also impossible. The first three force $r=2/3,v=5/6$. Since zero lengths have $v_i\le0$, some positive length satisfies $v_i\ge5a_i/6$. Repeating it gives $r\le\max(4/3,z)-2z/3<2/3$ for $1<z<2$. This branch needs no Gram improvement.

## Limits

Select a limiting subsequence before choosing multiplicities. No effective exponent follows without a uniform range. A single factor of length exponent one needs a different argument, smooth functional-equation duality in the paper. Products must remain admissible with independent coefficients on the same rows.

## Tried on

- Yang–Mills (2026-12-26) — ARGUED, no direct use yet. Taking powers of overlapping loop observables changes the coefficient class. Check whether a nontrivial off-diagonal Gram bound survives repetitions before doing any exponent optimization.
- Lindelöf hypothesis (2026-12-26) — ARGUED, untested on long Dirichlet polynomials. Find an interval where the repeated-factor Gram bound strictly beats the ordinary moment envelope.
