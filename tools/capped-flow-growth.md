---
name: Boundary cancellation in a capped positive-part recurrence
does: Force finite escape from a pointwise cap using weighted balance even on a graph with outgoing leakage.
use_when: A recursive lower bound loses mass at the boundary but has both row and column identities.
kind: bound
field: Multiplicative number theory
status: proved
checked: Active-edge inequality, signs of leakage and stopping threshold by Codex
source: https://hexagonmath.org/2612.07777v1 §6, recurrence on a subset of vertices and finite stopping test
found: 2026-12-26
---

## Statement

PROVED. On a finite directed graph let $h_v>0$, $e_{uv}$ nonnegative integers, $d_v\ge d_*>0$ and $o,i,\epsilon,s$ nonnegative vertex functions. Assume
$$\sum_v e_{uv}h_v+o_u=d_uh_u+\epsilon_u,\qquad \sum_u e_{uv}h_v+i_v=d_vh_v.$$
Start $g_0=0$ and set
$$g_{j+1}(v)=s_v+\sum_{u:e_{uv}>0}[e_{uv}h_v+g_j(u)-h_u]_+.$$
For $c>1$, $\rho=d_*/c>1$, write $G_j=\sum h_vg_j(v)$ and $\beta=\sum h_v(i_v+\epsilon_v-s_v)$. Whenever $g_j\le ch$, one has $G_{j+1}\ge\rho G_j-\beta$. Thus $(\rho-1)G_1>\beta$ forces escape. If the cap holds through $n+1$, then
$$\rho^n((\rho-1)G_1-\beta)\le(\rho-1)c\sum h_v^2-\beta.$$

## Why it works

Drop the positive part on active edges. Split off $e_{uv}h_v(h_v-h_u)$ after weighting. Summing this term gives $\sum h(o-i-\epsilon)$ by the two balances. CHECKED. The remaining term is $h_v((e_{uv}-1)h_u+g_j(u))\ge h_ve_{uv}g_j(u)/c$. The row sum now loses $o_u g_j(u)/c\le o_u h_u$, paid exactly by the previous positive boundary term. Iterate after subtracting $\beta/(\rho-1)$.

## Limits

Do not pad with missing edges when $g_j>h$. Fractional multiplicities below one break the active-edge comparison. Escape needs a separate reason to be impossible. I did not replay the arithmetic certificates or the external abc input for the paper's prime-size result.

## Tried on

- Yang–Mills (2026-12-26) · ARGUED. Untested for a positive expansion of connected defects. First test the two balances on a single branching plaquette. A signed recoupling weight or a fractional edge below one invalidates this recurrence. No identification is known here.
- Odd perfect numbers (2026-12-26) · ARGUED, open. Use logarithms of primes as heights and divisor-sum valuations as edges. A contradiction needs both an initial margin and an arithmetic cap.
