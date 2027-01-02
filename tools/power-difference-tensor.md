---
name: Tensor bounds for differences of power sums
does: Turns a mean value estimate and many weak phase contractions into one bilinear cancellation bound.
use_when: A product shift makes the two auxiliary variables enter through equal powers.
kind: bound
field: Analytic number theory
status: proved
checked: Codex checked the fourth-power averaging chain in general exponent and the product normalization.
source: https://github.com/Javilop/erdos-878-prime-powers/blob/e8a4673c1e7f64fe6ca8f7fd4cb2ef8788f7e1a8/paper.pdf pp. 2–4, Lemma 5, equations (6)–(9)
found: 2026-12-26
---

## Statement

**PROVED** (inequality extracted from the proof). For positive integers \(k,r,M\), set \(e(t)=\exp(2\pi i t)\), \(B=M^{-2}\sum_{1\le a,b\le M}e(\sum_{j=1}^k \xi_j a^jb^j)\) with real \(\xi_j\). Let \(J\) count pairs of ordered \(r\)-tuples in \([M]\) with matching power sums through degree \(k\). Put \(N_j=2rM^j+1\) and \(D_j=(e(\xi_j vw))_{|v|,|w|\le rM^j}\). Then
\[
 |B|^{4r^2}\le {J\over M^{2r}}\prod_j N_j
              \prod_j {\|D_j\|_{2\to2}\over N_j}.
\]
Each ratio is at most one. For \(0<s=|\xi_j|<1/2\) its square is \(O(\log(2N_j)(s+1/N_j+1/(sN_j^2)))\).

## Why it works

**CHECKED** Jensen on the outer \(b\) average with exponent \(2r\) creates two \(a\)-tuples. Apply Jensen again over those tuples to get two \(b\)-tuples. Their difference vectors have the same multiplicity function \(w\), of mass \(M^{2r}\) and maximum \(J\) by autocorrelation. The ordinary tuple count denominator is exactly \(M^{4r}\), since there are four tuples of length \(r\). Thus the bound follows by \(\sum w^2\le JM^{2r}\) and multiplication of tensor norms.

**PROVED** Estimate a row of \(D_jD_j^*\) by grouping \(sd\) for index differences \(d\) by integer part. Each group costs \(O(N_j+s^{-1}\log(2N_j))\) by the geometric sum bound. There are \(O(1+sN_j)\) groups.

## Limits

The \(4r^2\)-th root is costly. The paper translates by \(dab\) and Taylor expands \(ht/\log(n+dab)\). Many intermediate degrees have \(N_j^{-2}\ll|\xi_j|\ll1\). The explicit growing-degree input on \(J\) is CITED from Ford. I did not verify the numerical optimization or the subsequent prime sieve.

## Tried on

- Yang–Mills (2026-12-26) — ARGUED no direct use. The Wilson transfer kernel has no supplied separable polynomial phase with many contracting coordinates.
- Erdős 878(vi) (2026-12-26) — PROVED partial improvement in §4. The remaining scale range would need savings after the same large root.
