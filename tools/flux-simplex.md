---
name: "Weighted Barta witnesses across a simplex"
does: "Certify a lower bound on a whole family of eigenfunction averages by checking fluxes only at parameter vertices."
use_when: "The anisotropy and desired potential are affine and a common nonnegative weight can be used on each cell."
kind: bound
field: "Elliptic spectral theory"
status: proved
checked: "CHECKED by Codex. Verified both integration-by-parts signs and the convex interpolation including vanishing coefficients."
source: "https://hexagonmath.org/2612.07425v1 §4 weighted Barta identity, §6 perspective proposition, final verification note"
found: 2026-12-28
---

## Statement

**PROVED** in four variables. Write \(v\in H^1_0(\Omega)\) real, normalized in \(L^2\), extended by zero from a bounded open set and solving \(-\sum a_k\partial_k^2v=\mu^2v\) weakly there, \(a_k>0\). On a bounded open \(D\) of null boundary measure use a common \(w\in C_c^1\cap W^{2,\infty}\) positive on \(D\), supported in \(\overline D\). For flux \(J\in C_c\cap W^{1,\infty}\) also supported there with \(J_k^2/w\) bounded on \(D\), put
\[
 B(a,J)=\mu^2w+\sum_k(a_k\partial_k^2 w/2+\partial_k J_k+J_k^2/(a_k w)).
\]
Suppose \(a=\sum_i t_i a^i,\ P=\sum_i t_iP^i\) are convex combinations with the same weights, \(a^i\ge0\) and bounded measurable potentials. If \(a^i_k=0\), require \(J^i_k=0\) and omit that summand. If each \(P^i\ge B(a^i,J^i)+\kappa_i\) a.e. inside and \(P^i\ge\kappa_i\) a.e. outside, then \(\int Pv^2\ge\sum_i t_i\kappa_i\).

## Why it works

**CHECKED.** Take \(J=\sum_i t_i J^i\). Weighted Cauchy gives \(J_k^2/a_k\le\sum_{i:a^i_k>0} t_i(J^i_k)^2/a^i_k\). All other terms are affine. Test the eigen-equation with \(wv\) and integrate twice, once using \(\partial_k w\) and once using \(J_k\). This gives
\[
 \int_D B(a,J)v^2=\int_D w\sum_k a_k\big(\partial_kv-J_kv/(a_kw)\big)^2\ge0 .
\]
Only the interior mixture needs an eigenfunction. The flux need not come from a logarithmic gradient.

## Limits

Do not interpolate unrelated weights and coefficients simultaneously by this argument. A moving support also needs a new check. The paper's full anisotropy cover uses numerical interval certificates. Its described Lean theorem assumes the cover, reduction and ball spectrum. I did not replay them.

## Tried on

- **Yang–Mills (2026-12-28)** **ARGUED, open diagnostic.** Try a fixed positive weight on a cell of a gauge-invariant variational bound, with commutator-dependent trial fluxes. Test on commuting holonomies first. If every available flux vanishes there and the required pointwise remainder is negative on a neighborhood, reject the cell. An elliptic gap for sampler dynamics alone would not control physical transfer. The missing Wilson inequality and cutoff-uniform margins remain open.

- **Higher-dimensional PPW eigenvalue sums (2026-12-28)** Try the same perspective inequality after centering. Test a face approaching zero anisotropy before a full search. A fixed ball support can impose incompatible exterior and interior inequalities.
