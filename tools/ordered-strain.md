---
name: Riccati law for ordered positive layers
does: Turns triangular damping by previous layers into an exact singular coefficient for the total.
use_when: Each positive scale is damped by the accumulated contribution of all larger scales.
kind: multiscale
field: Nonlinear PDE
status: proved
checked: Codex — checked diagonal subtraction and reciprocal squeeze
source: https://hexagonmath.org/2612.08314v1 §5, evolution of rates and time law at the singular point
found: 2026-12-26
---

## Statement

PROVED mechanism in abstract form. Let positive \(C^1\) functions \(q_j\) on \([0,T]\), \(T>0,\ j\ge1\), be uniformly bounded with \(\sum_j q_j(0)=\infty\). Assume
\[
 q_j'=(-b_j P_j+E_j)q_j,\qquad P_j=\sum_{i<j}q_i,
\]
with bounded coefficients, \(b_j\to4\) uniformly in time. Then \(Q(s)=\sum_j q_j(s)<\infty\) for \(s>0\) and \(sQ(s)\to1/2\) as \(s\downarrow0\).

## Why it works

CHECKED. For \(Q_n=\sum_{j\le n}q_j\) use \(2\sum_{j\le n}q_jP_j=Q_n^2-\sum_{j\le n}q_j^2\). The diagonal is at most a constant times \(Q_n\). For arbitrary \(0<\delta<1\) absorb the tail coefficient error into \(\delta Q_n^2\), the finite prefix into \(C_\delta Q_n\). Thus \(u_n=1/Q_n\) satisfies \(2-\delta-C_\delta u_n\le u_n'\le2+\delta+C_\delta u_n\). Integrate with exponential factors, let \(n\to\infty\) first using \(u_n(0)\to0\), then divide by \(s\), send \(s\downarrow0\) and finally \(\delta\downarrow0\).

PROVED application. Odd symmetry and thin tilted supports give strains of one sign. Opposite logarithmic coordinate rates cancel in the area product while the radial kernel contributes the limiting four. Reverse time to obtain terminal loss of Lipschitz velocity.

## Limits

The signs, bounded diagonal cost and uniform coefficient convergence are essential to this argument. I did not check every annulus estimate or the construction’s strong limit.

## Tried on

- Yang–Mills (2026-12-26) — ARGUED, untested. Try accumulating positive contributions to a running response. Drop the idea if scale interactions have alternating signs or are restricted to nearest neighbours. A quadratic scalar law does not distinguish abelian dynamics by itself.
