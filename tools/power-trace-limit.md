---
name: Removing a fixed twist by tracing over power maps
does: Convert positive metrics at unbounded degrees into a nonzero plurisubharmonic quadratic defined on every fibre.
use_when: A fixed twist becomes negligible under ramified covers and the limiting metric is needed on a divisor.
kind: comparison
field: Complex differential geometry
status: proved
checked: Codex checked the frame scaling, nonvanishing estimate and polarization at exceptional fibres.
source: https://github.com/openai/math/blob/25d68c071b/preprints/ample-rank-two-bundles-on-the-quadric-surface-without-griffiths-positive-metrics-September-24-2026/paper.pdf §4, limit proposition and final remark
found: 2026-12-26
---

## Statement

**PROVED.** Let $S=\mathbb P^1\times\mathbb P^1$, $f_m$ the $m$th power on homogeneous coordinates in both factors and $P=\mathcal O(1,1)$. For a positive-rank holomorphic bundle $G$, suppose $f_m^*G\otimes P$ has a smooth strictly Griffiths-positive Hermitian metric for infinitely many integers $m>0$. Then $G^\vee$ carries a nonzero finite nonnegative plurisubharmonic function $q$ on the total space, a positive semidefinite Hermitian quadratic on each fibre, even over the branch curves.

## Why it works

**PROVED.** In a local frame $t$ of $P^{-1}$ average squared dual norms
\[
 q_{m,t}(x,v)=m^{-2}\sum_{f_m(y)=x}
 \|v\otimes(f_m^*t)^{1/m}(y)\|_m^2.
\]
Use $f_m^*P^{-1}=P^{-m}$. Roots differ by phases. Count multiplicities for continuity. Dual negativity gives joint plurisubharmonicity off branching, then removability extends it. The change $t\mapsto gt$ multiplies by $|g|^{2/m}$. Normalize the maximum of $q_{m,t}|t|_0^{-2/m}$ on the background unit sphere to one. Local coefficient matrices are bounded and their weak subsequential limit has untwisted transitions.

**CHECKED.** Extract maximizing pairs converging to $(x_*,c)$ in a fixed chart. The coefficient bound lets one replace their vectors by the constant $c$ with error tending to zero. On a ball of fixed radius $\rho$ around the moving centre, the integral for $c$ is at least $\operatorname{Vol}(B_\rho)/2$ by submean for large $m$. A fixed smooth cutoff dominating those balls witnesses a nonzero weak limit. Convolve in the base at fixed radius before taking the weak limit. Radial means decrease as radius shrinks. Values on $e_i,e_i+e_j,e_i+i e_j$ recover every matrix entry by polarization at each point. The resulting plurisubharmonic representatives agree everywhere since they agree almost everywhere.

## Limits

**CHECKED.** $(1+|x|^{2/m})|v|^2$ has a raw limit with a dip at zero, violating upper semicontinuity there. Use the canonical representative directly in bundle identities. No convergence of restrictions to a divisor, lower bound on rank or effective threshold follows. **CITED.** I used the standard removability and decreasing-limit theorems.

## Tried on

- Yang–Mills (2026-12-26) — **ARGUED, untested.** For fixed finite-dimensional holomorphic boundary probes, use submean on a normalized excess response to prevent a moving witness disappearing in a weak limit. Kill the idea if the probe rank grows, the radius shrinks with the cutoff, or vacuum subtraction loses plurisubharmonicity. A positive representative alone also works in abelian models and supplies no gap.
- Yang–Mills high weights (2026-12-26) — **CHECKED, failed for raw characters.** Normalize the degree-$n$ SU(2) character at the identity to one. On the complexified diagonal $\operatorname{diag}(e^z,e^{-z})$ it is $\sum_{j=0}^n e^{(n-2j)z}/(n+1)$. At any fixed real $z>0$ this is at least $e^{nz}/(n+1)$. Uniform boundedness on a common complex neighborhood fails. Normalizing by that larger maximum drives the value at the identity to zero.
