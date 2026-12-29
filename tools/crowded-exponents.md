---
name: Bounding clustered exponents by interpolation and valuation slopes
does: Turns many near-equal exponent divisibilities into an integer identity with too few possible valuation slopes.
use_when: Several coprime divisors have the same leading coefficient times closely spaced powers minus one.
kind: counting
field: Diophantine analysis
status: proved
checked: Codex checked the congruences, degree cutoff, slope count and lcm obstruction by hand. No verification of the entire abundancy estimate or imported height estimates.
source: https://doi.org/10.5281/zenodo.25648327 §8.2 Lemma 8.2, pp. 15–16
found: 2026-12-26
---

## Statement

**PROVED** in an asymptotic range in the paper. **CHECKED · finite sufficient conditions.** Let \(r\) be prime, \(u,k,H,F\) positive integers with \(r\nmid u\), and \(C\in\mathbb Z\). Suppose \(n\ge1\) distinct \(k_i=k+d_i,\ 0\le d_i\le H\) give pairwise coprime \(t_i=ur^{k_i}-1>1\), all dividing \(r^F+C\). Write \(F=\ell_i k_i+a_i\) with \(|a_i|\le k_i/2\). Use one sign of the \(a_i\) at a time for economy. Put
\[
 \ell=\max_i\ell_i,\quad b=\max(0,-\min_i a_i),\quad x=ur^k,\quad
 z_i=r^{-d_i},\quad y_i=r^{a_i+b}u^{\ell-\ell_i},\quad c=-Cr^bu^\ell.
\]
Let \(D=\prod_i\prod_{j\ne i}|r^{d_j}-r^{d_i}|\) and let \(\deg Q<n,\ Q(z_i)=D y_i\). Write \(\|Q\|_1\) for the sum of absolute coefficients. If for an integer \(s\ge0\)
\[
 |Q(x)|+D|c|<\prod_i t_i,\quad \|Q\|_1\le x/2,\quad
 2D|c|<x^{s+1},\quad \min_i\ell_i>s,\quad (k/H)^3>2F ,
\]
then \(n\le s+2(s+1)\).

## Why it works

**CHECKED.** Lagrange factors \(r^{d_i}(r^{d_j}T-1)/(r^{d_j}-r^{d_i})\) give integral coefficients after clearing by \(D\). Since \(r,u\) are units modulo \(t_i\), \(x\equiv z_i,\ y_i\equiv c\pmod{t_i}\). Thus the product divides \(Q(x)-Dc\). The size bound gives equality. At degree \(m\), the leading coefficient forces \(|Q(x)|\ge x^m/2\), so \(m\le s\).

Write \(Q=\sum q_jT^j\). Among nonzero coefficients at most \(s\) distinct \(d_i\) are ties on the lower envelope of \(v_r(q_j)-jd_i\), because the winning slope changes strictly at every tie. At a unique winner the valuation of the sum equals that of this term. Equating it with \(v_r(D)+a_i+b\) yields
\[
 (k+d_i)(\ell_i-j)=F-v_r(q_j)+v_r(D)+b-jk .
\]
For fixed \(j\) this is a common positive integer at most \(2F\), since \(\ell_i>j\ge0\) and \(\ell_i k_i\le F+k_i/2\le2F\). Three distinct \(k_i\) sharing it would have lcm at least \(k^3/H^3\), using each pairwise gcd at most \(H\). Thus each of at most \(s+1\) winners pays for only two nodes.

## Limits

The product estimate must be strict and simultaneous. A useful preliminary bound is \(\log\|Q\|_1\le\log\max y_i+O(n^2H\log r+\log n)\) by the displayed factors. Wide intervals destroy both the degree saving and the lcm test. The finite implication does not certify the paper's extraction of a crowded interval from all multiplicities.

## Tried on

- **ARGUED · Yang–Mills (2026-12-26).** No direct use seen. The concentration of spins alone supplies no common divisibility relation.
- **ARGUED · odd perfect numbers (2026-12-26), open.** Apply after grouping simple factors of fixed \(u\). First bound the discarded sign and multiplicity classes. Large total weight outside crowded intervals would defeat the application. The lemma does not imply nonexistence.
