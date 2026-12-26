---
name: Complex rescaling of a sum of moving quotients
does: Bounds a holomorphic coefficient even when its defining ratios have moving poles.
use_when: Several projective variables satisfy a common linear system and only their sum is regular.
kind: rigidity
field: Differential geometry
status: proved
checked: Codex — checked the limiting modes including denominators tending to zero
source: https://hexagonmath.org/2612.08331v1 §3, curvature estimate and corollary
found: 2026-12-26
---

## Statement

PROVED. Let \(m\ge1,\ c\in\mathbb C,\ r>0\). Suppose \(\kappa\) is holomorphic on \(|t|<r\), with \(m\) holomorphic triples satisfying
\[
 y_i'=\tau_i,\quad \tau_i'=\kappa\nu_i-cy_i,\quad
 \nu_i'=-\kappa\tau_i,\quad y_i\not\equiv0,\qquad
 3\kappa=\sum_i\nu_i/y_i
\]
as a meromorphic identity. Then \(|\kappa(0)|\le C(m)(r^{-1}+\sqrt{|c|})\). An entire solution has constant \(\kappa\).

## Why it works

PROVED. In a violating sequence shrink the discs slightly and maximize distance to the boundary times \(|\kappa|\). At that point \(t_0\) set \(M=|\kappa(t_0)|\). In time \(s=M(t-t_0)\), \(\kappa/M\) is bounded by two on expanding discs, hence has a constant subsequential limit \(k\) of modulus one. Rescale triples to \((y,\tau/M,\nu/M)\), normalize each separately to unit vector at zero, then use continuous dependence. Now \(c/M^2\to0\).

CHECKED. The limit has \(y=A+u,\ \nu=-ku,\ u=Bz+C/z,\ z=e^{iks}\). Identically zero \(y\) forces the whole triple zero. Off the isolated zeros the identity gives \(\sum u/(A+u)=-3\). At infinity each term tends to zero or one, including \(A=B=0\) when the quotient equals one. This rules out blow-up. Apply the bound on all translated discs and Liouville for the final assertion.

## Limits

ARGUED. The estimate retains \(m\), and applies inside a disc. The paper uses another ODE constraint, a projective singularity analysis and a removability argument for the geometric conclusion. I did not audit those in full.

## Tried on

- Chen’s biharmonic submanifold conjecture (2026-12-26) — ARGUED, open for the proposed extension. Test higher codimension for a common scalar coefficient. Independent normal rotations would break the three-variable closure.
- Yang–Mills (2026-12-26) — ARGUED, no direct use. A growing tower of representation ratios defeats the fixed-\(m\) bound.
