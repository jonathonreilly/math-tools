---
name: Finite amplitude nets for entropy across separators
does: Converts mean squared error of a finite family of amplitudes into a dependence bound with only a logarithmic charge for family size.
use_when: Conditional densities can spike but their square roots admit a small net and each fixed probe can be controlled on many shells.
kind: local-to-global
field: Information theory and statistical mechanics
status: conditional
checked: Codex — derived the score and finite-family bound by hand, checked the exact loss identities and threshold arithmetic in Lean
source: https://hexagonmath.org/2612.08313v1 §4.1 equation (7) and https://hexagonmath.org/2612.08322v1 §5 net lemma. Local synthesis in work/transfer.md §6.
found: 2026-12-26
---

## Statement

CHECKED by hand, synthesis. Let \(X,B_1,\ldots,B_k,Y\) be standard Borel variables, \(k\ge1\). It suffices that \(X,Y\) are conditionally independent given each \(B_i\). Assume \(P=P_{XY}\ll Q=P_X\otimes P_Y\). Write \(L_y(x)=dP/dQ\) and \(J=\frac12 E_Q[(L-1)^2/(L+1)]\). Choose \(N\ge1\) functions \(v_a\in L^2(P_X;\mathbb C)\) with
\[
 E_Y\min_a\|\sqrt{L_Y}-|v_a|\|_{L^2(P_X)}^2\le\epsilon^2 .
\]
For each \(a\) put \(t_a=(|v_a|^2-1)/(|v_a|^2+1)\) and
\[
 \tau_a(x)=t_a(x)-t_a(x)^2/2-E_{P_X}(t_a+t_a^2/2),
 \qquad S_{ia}=E[\tau_a(X)\mid B_i].
\]
Then
\[
 J\le 2\epsilon^2+\frac1k\log\sum_{a=1}^N E\exp\left(\sum_i S_{ia}\right).
\]
Alternatively generate any jointly distributed records \(R_i\) from the vector of shells and put \(f_{ia}=E[S_{ia}\mid R_i]\), \(C=D(P_R\Vert\bigotimes_iP_{R_i})<\infty\), \(d_i=E\max_a|S_{ia}-f_{ia}|\). Then
\[
 J\le 2\epsilon^2+\frac{\log N+C+\sum_i d_i}{k}.
\]
All expectations defining the probes use the unconditioned sampling law. All logarithms are natural.

## Why it works

CHECKED. Let \(z=(L_y-1)/(L_y+1)\). For each \(y\) outside a null set the loss from replacing the best probe by \(\tau_a\) is exactly
\[
 E_{X|y}[z-\tau_a]=\tfrac12 E_{P_X}[(1+L_y)(z-t_a)^2]\le
 2\|\sqrt{L_y}-|v_a|\|_2^2.
\]
Expand and use \(E_{P_X}(L_y-1)=0\), then apply \((u+v)^2\le(1+u^2)(1+v^2)\). Also \(e^{t-t^2/2}\le1+t+t^2/2\) on \([-1,1]\), since the log difference has derivative \(t(2+t+t^2)/(2+2t+t^2)\). Hence \(E e^{\tau_a}\le1\). Choose the first minimizing index for \(Y\). Conditional independence permits replacing its score in expectation by each \(S_{ia}\). Bound the selected sum by the maximum and apply Jensen to the sum of exponentials. For the alternative first replace by \(f_{ia}\) with cost \(\sum d_i\). Under independent record marginals each exponential product has mean at most one. The entropy variational bound pays \(C\) to restore their joint law.

## Limits

Neither source proves this combined estimate. It needs both amplitude approximation and control of the accumulated probes. A net of normalized multilinear outputs from [projective packing](projective-packing.md) gives a candidate family because taking moduli contracts projective distance. A net of parameters alone may fail near zero. The maximum in \(d_i\) is inside the expectation. A bound for a probe fixed before the draw need not control a probe selected after it.

## Tried on

- Yang–Mills (2026-12-26) — ARGUED, open. On the [opposite slices](opposite-shell.md) take \(k=D/2-1\) separating pairs. Mean squared approximation error at most \(1/24004\) and total record cost including \(\log N\) at most \(k/12002\) suffice on each rectangle. This avoids estimating information at any further boundary. Test one surviving projected variance against the [pair obstruction](../work/2026-12-26/b02/transfer.md) before trying to construct independent records. Neither Wilson input has been established. CHECKED. A chain that carries a fair sign until a final rare readout has \(J=1/7500\) yet fails this sufficient budget for every finite family, as shown in §6 of the note.
