---
name: Injective charging across changing thresholds
does: Charge almost every scale to a later distinct scale through monotonically changing information levels.
use_when: A comparison propagates while a threshold exceeds the level and pays out at equality with the next level.
kind: multiscale
field: Communication complexity and auctions
status: proved
checked: CHECKED by Codex by counting boundary losses per plateau and verifying injectivity
source: https://hexagonmath.org/2612.08360v1 · Hard inputs, scales definition and the own-items versus pool-items proposition for fixed prices
found: 2026-12-26
---

## Statement

PROVED (combinatorial core). Take integers $n\ge1$, $B\ge2$, $R=B^n$ and nondecreasing $q_1,\ldots,q_R$ in $\{0,\ldots,n-1\}$. At $1\le h<R$ set $d_h=n-\max\{u:B^u\mid h\}$. All but at most $2nR/B$ indices k can be assigned distinct $r>k$ on the same constant plateau, with $r-k\le R/B$, all $d_h>q_k$ on $[k,r)$ and exactly one $d_h=q_k+1$ there.

## Why it works

CHECKED. On a plateau of value q shift by $s=B^{n-q-1}$. Discard the last s positions and starts crossing a multiple of Bs in the half-open interval. The first loss is at most R/B per plateau, the second at most $s\lfloor R/(Bs)\rfloor$. One multiple of s survives in each retained interval and it is not a multiple of Bs. Translation is injective and target plateaus are disjoint. If a unit charge loses at most $\epsilon/R$ each step, the loss before collection is at most $\epsilon/B$.

PROVED in the source. Hidden test rows are first decoupled under a reference law by an information bound, then a bounded density restores the labels. Completing a group at the distinguished threshold makes later pool items sufficiently attractive to pay the charge.

## Limits

The exceptional fraction is useful for B large compared with n. R grows exponentially in n. A varying charge needs a separate upper bound on discarded mass. I did not check the whole communication lower bound.

## Tried on

- Yang–Mills (2026-12-26) · ARGUED. No direct use. A bounded monotone hierarchy of Wilson errors with a strict improvement at a scheduled level is missing. A constant error across scales passes propagation alone.
