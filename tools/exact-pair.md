---
name: Keeping the fluctuating pair term exact
does: Expose a higher-order average by subtracting the exact lower-order statistic whose oscillation exceeds the target.
use_when: A centered subset expansion exists but a seemingly accurate pair asymptotic buries the next term.
kind: counting
field: Analytic number theory
status: proved
checked: Codex checked subset weights, the combined coefficient and propagation of the oscillating error.
source: Hexagon 2612.05922v1 [Lemma 9.2, Theorem 12.1 and Corollary 12.8, pp. 56, 87–89](https://hexagonmath.org/pdf/2612.05922v1#page=87)
found: 2026-12-22
---

## Statement

PROVED with CITED analytic inputs. For a finite integer set $A$ define $\mathfrak S(A)=\prod_p(1-\nu_p(A)/p)(1-1/p)^{-|A|}$ over primes, $\nu_p(A)$ the number of occupied residue classes. Put $S_k(H)=\sum_{A\subseteq\{1,\ldots,H\},\,|A|=k}\mathfrak S(A)$. For fixed $k\ge3$ as integer $H\to\infty$,
$$S_k(H)-\binom Hk-\binom{H-2}{k-2}\left(S_2(H)-\binom H2\right)
=\frac{k}{8(k-3)!}H^{k-2}\log^2 H+
O_k(H^{k-2}\log H(\log\log H)^{10}).$$

## Why it works

For any set statistic take its subset Möbius transform $g(A)=\sum_{B\subseteq A}(-1)^{|A|-|B|}\mathfrak S(B)$ and let $R_r$ sum $g$ over size $r$. CHECKED. Each $r$-set extends in $\binom{H-r}{k-r}$ ways. Here $R_1=0$, $R_2=S_2-\binom H2$. The remaining leading terms come jointly from $R_3\sim3H\log^2 H/8$ and $R_4\sim H^2\log^2 H/8$. Thus $3+(k-3)=k$ after putting the coefficients over $8(k-3)!$, including $k=3$. Proposition 11.4 bounds the remaining orders for fixed $k$.

## Limits

CITED pair oscillation. Replacing $R_2$ by $-\frac12H(\log H-2+\gamma+\log(2\pi))$ leaves error $\Omega_\pm(H^{1/4})$ before multiplication, so the resulting error can dominate $H^{k-2}\log^2 H$. I did not rebuild the triple and quadruple estimates in Appendices D and A or the external oscillation result. The displayed estimate is for fixed $k$.

## Tried on

- **Yang–Mills (2026-12-22)** ARGUED, untested. Retain any shared two-block term symbolically across both periodic volumes before bounding connected errors. A pair that wraps only one torus has no exact matching coefficient. The first such term tests the proposed cancellation. No remainder control follows from the identity alone.
- **Hardy–Littlewood prime tuples (2026-12-22)** Useful for averaged local-factor corrections. It does not count primes for a fixed tuple.
