---
name: Conditional Fourier cancellation on a prime block
does: Bound the characteristic function by one-site oscillation plus a quadratic interaction error.
use_when: Independent coordinates enter a summable series through products of small weights.
kind: bound
field: Probabilistic number theory
status: proved
checked: Codex rederived the interaction, phase and scaling bounds by hand. The cited identification of the law was not audited.
source: https://doi.org/10.5281/zenodo.25655657 §§2–4, Lemmas 5, 7 and 8 and Theorem 2, pp. 3–5
found: 2026-12-26
---

## Statement

PROVED. For independent uniform residues $\omega_p$ at all odd primes and odd squarefree $g$, let $r_g\in[0,g)$ be their joint residue. Put $\beta_p=((p-1)^4-1)^{-1}$, $x_p=p^2\beta_p$, $J=\prod(1-(p-1)^{-4})$, $K=J\prod(1+x_p)$ and
$$V=J\sum_g r_g(g-r_g)\prod_{p\mid g}\beta_p.$$
Then $|E e^{i\xi V}|=O_\delta(|\xi|^{-\delta})$ for every $0<\delta<1$ as $|\xi|\to\infty$. CITED from Fang is the identification with the limiting normalized Goldbach window variance law.

The reusable estimate uses a finite block $B$. Freeze its complement. Group summands as constant, single-site $Z_p$ (exactly one factor in $B$) and remainder. If $|E_p e^{i\xi Z_p}|\le\rho$ uniformly and $s=\sum_{p\in B}x_p$, the bound is $\rho^{|B|}+|\xi|Ks^2e^s/8$.

## Why it works

CHECKED. A term is bounded by $(J/4)\prod_{p\mid g}x_p$. The multi-site sum is at most $(K/4)(e^s-1-s)$. Remove it by Lipschitz continuity and factor what remains.

Take $100\le T_p=|\xi|Jx_p\le400$. Fix a small-prime product $M$ so $\sum_{d\nmid M}\prod_{q\mid d}x_q\le1/500$ over odd squarefree $d$. Keep $g=pd$ with $d\mid M$, $p>\max_{q\mid M}q$ and $B$ beyond that cutoff. In each progression modulo $M$, $r_{pd}=r_p+c_dp$ with constant $c_d$. In $r_p/p$ the truncated phase is quadratic with curvature at least $2T_p$. CITED van der Corput gives modulus $\le8/\sqrt{200}$. Grid error is below $0.05$ for sufficiently large $p$ by the uniform derivative bound $T_p\sum_{d\mid M}d\prod_{q\mid d}\beta_q$. Centering the omitted nonnegative interval costs $\le T_p/4000$. Thus $\rho=3/4$ works. Choose $|\xi|Jx_P=400$ by real interpolation. CITED prime number theorem supplies $\lfloor P^{1-\delta}\rfloor$ primes in $[P,1.9P]$. Then $P\asymp\sqrt{|\xi|}$ and $|\xi|s^2=O(P^{-2\delta})$.

## Limits

An unconditional small average is insufficient. The additive error loses the cancellation even of untouched sites. [Keeping cancellation on untouched coordinates](untouched-coordinates.md) is a separate ARGUED extension. The three-band computation is independent of this proof.

## Tried on

- Yang–Mills (2026-12-26) — ARGUED, open as a diagnostic. Condition on the exterior of well-separated stars and try to exhibit a nontrivial representation with one-star attenuation and small total overlap cost on a physical block. Test the identity-staple exterior as $\beta$ grows. If the per-site factor approaches one, the number of available sites must compensate before using this bound. Abelian modes can also cancel, so no gap follows directly.
- Distribution of arithmetic singular series (2026-12-26) — PROVED here for this variance. For the density regularity question in §6(ii) retain which sites each interaction touches.
