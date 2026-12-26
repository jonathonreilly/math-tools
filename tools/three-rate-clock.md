---
name: An exact release time from three integer balances
does: Forces a common payment and simultaneous reset using only linear updates and a scheduled positive payment.
use_when: A conditional zero test has no known big-M bound and errors could cancel over several passes.
kind: logic
field: Integer transition systems
status: proved
checked: CHECKED by Codex for the discount identity, contamination bound and both integrality steps
source: https://arxiv.org/pdf/2612.41275#page=3 (§3, Lemma 3, pp. 3–5, use in §§4–5)
found: 2026-12-26
---

## Statement

**PROVED.** On a finite run take nonnegative integer balances initially and finally zero. At each step $C_{j,t+1}=2^j C_{j,t}+\delta_{j,t}-R_t$ for $j=6,7,8$ and a common nonnegative integer $R_t$. Each opening deposits one unit in each account in order at distinct steps $a<b<c$. All other deposits are zero. Each opening has a release after $c$ requiring $R_t\ge1$. Later openings start strictly after the preceding release. Payments are otherwise allowed at every step. Assume at least one opening, the first with gaps $4h,3h$ for a positive integer $h$. Then its release is the first positive payment, at $r=a+28h$, paying $2^{168h}$ and resetting all three balances.

## Why it works

**CHECKED.** Put $x_t=2^{r-t}$, $W_t=\max(x_t^6,x_t^8)$. Telescoping gives $\sum_t R_t x_t^j=2^{168h}+E_j$ because $6(28)=7(24)=8(21)$. If $s$ is the first payment then later deposits contribute $0\le E_j\le W_s/63$ by a geometric series. Combine the three moments with weights $1,-2,1$. Off $r$, $x_t^6(x_t-1)^2\ge W_t/4$. Hence the weighted payments off $r$ total at most $8W_s/63$. A positive integer at $s\ne r$ is impossible. Now $W_s=1$ and the first payment is short by less than one, so pays in full. No new deposit can fund a later first release.

## Limits

Requires both endpoint resets and integer payments. The source alternates clocks and uses a bounded drift variable to extract a complete pass. I did not verify every edge selector of the undecidability construction.

## Tried on

- Yang–Mills (2026-12-26) · CHECKED a related spectral test in the batch transfer note. The square isolates an excitation by doubling time, using unit multiplicity in place of integer payment. A fixed finite list fails for an eigenvalue approaching the vacuum. The all-time bound on Wilson rectangles remains open.
