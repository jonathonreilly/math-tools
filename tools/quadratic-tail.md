---
name: Cancellation in a square-root convolution tail
does: Remove a spurious inverse-time term from the tail of a self-convolution.
use_when: The leading coefficient decays as k to the power minus three halves and crude quadratic errors accumulate logarithmically.
kind: bound
field: Random walk asymptotics
status: proved
checked: Independent binomial-series argument and tail split by Codex (hand check)
source: https://hexagonmath.org/2612.09516v1 §4, scalar quadratic defect
found: 2026-12-29
---

## Statement

PROVED for $W_k=k^{-3/2}$, $k\ge1$. Write $\bar P=\sum_{k>n}P_k$, $P(1)=\sum_{k\ge1}P_k$, and use time convolution for products. Then
$$\Delta_n(W,W):=\overline{W^2}-2W(1)\bar W=O(n^{-3/2}).$$
CHECKED extension. The same bound holds for any $W_k=c k^{-3/2}+O(k^{-5/2})$ with fixed real or complex $c$.

## Why it works

PROVED. The sum over $i,j\le n$, $i+j>n$ has leading term $4/n$ from $\int_0^1 x^{-3/2}((1-x)^{-1/2}-1)\,dx=2$. Subtract the double tail, also $4/n$ to this order.

CHECKED independently. For $L(z)=1-\sqrt{1-z}$, $L(1)=1$ and $L^2=2L-z$, so its defect vanishes exactly for $n\ge1$. The coefficient $\binom{2k}k/(4^k(2k-1))$ is $k^{-3/2}/(2\sqrt\pi)+O(k^{-5/2})$ by Stirling. Subtract $2c\sqrt\pi L$. In each remaining mixed defect take indices $i$ from the $O(i^{-5/2})$ remainder and $j$ from an $O(j^{-3/2})$ sequence. On the finite triangle with $i\le n/2$, sum $O(i n^{-3/2})$ against the remainder. For $i>n/2$, its entire tail is $O(n^{-3/2})$ and the other sequence summable. The double tail costs $O(n^{-2})$.

## Limits

The power matters. A generic $O(k^{-3/2})$ bound alone does not justify this subtraction. The paper separately handles periodic fluctuations and direction-dependent errors. I did not check the full sum over directions.

## Tried on

- Yang–Mills (2026-12-29), ARGUED, untested. If a boundary renewal expansion produces this leading term, subtract its exact discrete model before summing modes. Reject if remainders lack a uniform summable bound. A power tail with its quadratic term removed is still compatible with zero gap.
