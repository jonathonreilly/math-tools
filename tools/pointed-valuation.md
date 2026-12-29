---
name: Preserving distinct divisorial valuations under étale restriction
does: A residue-field preserving point keeps normalized divisorial orders separate and preserves log discrepancies.
use_when: Many divisors were produced on an étale neighbourhood and must be counted on the original function field.
kind: local-to-global
field: Algebraic birational geometry
status: proved
checked: CHECKED by Codex for the residue tensor product, ramification and a splitting example.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Termination-for-projective-log-canonical-fourfolds-with-rational-boundary-September-24-2026/build/sections/04-local-valuations.tex#L458-L553 (§6, degrees on the small model) and https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Termination-for-projective-log-canonical-fourfolds-with-rational-boundary-September-24-2026/build/sections/04-local-valuations.tex#L555-L644 (§6, restriction of valuations)
found: 2026-12-26
---

## Statement

**PROVED.** Let \(q:Y'\to Y\) be dominant étale between normal integral complex varieties, with \(Y\) \(\mathbb Q\)-Gorenstein. Fix a scheme point \(\eta'\) over \(\eta\) inducing an isomorphism of residue fields. Restriction from \(\mathbb C(Y')\) to \(\mathbb C(Y)\) is injective on normalized divisorial valuations centered at \(\overline{\{\eta'\}}\). It gives normalized divisorial valuations centered at \(\overline{\{\eta\}}\) and preserves ordinary log discrepancy. Finiteness of the morphism is unnecessary.

## Why it works

**PROVED.** The function field extension is finite. **CITED.** Finite-extension inequalities preserve residue transcendence degree and give finite index on value groups. Thus the restricted valuation after normalization is divisorial. Realize it by a divisor \(E\) on a smooth proper birational model \(Z\to Y\). The étale base change is smooth and integral, since every component meets the common integral open. Properness over \(Y'\) gives a center.

**CHECKED.** The possible centers with those two projections form
\(\operatorname{Spec}(\kappa(E)\otimes_{\kappa(\eta)}\kappa(\eta'))=\operatorname{Spec}\kappa(E)\).
Here \(\kappa(E)\) is the function field of the divisor. The local ring is an étale extension of the divisor DVR with the same uniformizer. Units have order zero, so the normalized order is unique and already restricts with index one. Étale pullback of the relative canonical divisor then preserves its coefficient. In §6 the point lies over the generic point of a singular curve. The paper takes norms before approximation so it can use that point.

## Limits

**CHECKED.** Fixing the point matters even for an étale double cover of a torus. Under \(z\mapsto z^2\) the orders at \(1\) and \(-1\) both restrict to the order at \(1\). With larger residue fields even a fixed point can leave a split tensor product. I did not check the paper's approximation and extension of line bundles.

## Tried on

- **ARGUED · Yang–Mills (2026-12-26).** No use seen. This distinguishes valuations over a marked center. It gives no comparison of transfer traces across gauge-group covers.
- **ARGUED · Termination of flips (2026-12-26).** To count local witnesses globally, first compute the residue algebra over each center. If it splits, keep only a count after descent. Untested in higher dimensions.
