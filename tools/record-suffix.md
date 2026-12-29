---
name: Record times for an anytime lower bound
does: Forces a harmonic loss from cumulative suffix contraction without a pointwise step-size lower bound.
use_when: A scalar product of update factors tends to zero but individual updates can be missing or irregular.
kind: counterexample
field: Convex optimization
status: proved
checked: CHECKED here, simultaneous suffix estimate, active faces and telescoping
source: https://arxiv.org/pdf/2612.41420v1 §2.1 steps 1–4, pp. 4–7, equations (2.6)–(2.15)
found: 2026-12-26
---

## Statement

PROVED (hard-instance branch). Fix \(\mu,G>0,\ a=G/(3\mu),\ \sqrt5/2<\beta<3/2\). For deterministic steps \(\eta_j\ge0\) let \(y_j=(1-\mu\beta\eta_j)y_{j-1}\) with \(0<|y_j|\le a\) including \(j=0\). Assume factors eventually positive, \(j^{\beta/3}|y_j|\to0\) and pre-update \(y_{j-1}\) distinct among positive steps. At infinitely many \(t\), for each \(1\le m\le t/2\), projected subgradient descent on the radius-\(a\) ball admits a deterministic Borel subgradient oracle on a \(\mu\)-strongly convex \(G\)-Lipschitz function in dimension \(m+2\) with last error \(\ge\mu a^2 H_m/(12t)\). Here \(H_m=\sum_{k=1}^m1/k\).

## Why it works

CHECKED. Take new record minima of the weighted scalar. Concavity gives \(A_k=1-y_t/y_{t-k}\ge\beta k/(3t)\) simultaneously for \(k\le t/2\), and \(A_0=0\). Index orthogonal directions by 0 and \(j=t-m+1,\ldots,t+1\). Put \(b_j=e_j-\sum_{r>j}e_r/(2(t-j+1))\) through \(t\), \(b_{t+1}=e_{t+1}/2\), earlier \(b_j=0\). Add \(\mu a\max_j b_j\cdot x\) to \(\mu\beta\|x\|^2/2\). Start at \(y_0e_0\). Use face \(j\) at update \(j\). Every later face maximizes on \(-b_j\) for nonzero update directions, giving value \(1/(4(t-j+1))\). Earlier nonzero faces give less. The update in the final stretch is a convex combination of the previous iterate and \(-ab_j/\beta\) in the ball since \(\|b_j\|\le\sqrt5/2\). Thus the next face stays active. The scalar coordinate prevents conflicting prescriptions, with arbitrary least active index elsewhere. The same norm bound gives the Lipschitz constant.

Unroll the recursion. Face \(t+1\) contributes \(\mu a^2/(4\beta)\sum_{k=1}^m(A_k-A_{k-1})/k\). Summation by parts has nonnegative coefficients on the \(A_k\), proving the claim.

## Limits

The hard instance depends on \(t,m\). The paper arranges distinctness by avoiding a countable set of polynomial coincidences. This check does not cover the alternative one-dimensional branch or stochastic upper bound.

## Tried on

- Yang–Mills (2026-12-26) — ARGUED, no direct use. Selecting good cutoffs would require a decreasing scalar with a nontrivial power rate and a signed observable that reads suffix increments. Neither follows from asymptotic freedom alone.
