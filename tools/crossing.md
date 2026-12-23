---
name: Residual sign cover with a local analytic crossing
does: Certifies a unique spectral threshold without global monotonicity or a global derivative enclosure.
use_when: Positive trials are easy away from a crossing and only one short interval needs accurate derivatives.
kind: computation-to-proof
field: Spectral theory
status: proved
checked: CHECKED by Codex, residual pairing and parameter rescaling by hand
source: https://arxiv.org/pdf/2612.33519v1#page=9 (§5.2–5.3, Lemma 5.3 and Proposition 5.5, pp. 9–11)
found: 2026-12-22
---

## Statement

PROVED application, CHECKED criterion. Let $J(n)$ be self-adjoint on a weighted $L^2$ space of finite measure with a strictly positive principal eigenfunction and eigenvalue $\Lambda(n)$. Write $C(n)=\Lambda(n)-a(n)$ with real threshold $a$. For a trial in the operator domain, if $v\ge v_0>0$, $U\ge u_0>0$ and $|U^2(J-a-\bar\lambda)v|\le e$ pointwise then
$$|C-\bar\lambda|\le e/(u_0^2 v_0).$$
Use strict margins on closed intervals away from a remaining window. On that window suppose $C(n_0+hp)$ with $h>0$ extends analytically to $|p|<1$ and differs from a real polynomial $\sum b_i p^i$ by at most $\tau$ **on the disk**. For real $|p|\le s<1$,
$$C'(n_0+hp)\ge h^{-1}\left(b_1-\sum_{i\ge2}i|b_i|s^{i-1}-\tau/(1-s)\right).$$
If positive, opposite endpoint signs on this subwindow and strict signed coverage of its complement certify a unique simple zero.

## Why it works

CHECKED. Pair the residual with the positive eigenfunction. The same integral of that eigenfunction occurs in the denominator lower bound and the numerator upper bound. Apply Cauchy's estimate to the analytic error on circles approaching radius $1-s$, and divide by $h$.

## Limits

A real-axis fit gives no derivative certificate. The paper uses a separate contraction to validate the analytic branch and positivity to identify it on the real diameter. I did not replay those data.

## Tried on

- Yang–Mills (2026-12-22) — ARGUED, untested. This could certify a single finite-volume crossing in coupling. Reject the route to a uniform conclusion if the complex disk radius or the trial lower bound vanishes along the chosen lattice family.
