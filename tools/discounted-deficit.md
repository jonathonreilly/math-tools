---
name: Sharp stability from discounted prefix deficits
does: Bound total row imbalance by excess cardinality with an explicit sharp coefficient.
use_when: Geometric growth forces prefix capacity constraints with summably small normalized errors.
kind: rigidity
field: Additive number theory
status: proved
checked: Telescoping coefficients and sharp two-row cycle by hand (Codex)
source: https://hexagonmath.org/2612.08066v2 §3, Theorem 3, p. 3
found: 2026-12-26
---

## Statement

PROVED. Take $(k,m)=(3,3),(3,5),(3,7),(5,3)$ or $(7,3)$ and a finite nonempty $E\subset\mathbb Z_{\ge0}$. Let a subset of the distinct $(k^a+m^b)/2$, $a\ge0,b\in E$, represent every positive integer by finite subset sums. Assign each value to just one representing pair. With $r_a$ the row counts, $M=\sum_{b\in E}m^b$, for every $N\ge1$,
\[
 \sum_{a<N}(r_a-k+1)\ge\frac{k-1}{k+1}\sum_{a<N}|r_a-k+1|-2k(1+M/(k-1)).
\]
The coefficient is optimal allowing choice of finite $E$ and any fixed additive loss.

## Why it works

CHECKED. Set $D_n=k^{-n}\sum_{a<n} r_a k^a-1$. Representing $(k^n-1)/2$ forces $D_n^-\le k^{-n}(1+nM)$, $D^-=\max(-D,0)$. Write $x_a=kD_{a+1}-D_a=r_a-k+1$. Then $(k+1)x_a-(k-1)|x_a|\ge2k(D_{a+1}-D_a)-2(k-1)(kD^-_{a+1}+D^-_a)$. Sum and use $D_N\ge D_0$. This works for any such deficit budget. Bounded excess along an unbounded sequence forces eventual equality by integrality.

PROVED sharpness. After a complete initial interval alternate $2k-1$ and $k-2$ entries using consecutive second exponents from zero. Start late enough to separate rows. With $h_a=(k^a+1)/2$, coverage through $h_a-1$ lets the first row reach $2h_{a+1}-1$, the next $h_{a+2}-1$. Deviations $k,-1$ attain the ratio.

## Limits

The small-exponent budget is fixed. I did not independently check every initial-set enumeration. If the smaller power grows with the row, use the separate geometric charging argument in [row-debt](row-debt.md).

## Tried on

- Yang–Mills (2026-12-26) — ARGUED. No known signed scale budget of this form. A bounded negative part at every scale is insufficient if its sum diverges. No direct use seen.
