---
name: Private bit pairs for weak interactions
does: A weak finite-range spin factor of either sign becomes positive vertex weights with strict boundary comparison on auxiliary bits.
use_when: A perturbation breaks attraction of spins but a comparison only needs strictly changed boundary incidences.
kind: construction
field: Finite-range Ising models
status: proved
checked: CHECKED by Codex — centering, pattern product, positivity and direction of the odds inequalities. No check of the later interface limit.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/SLE3-universality-for-weak-finite-range-Ising-interactions-September-23-2026/build/sections/06-incidence-comparison.tex#L22-L310 §6, vertex representation through strict incidences
found: 2026-12-22
---

## Statement

**PROVED.** On a square torus large enough to embed the fixed trees below, start with nearest-neighbor weight \(\exp(K_0\sum_{uv}\sigma_u\sigma_v)\), \(K_0>0\). Multiply by translates of a fixed finite list of positive factors on finite supports, all sufficiently close to 1 in sup norm. There are \(M<\infty\) binary signs per edge and positive vertex weights \(W_v(\sigma_v,b_{\partial v})\) whose product sums over bits to this weight times a constant, also with any spins pinned.

For two pin assignments let \(V\) be a union of components of the common free sites. At every outside neighbor require the lower/upper statuses to be free/plus, minus/free or minus/plus. The laws can then be coupled in order on all bits touching \(V\) and all spins in \(V\), even with different fixed values of all other bits.

## Why it works

**PROVED.** Enlarge each support to a connected tree. Reserve two unused bits on every tree edge for each translate and each complete tree pattern \(t\), then choose \(a>0\) by \(M\log\cosh(2a)=2K_0\). Start at \(W_v^0=e^{a\sigma_v\sum b}\). With spins fixed, the private differences \(D_e=b_1-b_2\) are independent, centered and have second moments \(q_e=2\operatorname{sech}^2(a(\sigma_u+\sigma_v))\). Multiply each involved table by
\[
 1+c_{v,t}1_{\sigma_v=t_v}\prod_{e\ni v,\ e\in T}D_e,\qquad
 \prod_{v\in T}c_{v,t}=(F(t)-1)/\prod_{e\in T}q_e(t).
\]
**CHECKED.** Every proper nonempty selection cuts an edge, hence has zero expectation. Selecting all vertices uses every second moment once. Only one pattern matches. Equal absolute roots with one signed coefficient ensure positivity when \(2^{\deg_T v}|c_{v,t}|<1\). The free table at zero perturbation is \(2\cosh(a\sum b)\). Strict convexity of log cosh makes mixed increments positive, and its derivative lies strictly between \(-1,1\), placing free log odds strictly inside the pin values \(\pm2a\). The spin kernel is strictly increasing. Finitely many strict inequalities persist, so common-uniform single-bit updates preserve order, followed by ordered spin sampling.

## Limits

**CHECKED.** No assertion for identical pins touching the comparison set with different exterior bits. The bit budget grows exponentially in tree size. Root extraction gives continuity, and the permitted perturbation can be very small.

## Tried on

- **ARGUED · SU(2) (2026-12-22), untested as a representation only.** For a bounded residual plaquette factor after blocking, try a finite basis expansion with private centered pairs. Discard the comparison route if the unperturbed tables have zero margin or the number of terms needed for a fixed pressure error diverges with refinement. The construction gives no order on group elements.
