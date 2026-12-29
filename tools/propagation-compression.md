---
name: Localizing operator norm by a singular vector
does: Compress a finite-propagation operator to a small neighborhood with loss controlled by growth of one probability measure.
use_when: A weighted small-set estimate is available for every measure on a metric image.
kind: local-to-global
field: Geometric group theory
status: proved
checked: CHECKED by Codex by a sign-free singular-vector proof improving the radius
source: https://hexagonmath.org/2612.07013v1 §2, measure halving implies operator diameter halving, and reduction theorem
found: 2026-12-26
---

## Statement

PROVED in the paper for entrywise nonnegative matrices using a radius \(3R\) enlargement. CHECKED stronger version. Let \(T\) be any complex matrix indexed on both sides by the same finite nonempty metric space \(W\), vanishing at distances \(>R\). For a unit top right singular vector \(h\) put \(\pi(S)=\sum_{x\in S}|h_x|^2\). If \(\pi(Z)>0\) and \(\pi(N_{2R} Z)\le M\pi(Z)\), then for \(U=N_{2R}Z\) and coordinate projection \(P_U\),
\[
\|P_U T P_U\|\ge M^{-1/2}\|T\| .
\]
Neighborhoods are closed. A 1-Lipschitz image of \(Z\) of diameter \(d\) gives image diameter at most \(d+4R\) for \(U\). One may choose \(Z\) by pulling back a set satisfying the same mass bound in the pushforward measure.

## Why it works

CHECKED. Write \(A=P_U T P_U\). For rows in \(Z\), every two-step path contributing to \(T^*T\) stays in \(U\). Thus \(P_Z A^*A P_U h=\|T\|^2 P_Zh\). More sharply,
\[
\|T\|^2\pi(Z)=\langle TP_Zh, A P_Uh\rangle
\le\|T\|\sqrt{\pi(Z)}\,\|A\|\sqrt{\pi(U)}.
\]
Here \(TP_Zh\) is supported within \(R\) of \(Z\). Cancel for nonzero \(T\). No positivity is needed. If a diameter \(\Delta\ge48R\) admits \(d\le\Delta/4\), the new diameter is at most \(\Delta/3\). Recompute the measure at each step. Costs multiply as \(\exp(-\tfrac12\sum\log M_i)\).

## Limits

ARGUED. A large compression is only useful for a global upper bound if every possible small compression is controlled. Each step may change the singular vector. The source spends \(O(R/\log^2 R)\) in log loss per step for \(O(\log R)\) steps. That is subexponential, potentially enormous for a gap test. I did not check its geometric closure theorems or CITED assembly results.

## Tried on

- Yang–Mills (2026-12-26) — ARGUED. Test on the centered transfer operator. Direct configuration-space use fails because a strictly positive Wilson kernel couples arbitrarily distant configurations, and subtracting the vacuum contributes a dense rank-one term. A future local representation would need a uniform tail norm and a total multiplicative loss smaller than its contraction margin.
- Reduced Baum–Connes for CAT(0) groups (2026-12-26) — PROVED reduction in the paper for spaces satisfying the halving hypotheses. The remaining geometric question is whether such sets exist at all required scales.
