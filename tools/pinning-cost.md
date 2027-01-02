---
name: Sharp cost of a common proposal for translated Gibbs laws
does: Compute the best worst-pin mean cost and retained mass over all nonnegative rejection representations.
use_when: An insertion or thinning argument requires small repulsion against every pin after changing one-site weights.
kind: bound
field: Gibbs measures
status: claimed
checked: CHECKED by Codex · derived both optima using Haar averaging and a separate density-envelope bound
source: https://hexagonmath.org/2612.09600v1 · Motivation only, alternating repulsive subset selection in Healing-Scale Worldline Selection. The minimax calculation is derived here
found: 2026-12-29
---

## Statement

CHECKED here by hand. This is a test of the paper’s hypotheses. On a compact metrizable group with probability Haar measure \(dx\), let \(\ell\) be continuous real, \(M=\max\ell,\ \bar\ell=\int\ell\,dx,\ Z=\int e^\ell dx\). For every pin \(y\) let \(p_y(x)=e^{\ell(y^{-1}x)}/Z\). Take a common probability density \(a\) and jointly measurable costs \(c_y(x)\ge0\) satisfying
\[
 a(x)e^{-c_y(x)}=z_y p_y(x)\quad\text{a.e. in }x,\quad z_y>0.
\]
Over all such representations,
\[
 \inf\sup_y\int a c_y\,dx=M-\bar\ell,\qquad
 \sup\inf_y z_y=Ze^{-M}.
\]
Both are attained by \(a=1,\ c_y=M-\ell(y^{-1}x)\).

## Why it works

CHECKED. If the maximal cost is finite, Jensen bounds \(-\log z_y\) uniformly. Write \(b(y)=\log Z-\log z_y\), so
\(c_y(x)=\log a(x)-\ell(y^{-1}x)+b(y)\).
One fixed pin bounds \(a\) away from zero, and finite mean cost gives integrability of \(a\log a\). Substitute \(x=yg\), use nonnegativity and average in \(y\) to get
\(\int b\ge\ell(g)-\int\log a\) for almost every \(g\). The essential supremum of \(\ell\) is \(M\). Averaging mean costs therefore gives at least \(M-\bar\ell+\int(a-1)\log a\ge M-\bar\ell\).

Independently \(a(x)\ge(\inf_y z_y)p_y(x)\) for almost every pair. Taking the essential supremum in \(y\) then integrating yields the second bound.

## Limits

Every translate must be allowed. An exterior-dependent one-site field, a restriction to typical pins, or integrating over a block first changes the experiment. This argument does not forbid other representations of the total partition function.

## Tried on

- Yang–Mills (2026-12-29) · CHECKED · Worked as a rejection test for an isolated SU(2) Wilson pair. Fix two plaquette links, let the other two vary, and absorb fixed rotations or inversions into Haar coordinates. Then \(\ell(g)=\beta\,\mathrm{Re\,tr}(g)/2,\ \beta\ge0\), so \(M=\beta,\ \bar\ell=0\) by the central sign. The [subset construction](repulsive-subset.md) requires the integrated cost of each pin divided by the unpinned mass to be at most \(1/16\). It fails for every \(\beta>1/16\) in this representation, even with arbitrary unary reweighting. The same obstruction holds for the U(1) cosine. Neither is a gap result.
