---
name: Relative visitation estimates under remote conditioning
does: Bound a rare state's relative probability by a mixing error and a short bridge avoidance cost independently of the conditioning probability.
use_when: Remote pins are extremely unlikely and additive variation estimates swamp the probability being estimated.
kind: comparison
field: Markov chains
status: proved
checked: CHECKED by hand a direct two-sided likelihood proof with a set-specific bridge constant.
source: https://arxiv.org/pdf/2612.36796v1 §3 Lemmas 3.1–3.4 pp. 10–11 and Appendix C.4–C.5 pp. 34–37
found: 2026-12-29
---

## Statement

PROVED. Let $(W_i)_{i\in\mathbb Z}$ be stationary on a finite set with irreducible transition $Q$, invariant $\pi$, and let
$$\psi=\max_{i,j}|Q^\delta_{ij}/\pi_j-1|,\qquad
\chi=\max_{i,y,j:(Q^2)_{ij}>0}\frac{Q_{iy}Q_{yj}}{(Q^2)_{ij}\pi_y}.$$
Here $\delta\ge1$ is integral. Let $t\in S$ with $S$ finite, $A$ the event avoiding $V$ throughout $S$, $E$ any event on a finite set of times at distances at least $\delta$ from $t$, and $\Pr(A\cap E)>0$. For $x\notin V$, $\psi\le1/32$ and $\delta\chi\pi(V)\le1/20$,
$$\left|\Pr(W_t=x\mid A\cap E)/\pi_x-1\right|\le16\psi+10\delta\chi\pi(V).$$

## Why it works

CHECKED sharper intermediate test. Replace $\chi\pi(V)$ by $b=\max_{i,j:(Q^2)_{ij}>0}\sum_{y\in V}Q_{iy}Q_{yj}/(Q^2)_{ij}$. Drop all avoidance conditions at distances $<\delta$, leaving a remote event $D$. Given $W_t=x$, the two exterior tails are independent and their joint density relative to independent stationary tails lies between $(1-\psi)^2$ and $(1+\psi)^2$. Average over $x$ for the same bounds without the pin. Thus $\Pr(D\mid W_t=x)/\Pr(D)$ lies between $1/L$ and $L=((1+\psi)/(1-\psi))^2$.

Restore near avoidance. Conditional on both neighbours each forbidden probability is at most $b$ even with arbitrary conditions on other times. Union bound under $D$, with and without the center pin, loses at most $d=(2\delta-1)b$ each time. The center itself is safe when pinned. By Bayes the target ratio lies in $[(1-d)/L,L/(1-d)]$. Since $L-1=4\psi/(1-\psi)^2\le5\psi$ and $d\le1/10$, the displayed bound follows even with $b$ replacing $\chi\pi(V)$ throughout.

## Limits

CHECKED. The maximum of a sum can be much smaller than summing separate maxima. No bound is useful for large $b$ or without relative mixing. The two tails use stationarity and the reversed kernel on the left. No continuous-state extension assumed. [Lean](../work/2026-12-23/b13/Thresholds.lean) checks the two cleared scalar inequalities in exterior and restore, with axiom report. The conditioning step is by hand.

## Tried on

- Yang–Mills (2026-12-29) — ARGUED worth testing only the short conditional bridge step. On each thick slab use a gauge-invariant set of midpoint configurations. Test diagonal endpoints first. Uniform full-chain relative mixing would already bound the excited trace by summing its diagonal, so assuming it can be circular. See [the two-window comparison](bridge-retention.md).
