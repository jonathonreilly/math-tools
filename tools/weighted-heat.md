---
name: Temperature weights with a common null flux
does: Turn a family of local quadratic feasibility tests into global heat inequalities and optimize them by a signed recursion.
use_when: Many materials share a conserved current whose pairing with every temperature gradient integrates to zero.
kind: local-to-global
field: Thermoelectric transport
status: proved
checked: CHECKED by Codex by the chain rule and a backwards optimization for finitely many reservoirs
source: https://hexagonmath.org/2612.07149v1 §§3–6, admissible interval, weighted law and flow lemma
found: 2026-12-26
---

## Statement

PROVED, smooth version. In a bounded device, take steady or time-periodic fields with temperature \(T\) in a compact positive interval, \(g=-\nabla T\), stored energy \(h(x,T)\), current \(J\), field \(E\) and heat flux \(q\) satisfying
\[
 \partial_t h+\operatorname{div}q=J\cdot E,\quad
 \int_\Omega u(T)J\cdot g=0
\]
at each time for all continuous \(u\). Allow piecewise smooth materials with continuous temperature and normal heat and current flux. The null integral follows, for example, from solenoidal current with insulated sides and zero total current on each isothermal terminal group. Let continuous \(r,\lambda\) obey
\(J\cdot E+r(T)q\cdot g/T+\lambda(T)J\cdot g\ge0\)
for every allowed local state with one common \(\lambda(T)\) at each temperature. With signed incoming boundary heat \(\mu\) pushed forward to temperature over a period or unit steady time, one has
\[
 \int w\,d\mu\le0,\qquad w(T)=\exp(-\int_{T_0}^T r(s)\,ds/s).
\]

## Why it works

CHECKED. The chain rule for \(\operatorname{div}(wq)\) adds \(wrq\cdot g/T\). Stored heat becomes the time derivative of \(\int_{T_0}^T w(s)h_T(x,s)ds\). Add the null integral with \(u=w\lambda\) and integrate. The slack is exactly the weighted integral of the local nonnegative form.

PROVED. If every bounded measurable \(a\le r\le b\) with bounded measurable endpoints is allowed, for reservoirs \(T_1<\cdots<T_n\) and signed heats \(Q_i\), maximize \(\sum_i Q_i w(T_i)/w(T_1)\) by starting with \(G_n=Q_n\). Put \(G_i=Q_i+G_{i+1}\exp(-\int_{T_i}^{T_{i+1}}r(s)ds/s)\), choosing \(r=a\) on that interval for \(G_{i+1}\ge0\) and \(b\) otherwise. Each propagation is increasing in its input, proving optimality of \(G_1\).

## Limits

ARGUED. Separate material-dependent multipliers need not give a null integral. The converse construction needs more hypotheses than the inequality. I did not verify its stage realization or the measurements.

## Tried on

- Yang–Mills (2026-12-26) — ARGUED. No direct Wilson use identified. A scale-weighted integral needs an exact conservation identity shared across the scales. Convexity alone does not supply one.
