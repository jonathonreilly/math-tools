---
name: Comparing suffix counts after losing endpoints
does: Turn a bound on exceptional paths into uniform initial-state comparison and strict alphabet growth.
use_when: Some endpoints are inaccessible from other states but their total path multiplicity is small.
kind: comparison
field: Digit automata
status: proved
checked: Ratio recursion and amplification by hand (Codex)
source: https://hexagonmath.org/2612.07617v2 §6.3, Lemma 6.2 and Theorem 6.3, pp. 28–29
found: 2026-12-26
---

## Statement

PROVED for digit paths. CHECKED finite formulation. On a common finite state set let every letter have between one and $B$ outgoing paths per state. Count paths $P_s(w)$ with free endpoint. For every length-$h$ block, assume each start has at least $A$ paths, and for each ordered pair $s,s'$ at most $L<A$ paths from $s$ end at states unreachable from $s'$ for this block. Then $\max_s P_s(w)/\min_s P_s(w)\le C=B^h/(1-L/A)$.

If a larger system on the same states includes the old paths and provides at least one extra path from every start for every length-$r$ block, then $P'_s(w)\ge(1+1/(B^r C))^{\lfloor |w|/r\rfloor}P_s(w)$.

## Why it works

CHECKED. Write $w=uv$, $|u|=h$. For shared endpoints charge at most $B^h$ times the comparison count. The rest cost $L\max P(v)$, while the denominator is at least $A\min P(v)$. Iterate. In the enlarged system each extra path earns at least $\min P(v)$ against at most $B^r\max P(v)$ old continuations. Induct from the suffix.

PROVED. For digits $0,\ldots,k$, $k\ge2\ell-1$, a change of incoming carry shifts the required value by at most the carry range. Only the two ends of the gapless interval of possible values can disappear. Complementing digits bounds the upper loss by the same finite count as at zero. For $k\ge\ell^2-1$ the possible first carries contain every residue modulo $\ell$, so the next digit can be $k+1$.

## Limits

Counting lost endpoint labels alone fails when multiplicities vary. Initial-state comparison need not give decay of correlations. No verification of the window-minimum classification.

## Tried on

- Yang–Mills (2026-12-26) — ARGUED. A possible test for a positive blocked description is to bound lost **weight** uniformly before summing tails. A block with inaccessible dominant sectors kills the comparison. No positive uniform realization known here. Untested.
