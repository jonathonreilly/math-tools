---
name: Removing the lowest mass on both outer legs
does: Extract the leading coefficient of an integrated three-point function with exponentially small edge errors.
use_when: An isolated mass is visible and a middle insertion can be unbounded.
kind: decay-and-gaps
field: Euclidean field theory
status: proved
checked: CHECKED by Codex by integrating the two shifted operators and separating the two edges by hand
source: https://doi.org/10.5281/zenodo.25649157 pp. 3–5, Lemmas 3.1–3.2 and (3.5)–(3.6)
found: 2026-12-26
---

## Statement

PROVED in the paper in the Ising setting. Here is the analytic part. Write \(L_x=m^2-\partial_x^2\), \(H=e^{m(U+V)}F\), \(m>0\), \(U,V\ge b>0\). Suppose \(F\) has continuous mixed partials through order two in each variable. Assume \(F,L_UF,L_VF\) and their first derivatives in the untouched variable (both variables for \(F\)) vanish at infinity in that variable with the other fixed. For some \(d>0\) assume
\[
 |L_UL_VF|\le Ce^{-(m+d)(U+V)},\qquad
 |L_UF(U,b)|+|L_VF(b,U)|\le Ce^{-(m+d)U}.
\]
Then \(H=\ell+p(U)+q(V)+r(U,V)\) where \(|p(U)|+|q(U)|\lesssim e^{-dU}\) and \(|r|\lesssim e^{-d(U+V)}\). In particular integrating \(H(s,T-s)\) over \([b,T-b]\) gives \(T\ell+C_b+O((1+T)e^{-dT})\).

## Why it works

CHECKED. Integration by parts gives \((\partial_U+m)F=\int_0^\infty e^{-mt} L_UF(U+t,V)\,dt\). Twice gives \(|H_{UV}|\le C e^{-d(U+V)}/(2m+d)^2\). Integrate from the controlled edges to bound each first derivative uniformly in the other coordinate. Take the two limits and integrate the mixed derivative over the infinite corner for the remainder. Each edge function contributes its improper integral and the constant contributes \(-2b\ell\) to \(C_b\).

PROVED application step. Integrate a centered three-point function over the two outer transverse positions. Applying the Euclidean Klein–Gordon operator to an outer smear kills its entire first shell. Condition on the middle strip, truncate the middle variable at \(K\) and use reflected second moments on the separated legs. The cost is \(K e^{-(m+\eta)(U+V)}+C_n K^{-n}\) for a next-shell separation \(\eta>0\). Choose \(K=e^{\eta(U+V)/4}\), take \(n\) large and interpolate with a spatial exponential bound before integrating. This only needs the spectral improvement after passage to the limit.

## Limits

The mixed estimate alone allows arbitrary one-leg terms in H. Extending to both endpoint intervals needs separate single-leg estimates. CITED spectrum and scaling inputs, the field derivative identification and the scattering argument were not verified here.

## Tried on

- Yang–Mills (2026-12-26) — ARGUED, failed as an entrance. Test a continuous spectral density reaching zero. There is no isolated positive shell to remove. Could measure a response after the stronger isolated-particle statement is available.
