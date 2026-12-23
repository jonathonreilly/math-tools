---
name: Rank cost for changing resolvent damping
does: A partially damped finite resolvent lower bound transfers to ordinary damping with a cost proportional to the near-spectrum count.
use_when: A damping set is sample dependent and conditioning would invalidate spectral averaging.
kind: comparison
field: Spectral theory
status: proved
checked: Resolvent identity, rank penalty and truncation by Codex (hand check)
source: https://hexagonmath.org/2612.05808v2 §6, pp. 16–17
found: 2026-12-22
---

## Statement

PROVED. For an $N$ by $N$ Hermitian $H$, real $E$, $\eta>0$, let $H-E$ and its restriction to $A^c$ be invertible. Write $S$ for the Schur complement on $A$. Suppose $R$ diagonal there satisfies $|R_{ii}|\le C,\ \Im R_{ii}\ge c>0$ and $\Im (S-\eta R)^{-1}_{ii}\ge c$ throughout $A$. For $0<\epsilon\le1$, $q_i=\Im (H-E-i\eta)^{-1}_{ii}$, $Q=1_{[E-\epsilon\eta,E+\epsilon\eta]}(H)$ and $b=c/[C(1+(C+1)/c)^2]$,
$$\sum_i\min(2(1+\epsilon^{-2})q_i,b)\ \ge\ b|A|-(8/\eta)\operatorname{rank}Q.$$

## Why it works

CHECKED. Dissipativity bounds the witness inverse by $1/(c\eta)$. Its imaginary part is $\eta G^*(\Im R)G$. Compare with $(S-i\eta)^{-1}$ by the resolvent identity to get $\eta\|(S-i\eta)^{-1}e_i\|^2\ge b$. Compress $T=(H-E)^{-1}$ and $T(I-Q)$ to $B,B'$ on $A$. For $f(t)=t/(1-i\eta t)$, $f(B)=(S-i\eta)^{-1}$. The difference $D=f(B)-f(B')$ has rank at most $\operatorname{rank}Q$ by factorization and norm at most $2/\eta$. Functional calculus gives $\eta\|f(B')e_i\|^2\le(1+\epsilon^{-2})q_i$. Split the square, cap at $b$ and sum, losing $2\eta\|D\|_{HS}^2$.

## Limits

The rank cost must be small even after division by $\eta$. A Wegner estimate is used on the original law, never conditional on the witness. I did not verify the upstream construction or the claimed spectral interval.

## Tried on

- Yang–Mills (2026-12-22) — ARGUED. Failed as a direct gap test. It gives a lower bound on spectral response. Applying it near vacuum while assuming a small count of near-zero states would already require control of the dangerous spectrum.
