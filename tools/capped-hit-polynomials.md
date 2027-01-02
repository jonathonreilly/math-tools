---
name: Low-cost polynomial bounds for exact hit counts
does: Sandwiches a rare event with specified total count and band caps by sparse polynomials with multiplicative accuracy in a product law.
use_when: Only a limited sum of absolute coefficients is affordable and an additive probability error would swamp the target event.
kind: comparison
field: Sieve theory
status: proved
checked: CHECKED by Codex — pointwise signs, relative expectation, support product and coefficient count
source: https://github.com/Javilop/erdos-826-divisor-envelopes/blob/7caecea0a11c657ed762dfb1facb685b8a514a55/paper.pdf §5 Lemma 3, p. 7 and §2 equation (6)
found: 2026-12-26
---

## Statement

PROVED. Given $0<\epsilon<1/10,\xi>0$, take $D$ sufficiently large in terms of $\epsilon$ and then $\delta>0$ sufficiently small in terms of both. For large $R$ take any subset of primes $\le R^\delta$, with binary variables $X_p$. Band $j\ge0$ is $(R^{\delta2^{-j-1}},R^{\delta2^{-j}}]$ with cap $d_j=2\lceil D(j+1)/2\rceil$. Let $F_r$ indicate exactly $r$ hits ($X_p=1$) with no cap exceeded, for any integer $r\ge0$. There are multilinear polynomials $U_r,\Delta_r$ nonnegative on the binary cube, each of absolute coefficient sum at most $R^\xi$, with
$$U_r-\Delta_r\le F_r\le U_r,\qquad U_r+\Delta_r\le 6^{\sum X_p}.$$
For independent hits of probability $1/p$, $E\Delta_r\le\epsilon EF_r$ and $EU_r\le(1+\epsilon)EF_r$.

## Why it works

Sum over all admissible prescribed sets $A$ of $r$ hits. Multiply $X_A=\prod_{p\in A}X_p$ by the product of no-hit upper bounds on the other primes. In band $j$ use $U_j=\sum_{i=0}^{d_j}(-1)^i e_i$, where $e_i$ is the elementary symmetric polynomial of the remaining variables in that band. The corresponding lower bound is $L_j=U_j-e_{d_j}$. Use the summed correction $X_A\sum_j e_{d_j}\prod_{h\ne j}U_h$ for $\Delta_r$. CHECKED. Telescoping the exact zero-hit indicators against the uppers gives the pointwise sandwich since all uppers and indicators are nonnegative. The exact events are disjoint.

CITED Mertens bounds the hit means per band by an absolute $B$ and survival below by $e^{-2B}$, since $1/p\le1/2$. The last term has expectation at most $B^{d_j}/d_j!$. Choose $D$ so the sum of relative errors $E_*=\sum_j e^{2B}B^{d_j}/d_j!$ has $E_* e^{E_*}\le\epsilon$. Independence gives the claimed relative bounds per prescription and hence after summing.

CHECKED. Each support has prime product at most $R^{2\delta\sum_jd_j2^{-j}}=R^a$, since prescribed and extra hits each use at most the band cap. A support of size $i$ occurs at most $(1+i)2^i$ times, allowing the prescribed subset and one distinguished nonempty band. This is at most the square of the prime product. Distinct supports have distinct products, so $3a<\xi$ suffices. On an input of weight $t$, summing the first count over its subsets gives $(1+2t/3)3^t\le6^t$.

## Limits

The probability guarantee is under the reference law. For a dependent law one still has to compare expectations of both polynomials and control rare large values. The caps are part of the event. Dropping them changes its probability.

## Tried on

- Yang–Mills (2026-12-26) · ARGUED, untested. To count defects across scales, the construction would need bounded mean per band and a comparison for simultaneous prescribed hits and misses. At fixed action threshold the number of fine sites grows without such a bound. Test a single finest band before considering the product.
- Erdős 826 (2026-12-26) · PROVED use with [fresh-residue-resampling](fresh-residue-resampling.md). This supplies the coefficient budget for one or two counts. It leaves exceptional centers possible.
