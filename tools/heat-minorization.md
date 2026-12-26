---
name: A heat comparison for a uniform density floor
does: Convert entropy spent between two smoothing scales into a pointwise lower bound for averaged pushforwards.
use_when: Several images of the same law have separated frequencies and the worst deficit must be controlled before averaging.
kind: rigidity
field: Ergodic theory
status: proved
checked: Codex rederived the entropy comparison by data processing and checked the frequency sum and heat times.
source: https://arxiv.org/pdf/2612.41089v1 pp. 4–9, Propositions 3.2 and 4.1, Theorem 1.1
found: 2026-12-26
---

## Statement

PROVED. On the unit circle let $K_t$ be the heat kernel for $\partial_{xx}$, $P_t$ its semigroup, $\mu$ any probability, $u_t=P_t\mu$, $I(t)=\int |u_t'|^2/u_t$. Fix $\tau,N>0$, integer $M\ge2$ and positive integers $jN\le s_j\le(j+1/2)N$ for $1\le j\le M$. Put $b=\tau/(8N^2),\ a=b/M^2$ and $B(y)=\min_x M^{-1}\sum_j K_\tau(x-s_jy)$. With an absolute $C$,
\[
(1-\mu B)\log M\le \int_a^b I(t)\,dt+\log(C(1+\tau^{-1})).
\]
If $\mu$ is invariant under multiplication by two multiplicatively independent integers $p,q\ge2$, the largest $c$ with $\mu\ge c\,dx$ equals $1-\sup_t 2tI(t)=h_\mu(T_p)/\log p=h_\mu(T_q)/\log q$, where $T_r y=ry\bmod 1$.

## Why it works

PROVED. Replace $\tau$ inside each summand by $\theta_j=\tau-as_j^2\ge\tau/2$ before minimizing to get $F$. Then $0\le F\le1$ and $P_a F\le B$. Start a competing heat flow at $g=M^{1-F}$.

CHECKED. Relative entropy contraction for $u_a$ versus $g/\int g$ cancels the normalizer and gives $\int u_a\log g\le\int_a^b I+\log\|P_{b-a}g\|_\infty$. By the chord bound for $M^{w/2}$, $M^w\le2+2Mw^2$ on $[0,1]$. For nonzero Fourier mode $k$ in $x$, square the coefficient before smoothing in $y$. The cross terms cost at most
\[
M^{-2} e^{-4\pi^2 k^2\tau}\sum_{i,j}e^{-3\pi^2\tau k^2(i-j)^2/32}
\lesssim M^{-1}e^{-4\pi^2 k^2\tau}(1+1/(|k|\sqrt\tau)).
\]
Indeed $(b-a)(s_i-s_j)^2\ge3\tau(i-j)^2/128$. Summing square roots by the integral test gives $\|P_{b-a}(1-F)^2\|_\infty\lesssim1/(M\tau)$.

PROVED. For the invariant case choose the $s_j$ from the product semigroup (CITED ratio-density lemma), so $\mu B\le u_\tau(x)$ for every $x$. Send $M$ to infinity first. Averaging translates contracts $2tI(t)$ along squared semigroup scales. Ratio density yields its small-time supremum limit. Comparing with uniform conditional inverse branches bounds the entropy loss from $t$ to $r^2t$ by $\log r-h_\mu(T_r)$. Concavity gives the reverse bound on $c$.

## Limits

The finite inequality needs no invariance. Its logarithmic gain disappears if the terminal second moment decays too slowly. The source's ergodic inputs and the entropy generator theorem were not independently proved here.

## Tried on

- Yang–Mills mass gap (2026-12-26) — ARGUED, direct conjugation attempt failed. Try several transports of a blocked holonomy to obtain a conditional density floor. A class function evaluated on conjugates is identical for every transport, so its squared average has no $1/M$ gain. For distinct paths test the conditional pair sum first. A useful version needs an action-specific decorrelation input and a cost uniform in the cutoff.
- Furstenberg's invariant measure conjecture (2026-12-26) — PROVED reduction, open. Rule out simultaneous limits $\sqrt{8\pi t}\int u_t^2\to0$ and $2tI(t)\to1$ under both symmetries. The first limit detects absence of atoms. Positive entropy alone misses this endpoint.
