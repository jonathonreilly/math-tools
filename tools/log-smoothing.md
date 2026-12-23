---
name: Fractional logarithmic smoothing
does: Absorbs branch-size perturbations of order n over a power of log n into strict recurrence barriers.
use_when: The critical power cancels and the usual inverse-log correction is too small.
kind: multiscale
field: Discrete recurrences and formal analysis
status: proved
checked: First-order expansion including critical exponent zero by Codex (hand check)
source: https://hexagonmath.org/2612.05794v1 §2.3, equation (3), p. 4
found: 2026-12-22
---

## Statement

PROVED as a step in the reported formalization. CHECKED standalone version. Fix finitely many $a_i>0$, $0<b_i<1$, $p\in\mathbb R$ with $\sum a_i b_i^p=1$. Suppose $r_i(n)=b_i n+O(n/(\log n)^{1+\epsilon_i})$, each $\epsilon_i>0$. For $0<\delta<\min\epsilon_i$, set $F_\pm(x)=x^p(1\pm(\log x)^{-\delta})$ for $x>1$. Then
$$\sum a_iF_\pm(r_i(n))-F_\pm(n)
=\pm(\delta\sum a_i b_i^p\log(1/b_i)+o(1))\,n^p(\log n)^{-1-\delta}.$$

## Why it works

CHECKED. Divide by $n^p$. The power factors change by $O((\log n)^{-1-\epsilon_i})$, and $\log r_i=\log n+\log b_i+o(1)$. Taylor expansion of the correction supplies the signed term. This works at $p=0$ too. The paper chooses half the minimum slack.

## Limits

At equality of exponents a branch error can absorb the margin. The full Akra–Bazzi result needs additional hypotheses on the toll and initial values. No Lean replay here.

## Tried on

- Yang–Mills (2026-12-22) — ARGUED. Open as bookkeeping only. Test a proposed nearly marginal blocking recursion by multiplying its per-step relative errors by $k^{1+\epsilon}$ at $n=L^k$. Unbounded growth for every positive $\epsilon$ kills this use. It cannot create the initial small Wilson defect.
