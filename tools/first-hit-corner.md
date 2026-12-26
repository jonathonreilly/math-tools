---
name: First-hit derivative test for a pressure corner
does: Detect loss of differentiability at the summability threshold of a free-product walk.
use_when: Excursions return to their departure point and a spatial sum saturates at a time boundary.
kind: decay-and-gaps
field: Random walks on groups
status: proved
checked: CHECKED by Codex on the endpoint exclusion and sign of the derivative jump.
source: https://hexagonmath.org/pdf/2612.08175v2 pp. 3–6, (4), §3 Propositions 2–3
found: 2026-12-26
---

## Statement

PROVED. On the free product of \(m\ge2\) copies of \(\mathbb Z^d\) choose a factor uniformly per step and use the same law \(\kappa\) positive on all \(2d\) signed coordinate steps and supported there. Let \(p_n\) be the resulting law after \(n\) steps. In one factor let \(g(t)=\sum_{n\ge0}t^n\kappa^{*n}(0)\), and \(H_t(x)=E_0[t^{T_x};T_x<\infty]\) for first hit of \(x\ne0\). Assume \(g(1),g'(1)<\infty\) and
\[
z(t)=mt/[1+(m-1)(1-1/g(t))],\qquad z'(t)>0\quad(0\le t\le1).
\]
Set \(L(q,t)=(m-1)\sum_{x\ne0}H_t(x)^q\). If \(L(\alpha,1)=1\) and \(L(b,1)<\infty\) for \(1<b<\alpha\), then \(P(q)=\lim n^{-1}\log\sum p_n^q=-q\log z(t_q)\) for \(q>1\). Here \(t_q=1\) for \(q\ge\alpha\), otherwise \(L(q,t_q)=1\) uniquely in \((0,1)\). The sole possible corner has right derivative minus left derivative
\[
\frac{\alpha z'(1)}{z(1)}\frac{-L_q(\alpha,1)}{L_t(\alpha,1)}
\]
with zero for infinite left time derivative.

## Why it works

Insert exterior excursions before each step in a retained factor. A final excursion is allowed for an endpoint but excluded for a first hit. Reduced words therefore give Green weights \((mg(t)-m+1)\prod H_t(x_i)\) at \(z(t)\). Their \(q\)-powers form a geometric series in word length with ratio \(L\). Positivity makes the Green series' spatial \(\ell^q\) radius \(e^{-P/q}\).

CHECKED. Beyond \(z(1)\), either returns diverge or the effective variable exceeds 1, overwhelming the polynomial support bound \((2n+1)^d\) within a factor. Implicit differentiation gives \(t'_q=-L_q/L_t>0\) before saturation. The smaller-order sum dominates the order derivative near the endpoint since a small power absorbs the logarithm.

## Limits

At the moving order one must justify the slope. Split \(L(q,t_q)-L(\alpha,1)\) at \(L(\alpha,t_q)\). Apply the mean value theorem in order first and take the fixed-order left difference quotient in time. This avoids assuming joint derivative continuity at the boundary. I did not check the numerical dimension cutoffs.

## Tried on

- Yang–Mills (2026-12-26). ARGUED. No direct use. The test fails when an excursion can reenter at a different vertex, as happens on a plaquette. A pressure corner in Rényi order would also need a separate spectral interpretation.
