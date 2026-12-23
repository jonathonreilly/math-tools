---
name: Linear lifting by summable compact trace increments
does: Lift a linear defect through a quotient using only individual lifts of indicator functions.
use_when: A trace is approachable by compact maps with controlled total variation along the approximation sequence.
kind: local-to-global
field: Banach spaces and BV extension
status: proved
checked: Codex derived the explicit norm loss for the abstract step
source: https://github.com/tmrajala/ai-mathematics/blob/69315f882a1ff2daba92c8aace17aeb3d2708719/linear-extension.tex §§7–8, TeX lines 789–870
found: 2026-12-22
---

## Statement

PROVED in the trace construction, CHECKED abstract form. Let $X,Z$ be Banach spaces, $Q:Z\to L^1(S,\sigma)$ bounded linear, $S$ a countable disjoint union of finite-measure pieces $P_i$. For every measurable $D\subset P_i$ assume $Qz_D=1_D,\ \|z_D\|\le C\sigma(D)$. Let compact linear maps $D_{ik}:X\to L^1(P_i)$, $k\ge0,\ D_{i,-1}=0$, converge pointwise in norm to $J_i$ with
$\sum_{i,k}\|(D_{ik}-D_{i,k-1})x\|_1\le A\|x\|$.
Then for each $\epsilon>0$ there is a bounded linear $R:X\to Z$ with $QRx=\oplus_i J_i x,\ \|R\|\le C(A+2\epsilon)$.

## Why it works

CHECKED. Choose errors of total at most $\epsilon$. Approximate each compact image of the unit ball with a finite net, approximate that net by simple functions, and take cell averages on their common partition. Contractivity and arbitrary net accuracy give step-valued linear maps within the prescribed operator errors. Increments between successive approximations use common refinements. Replace each cell indicator by its fixed lift. The triangle inequality and disjointness cost exactly the upper factor $C$. Every approximation error occurs at most twice. Sum the lifted series absolutely on each input and telescope after applying $Q$.

## Limits

Pointwise convergence alone need not make the increments summable. The hypothesis sums the norms of the images for each input. The sum of the operator norms may diverge. The construction need not give a section of the whole quotient. I did not check all geometric inputs constructing the trace maps.

## Tried on

- Yang–Mills mass gap (2026-12-22) · ARGUED. Open for simultaneous lifting of many boundary observables. Check scale differences on a normalized high-frequency boundary wave. If their total grows with refinement, this method loses uniformity.
