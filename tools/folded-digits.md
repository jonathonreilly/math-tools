---
name: Quadratic digits with many collisions before a cutoff
does: Compress a family of early projections while keeping every later projection injective.
use_when: A determinant needs its initial digits in a common small space and its next digit able to address each row.
kind: construction
field: Analytic number theory
status: proved
checked: CHECKED the involution, late leading coefficient and rank divisibility argument by hand. Did not audit the growing-dimensional sieve.
source: https://hexagonmath.org/2612.08114v1 §§3–4, early shifts, distinct choices and integer divisibility
found: 2026-12-26
---

## Statement

PROVED (one stage). Let \(K\ge2,\ H\ge K+1,\ R\ge1\) be integers. Use positive formal monomials with \(B\) largest and \(d\) smaller ones. For \(1\le j\le H\) take \(h=jB+v\) where \(v\) is an integer combination of the smaller monomials, coefficient bound \(R\) for \(j\le K\). Take \(m=4(d+1)R,\ Q=1000(K+1)^2(m+1)\). Use each power of two \(T\) from 1 through the first at least \(2K+1\) as a place size \(\lceil100\log(K+1)\rceil\) times. At each place \(a\), starting at zero, choose \(z_a=x_aB+q_a\) with \(1\le x_a\le T\) integral and smaller coefficients in \([-m,m]^d\cap\mathbb Z^d\). For each fixed input consider the output
\[
 \sum_a Q^a z_a(2h-(2K+3)B+z_a).
\]
For \(j\le K\) at most a fraction \((K+1)^{-8}\) of the number of strings is needed to count distinct outputs. For \(j>K\) all strings give distinct outputs, provided products of monomials are ordered multiplicatively and distinct formal product sums in the comparison survive evaluation. It suffices that distinct product monomial values are separated by a ratio greater than the coefficient 1-norm of each difference.

## Why it works

CHECKED. For early \(j\) take the first \(T\ge D=2K+3-2j\). Reflect \((x,q)\) to \((D-x,-2v-q)\). It preserves the quadratic, pairs at least \(1/2\) of the first coordinates and more than \(3/4\) of the remaining box jointly, and has no fixed point since \(D\) is odd. Repetition multiplies the savings. For late \(j\) let \(g\) be the largest monomial on which two strings differ. In the difference of products the coefficient at \(gB\) is \(\sum_a Q^a c_a(2j-2K-3+x_a+x'_a)\), where \(c_a\) is the digit difference at \(g\). The bracket is between \(r=2(j-K-1)+1\) and \(8(K+1)r\), and \(|c_a|\le4(K+1)(m+1)\). The highest differing place dominates.

In a layered construction expand the formal alphabet by \(\mathcal M_l=\alpha_l\mathcal M_{l-1}\cup\Delta_l\mathcal M_{l-1}^2\), starting at 1. Counting the number of second branches at each depth gives at most \(\prod_{i<l}(2^i+1)\) monomials. For an integer \(N\)-square array with each column \(b^K u+v\), \(u,v\) integral and all \(v\) in a common rational space of dimension \(r_0\), multilinearity forces \(b^{K(N-r_0)}\) to divide its determinant. Tiny column norms and a dominant next digit then contradict this.

## Limits

The evaluation separation and the simultaneous sieve are independent obligations. PROVED in §4 under the paper’s missing-witness assumption, any residual selected divisor meeting every stage label cannot contain an extra large prime, so its contribution is fixed. Without that assumption the space bound can fail.

## Tried on

- Yang–Mills (2026-12-26) · ARGUED. No use seen. Approximate common spaces for real observables do not give integer divisibility.
- Erdős 257 without restrictions · ARGUED. Try compressing the residual divisors as well. The first test is the rank of those contributions across columns when one additional prime is allowed.
