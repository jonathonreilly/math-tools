---
name: Charging missing rows to earlier surpluses
does: Deduce eventual exact occupancy from a discounted prefix bound even with order-one normalized slack.
use_when: Each integer deficit can absorb the local slack and only earlier surpluses can pay for it.
kind: rigidity
field: Additive number theory
status: proved
checked: Geometric charge and graph degree inequalities by hand (Codex)
source: https://hexagonmath.org/2612.08065v2 §1, Theorem 1, pp. 1–2
found: 2026-12-26
---

## Statement

PROVED. For odd $b\ge5$, let $R_a=\{(b^a+b^j)/2:0\le j\le a\}$ and let $C$ in their union have cofinite finite-subset sums. Write $p_a=|C\cap R_a|$, $e_a=(p_a-b+2)_+$, $d_a=(b-2-p_a)_+$. Then
\[
 \sum_{t<m} d_t\le\frac{b-1}{b^2-3b+1}\sum_{a<m} e_a+O_{b,C}(1).
\]
In particular $|C\cap[1,x]|\ge(b-2)\log_b x-O(1)$ with bounded error exactly when $p_a=b-2$ eventually.

## Why it works

CHECKED. Represent $(b^s-1)/2$ in earlier rows. Bound each row's doubled secondary contribution by $\sum_{j\le a} b^j$. Then $\sum_{a<s}(d_a-e_a)b^a\le(b^s-1)/(b-1)^2$. If $t=s-1$ is deficient, $e_t=0$ and $d_t\ge1$. Thus $(1-b/(b-1)^2)d_t\le\sum_{a<t}e_a b^{a-t}$. Sum the kernel, whose mass is $1/(b-1)$. The resulting coefficient is below one.

PROVED attainment. Put $r=b-1,s=4r,L=(b^s-1)/2$. For $n\in[L,2L]$ add $r$ to each of the $s$ digits of $2n-2L$. The resulting even-sum degree list in $[r,2r]$ is graphical by Erdős–Gallai (CITED). Indeed for the top $k\le r$ use $k(s-1)\ge2rk$, otherwise the slack is at least $(k-2r)^2$. Each simple edge contributes one distinct summand. Thereafter keep each row's endpoints and any $b-4$ interior values. The interval length reaches the next row minimum by using the minimum first.

## Limits

Cofiniteness suffices because only late targets enter. This mechanism requires integral deficits and coefficient below one. The separate [kernel verification](reflected-holes.md) handles the base-five starting interval.

## Tried on

- Yang–Mills (2026-12-26) — ARGUED. No direct use seen. A continuous defect can sit below the slack on every scale. One would need quantized losses and uniform charging first.
