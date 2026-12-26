---
name: Two conductor cutoffs for cubic dilates
does: Turns small multiplicative Fourier coefficients on average into cancellation in a short averaged product.
use_when: A power substitution leaves low-conductor exceptions even when the original characters have large conductor.
kind: bound
field: Analytic number theory
status: proved
checked: Codex · Checked conjugations on the PDF page, the Fourier convolution and exponent choices. Did not audit the entire sieve.
source: https://hexagonmath.org/2612.07706v1 §3 equations (3.20)–(3.22), Lemma 3.5, pp. 20–21
found: 2026-12-26
---

## Statement

**PROVED.** Fix $0<b\le C,\sigma>0$, $X^b\le V,K\le X^C$. Write $k\sim K$ for $K<k\le2K$. For $v\sim V$ take $|F_v|\le1$ on $U_v=(\mathbb Z/v)^\times$, extended by zero. With normalized Fourier coefficients $\widehat F(\chi)=\mathbb E_{x\in U_v}F(x)\overline{\chi(x)}$, assume $V^{-1}\sum_v\|\widehat F_v\|_\infty^2\ll X^{-\sigma}$. For some $\delta=\delta(b,C,\sigma)>0$,
\[
 \frac1{VK^2}\sum_{v\sim V}\sum_{k,k'\sim K}\mathbb E_{x\in U_v}
 \left|\frac1K\sum_{\substack{r\sim K\\(r,v)=1}} F_v(xk^3/r^3)
 \overline{F_v(xk'^3/r^3)}\right|^2\ll X^{-\delta}.
\]

## Why it works

**CITED** multiplicative large sieve. **PROVED** (3.20) by taking a $j$-fold multiplicative convolution with $bj>2C+2$, grouping induced characters by modulus divided by conductor, then taking roots. The modulus-average maximum squared short character sum (normalized) above conductor $X^\xi$ costs $X^{-\xi/j+o(1)}$.

**CHECKED.** Averaging $r$ gives the multiplier for $\bar\chi^3$. Retain small cube conductors $\le X^{\xi_1}$, at most $X^{\xi_1+o(1)}$ characters by counting cube roots prime power by prime power. For a retained $\chi$, coefficients $c_\psi=\widehat F(\psi)\overline{\widehat F(\psi\bar\chi)}$ have $\ell^1$ norm at most one. Squaring and averaging $k,k'$ leaves the squared short sum of $(\psi\bar\psi')^3$. Split again at $X^{\xi_2}$, using $\max|c_\psi|\le\|\widehat F\|_\infty^2$ on the small side. The three exponents are $-\xi_1/j,\xi_1-\xi_2/j,\xi_1+\xi_2-\sigma$. Choose $0<\xi_2<\sigma/4$ and $0<\xi_1<\xi_2/(2j)$.

## Limits

An average over moduli is essential here. Large individual Fourier coefficients with small cube conductor require the separate determinant analysis of §§4–5.

## Tried on

- Yang–Mills (2026-12-26) — **ARGUED, no direct use.** No comparable average over unit groups or control of a residual low-conductor family is apparent.
- Primes of the form $a^2+b^8$ — **ARGUED, untested.** Check fourth-power character fibers and the available bilinear range separately. This cubic estimate does not settle that case.
