---
name: Coarea obstruction from long inverse images
does: Forces nonintegrability by combining long fibres with a shrinking image and two integral budgets.
use_when: A topological obstruction forces long lifts of circles around an unknown centre.
kind: counterexample
field: Nonlinear elasticity
status: proved
checked: Codex — checked both Hölder steps, endpoint and centre selection
source: https://hexagonmath.org/2612.08329v1 §§6–7, pinch point and main theorem proof
found: 2026-12-26
---

## Statement

PROVED, slice form. Let \(c>0,\ q>2,\ s>0,\ s(q-2)\ge1\). For each centre \(z\) in a countable dense planar set and a.e. \(0<r<c\) suppose a measured fibre \((\Gamma_{z,r},\mu_{z,r})\) carries positive finite functions \(d,J\). Suppress the subscripts. Assume measurable fibre integrals satisfying
\[
 \int_\Gamma (d/J)\,d\mu\le 2\pi r,\quad
 \sup_z\int_0^c\left(\int_\Gamma J^{q-1}\,d\mu\right)dr<\infty .
\]
If there is a \(z_*\) such that the fibre measure is at least \(c>0\) whenever \(|z-z_*|<r<c\) up to null radii, then
\(\sup_z\int_0^c\left(\int_\Gamma d^{-s-1}\,d\mu\right)dr=\infty\).

## Why it works

CHECKED. Write \(\alpha=\int J^{q-1}\), \(\beta=\int d^{-s-1}\), \(\nu=(s+1)/(q-1)\). Multiply \(d^{-s-1}, d/J, J^{q-1}\) to powers proportional to \(1,s+1,\nu\), normalized to sum to one. The result is one. Hölder on the fibre yields \(r^{-s-1}\le C\beta\alpha^\nu\). Raise to \(1/(1+\nu)\) and integrate from the centre error to \(c\). Hölder bounds the result uniformly if both budgets hold, impossible since \((s+1)/(1+\nu)\ge1\), including logarithmic divergence at equality.

PROVED application. Slice by height and distance in the target. For \(d=\det Dy\) the two-output Jacobian \(J\) is bounded by \(|\operatorname{cof}Dy|\). Coarea would give both budgets on one common good height if the cofactor were in \(L^q\) and \(d^{-s-1}|\operatorname{cof}Dy|\) integrable. Choose that height for countably many centres before approaching the unknown centre.

## Limits

ARGUED. The long-fibre lower bound must survive off-centre perturbations. I did not verify the full trefoil construction or the energy minimizer existence input.

## Tried on

- Yang–Mills (2026-12-26) — ARGUED. No direct use. Long gauge orbits alone do not force length in the physical quotient. The needed Jacobian moment would also have to be uniform in the cutoff.
