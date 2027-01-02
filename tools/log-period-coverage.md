---
name: Covering scales by many close but separated periods
does: Bounds the missed fraction of a long interval when sampling the multiples of several nearly equal periods.
use_when: Logarithms of many admissible bases are clustered and pairwise separation is easier to prove than equidistribution.
kind: bound
field: Analytic number theory
status: proved
checked: CHECKED by Codex — period integral, endpoint errors, covariance sum and passage to a discrete grid
source: https://github.com/Javilop/erdos-377-prime-windows/blob/e2a19bd1d247bfe7004cf1e3bef5cd74d39632bd/paper.pdf §5 Lemma 2, p. 5, inequality (5) and §6 p. 6
found: 2026-12-26
---

## Statement

PROVED for logarithms of primes. CHECKED in this form. Take $Q\ge2$, $T\ge4Q$, $0<\lambda\le w<1/10$ and $M\ge1$ real periods in $[Q,2Q]$ with total spread at most $\lambda$ and mutual separation at least $\sigma>0$. The fraction of $[0,T]$ farther than $w$ from every **positive** multiple of every period is
$$
\ll\frac Q{wM}+\frac\lambda w+\frac QT+
\frac{Q^2\log(2M)}{\sigma TM}
$$
with an absolute constant. No irrationality condition is needed.

## Why it works

Let $Z_a$ be the hit indicator for period $a$ and uniform location in $[0,T]$. Its mean is $2w/a+O(w/T)$. For $a>b$, $d=a-b$, $J=\lfloor(T+w)/a\rfloor$, the total overlap is bounded by $\sum_{j=1}^JF_b(jd)$ with $F_b(u)=\sum_{k\in\mathbb Z}(2w-|u-kb|)_+$. Allowing all translates and whole overlaps gives an upper bound even at the ends. In one period the area is $4w^2$ and the variation is $4w$.

CHECKED. The difference between $d$ times the sum and the integral on $[0,Jd]$ is bounded by $4wd(Jd/b+2)$. The incomplete period costs at most $4w^2$. Divide by $Td$. This gives $E Z_aZ_b\le 4w^2/(ab)+O(wd/(ab)+w^2/(Td))$, using $d\le w$. The products of means contribute errors $O(w^2/(QT))$. Order the periods to bound the sum of the inverse differences by $2M(1+\log M)/\sigma$. Divide the variance of the count by the squared mean $\asymp(wM/Q)^2$.

For $M=\lceil A\log P\rceil$ primes in $[P,2P)$ of spread at most $\lambda P$ and spacing $s$, use $Q=\log P,\ \sigma=s/(2P)$. With $s\ge(P/T)Q\log Q$ the last term is $O(1/A)$ for $Q$ large relative to $A$. A grid point missing at tolerance $2w$ gives a whole interval of length at least $w$ missing at tolerance $w$. If the grid spacing exceeds $2w$, the intervals are disjoint.

## Limits

The estimate may exceed one for short observation times or very close clusters. True near coincidences are then possible. I did not check the separate fixed-base dimension input of the source.

## Tried on

- Yang–Mills (2026-12-26) · ARGUED. No direct use. Different blocking periods would need to approximate the same Wilson trajectory with certified errors. Density of scales alone supplies no such estimate.
- Erdős 377 (2026-12-26) · PROVED use. Apply the grid step at multiples of $\log2$, then [near-period-cells](near-period-cells.md) across runs of good scales.
