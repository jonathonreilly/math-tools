---
name: One-bit demodulation with a random freeze time
does: Estimates a residual-time transform when a hidden inspection precedes an observed renewal and switches cost budget.
use_when: A clock can return its sign at reopening and the next timestamp, with erasures and independent flips.
kind: construction
field: Renewal processes and statistics
status: proved
checked: CHECKED by Codex by phase integration and changing the inspection density.
source: https://hexagonmath.org/2612.08194v1, Section A reference attaining the budget law, first two subsections
found: 2026-12-26
---

## Statement

PROVED. An independent inspection time $B\sim\mathrm{Exp}(\gamma)$, $\gamma>0$, sees residual $R_B\ge0$ of a renewal process started at zero. Observe $Y=B+R_B$ and a latched sign at $B$, independently erased to zero with probability $1-q$ and otherwise flipped with probability $(1-a)/2$, $0<q,a\le1$. For a fixed frequency $0<\omega\le\omega_{\max}$ and expected switch budget $K>0$, draw fresh independent uniform phase $U\in[0,2\pi)$ and $L\sim\mathrm{Exp}(\beta)$, $\beta=\omega_{\max}/(\pi K)$. Use $\mathrm{sign}\cos(\omega\min(t,L)+U)$ and call the received value $S$. Put $\rho=\gamma+\beta$. Then the expected number of switches up to opening is at most $K$, and
\[
Z=\frac{\pi\rho}{2qa\gamma}\,1_{Y\le L}S e^{-i(\omega Y+U)}
\quad\text{satisfies}\quad
E Z= E e^{-(\beta+i\omega) R_{B_\rho}},\qquad E|Z|^2\le\frac{\pi^2\rho}{4qa^2\gamma},
\]
where $B_\rho$ is an independent inspection of rate $\rho$.

## Why it works

CITED the first harmonic of the square wave gives the phase identity. CHECKED conditional on $B,Y$ the fresh phase integral gives $(2/\pi)e^{-i\omega(Y-B)}$ before the channel. Qualification supplies $e^{-\beta Y}$, which both tilts the density of $B$ and damps the residual. The second moment uses $P(Y\le L)\le P(B\le L)=\gamma/\rho$. The mean switch count is $\omega/(\pi\rho)$ by uniform phase.

## Limits

The estimate averages over a fresh seed. Freezing costs no switch, and the budget holds in expectation. The procedure estimates a shifted transform and does not justify continuation of arbitrary models. I did not verify the sharp adaptive converse.

## Tried on

- Yang–Mills (2026-12-26) — ARGUED no direct use. There is no identified independent exponential inspection in the Euclidean transfer trace.
