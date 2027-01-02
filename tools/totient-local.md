---
name: Preserving a totient counting error under local restrictions
does: Impose arbitrary exponent sets at finitely many primes while retaining a stretched exponential relative error.
use_when: A count by totient size is known globally but the objects of interest split by local valuations.
kind: counting
field: Analytic number theory
status: proved
checked: CHECKED here, the exceptional factor at two and the two ranges in the convolution
source: https://arxiv.org/pdf/2612.36414 Prop 3.1, pp. 3–4
found: 2026-12-27
---

## Statement

PROVED with CITED Bateman estimate. Fix finitely many primes $L$ and nonempty subsets $E_p\subseteq\mathbb Z_{\ge0}$. Put $f_{p,E}(s)=\sum_{a\in E}\varphi(p^a)^{-s}$, $f_p=f_{p,\mathbb Z_{\ge0}}$ and $A=\zeta(2)\zeta(3)/\zeta(6)$. For $y\ge3$ and some absolute $c>0$,
$$\#\{m\ge1:\varphi(m)\le y,\ v_p(m)\in E_p\ (p\in L)\}
=Ay\prod_{p\in L}\frac{f_{p,E_p}(1)}{f_p(1)}+O_{L,E}\big(y e^{-c\sqrt{\log y\log\log y}}\big).$$

## Why it works

CHECKED. Multiply the unrestricted Dirichlet series by $R=\prod f_{p,E_p}/f_p$. For odd $p$, the absolute series norm of $f_p-1$ at $\sigma$ is $(p-1)^{-\sigma}/(1-p^{-\sigma})$. At 1 this is at most $3/4$, so one fixed $\sigma<1$ close enough to 1 allows geometric inversion for every odd prime. At two, $\varphi(1)=\varphi(2)=1$ invalidates that argument. Instead $1/f_2=(1-2^{-s})/(2-2^{-s})$ has an absolutely convergent geometric expansion there.

Thus $R=\sum r_n n^{-s}$ has finite absolute norm at $\sigma$. In $\sum_{n\le y}r_n\Phi(y/n)$ use the unrestricted count $\Phi$ through $\sqrt y$. Beyond that use $\Phi(x)\ll x$ for $x\ge1$. The tail including the extended main term costs $O(y^{(1+\sigma)/2})$. At the lower end use the original error at $\sqrt y$ with a smaller absolute exponent constant.

## Limits

The implied constant can grow with the prime set. This is a cumulative count with multiplicity, not a local formula for individual fibers. I did not verify the cited asymptotic or the classification of simple factors.

## Tried on

- Yang–Mills (2026-12-27) — ARGUED, no use seen. The Wilson measure does not supply such a multiplicative series.
- Carmichael’s totient conjecture (2026-12-27) — ARGUED, useful for restricted mean comparisons only. A sparse exceptional fiber can survive this error.
