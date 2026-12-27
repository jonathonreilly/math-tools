---
name: Positive moments in squared distance from the center
does: Bounds both the central order and the leading coefficient from finitely many Taylor coefficients without a prior first-zero estimate.
use_when: A symmetrically paired product has zeros on an axis and coefficient enclosures are easier on a shifted disk.
kind: bound
field: Analytic number theory
status: proved
checked: CHECKED by hand here, including rescaling, the tail bound and the prime-power majorant. The paired product for elliptic curves depends on earlier papers.
source: https://github.com/openai/math/blob/0364b3e06d/preprints/The-strong-Birch-and-Swinnerton-Dyer-conjecture-for-elliptic-curves-over-Q-December-25-2026/build/main.tex#L14581-L14667 (§23, certificate from counts, using the product in §21)
found: 2026-12-27
---

## Statement

**PROVED.** Assume an exact product
\[
 G(z)=L_* z^r\prod_{\tau>0}(1+z^2/\tau^2),\quad L_*>0,\quad r\in\mathbb N_0,\qquad\sum_\tau\tau^{-2}<\infty,
\]
repeating individual factors with multiplicity. For real \(a>0\) take the real germ at \(u=0\) of
\(\log G(a\sqrt{1-u})=\sum_{j\ge0}g_j u^j\).
Then \(-2jg_j\) decreases weakly to \(r\) geometrically. A lower integer witness \(r\ge d\) and any upper enclosure \(-2ng_n<d+1\) certify \(r=d\). With \(r\) known set \(v_j=-jg_j-r/2\) for \(j\ge1\). If \(n\ge1\) and \(\rho=v_n^{1/n}<1\), then
\[
 0\le g_0-r\log a-\sum_{j=1}^n v_j/j-\log L_*
 \le \frac{v_n\rho}{(n+1)(1-\rho)}.
\]

## Why it works

**CHECKED.** Each paired factor becomes a constant times \(1-w_\tau u\) with \(w_\tau=a^2/(a^2+\tau^2)\). Thus \(v_j=\sum w_\tau^j\) and the missing logarithm is exactly \(\sum_{j>n}v_j/j\). Summability gives a maximum strictly below one for a nonempty list. Each \(w_\tau^n\le v_n\), hence \(v_{n+k}\le v_n\rho^k\). The empty product gives zero error.

**PROVED, implementation.** For an elliptic curve of conductor \(N\), take \(a\) a positive integer and \(G=(\sqrt N/(2\pi))^z\Gamma(1+z)L(E,1+z)\). First expand \(\log G(a-aw)\). For \(q=p^k\), let \(t_{p,k}\) be the sum of \(k\)-th powers of the reciprocal roots of the inverse Euler polynomial in \(p^{-z}\) at \(1+z\). Its log Euler contribution at order \(j\) is
\[
 \frac{t_{p,k}(a\log q)^j}{k q^a j!}.
\]
Using \(|t_{p,k}|\le2p^{-k/2}\), omit \(q>X\) at a cost at most \(2\int_X^\infty(a\log x)^j x^{-a-1/2}dx/j!\) for integer \(X\ge2\) with \((a+1/2)\log X\ge n,\ j\le n\). This dominates by a decreasing function over all integers. Add the gamma and conductor terms and substitute \(w=1-\sqrt{1-u}\) with nonnegative coefficients, propagating intervals. §21 uses the earlier zero-location paper [H] and a paired factorization. [R] identifies analytic order with rank for the point-witness application. No BSD leading-value formula enters the moment argument.

## Limits

**CHECKED.** The cap from \(v_n\) uses one full unit of mass per factor. It fails for a probability distribution with an arbitrarily small atom above \(\rho\). A missing exponential factor changes coefficients. An off-axis pair or a signed quotient need not have positive moments. No uniform convergence rate follows when the first noncentral zero may approach the center.

## Tried on

- **ARGUED · Yang–Mills (2026-12-27), open only for an auxiliary determinant.** For a positive trace-class transfer power \(A\), \(\det(1+z^2 A)\) supplies the paired product automatically. Here \(v_j=\operatorname{Tr}(a^2 A/(1+a^2 A))^j\). Test whether one can compute such a moment on the vacuum complement with a cutoff-independent upper bound below one and control the conversion back to the physical trace. A norm estimate without multiplicities fails. Applying this directly to the signed Fisher-zero difference has no sign justification.
- **ARGUED · Effective rank bounds for higher-dimensional abelian varieties (2026-12-27), untested.** First require the analogous zero-line product and a certified lower bound on the analytic order. Arithmetic rank alone is no such lower bound without a comparison theorem.
