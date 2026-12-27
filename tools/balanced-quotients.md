---
name: Cancelling a common realization before evaluating a singular quotient
does: Uses one relation on dimensions and a second on ranks to extract a leading coefficient from two calibrations.
use_when: Separate determinant comparisons have unmeasured additive constants and their system of auxiliary choices can be made simultaneously.
kind: comparison
field: Arithmetic geometry and special values
status: proved
checked: CHECKED by hand here, including cancellation, logarithmic singularity and the two-anchor formula. The common realization, central comparison and calibrations remain inputs.
source: https://github.com/openai/math/blob/0364b3e06d/preprints/The-strong-Birch-and-Swinnerton-Dyer-conjecture-for-elliptic-curves-over-Q-December-25-2026/build/main.tex#L608-L736 (§1, direct comparison, central value and leading coefficient, §§18–19 and 25)
found: 2026-12-27
---

## Statement

**PROVED in the manuscript.** For finitely many elliptic curves \(E_i/\mathbb Q\), \(n_i\in\mathbb Z\), suppose the products with positive and negative multiplicities are isogenous over \(\overline{\mathbb Q}\) and have equal total Mordell–Weil rank over \(\mathbb Q\). Then \(U(s)=\prod L(E_i,s)^{n_i}\) is regular and nonzero at 1 and \(U(1)=\prod B(E_i)^{n_i}\), with
\[
 B(E)=\frac{\Omega_E\,\operatorname{Reg}_E\,|\Sha(E/\mathbb Q)|\,\prod_p c_p(E)}
 {|E(\mathbb Q)_{\rm tors}|^2}.
\]
Here \(\Omega_E\) integrates the absolute minimal invariant differential over all real components, the regulator is on a free basis with the Néron–Tate form for \(2[0]\) in the paper's convention, \(c_p\) are Tamagawa numbers and the empty determinant is one. Finiteness is a separate input.

**CHECKED, portable part.** For any meromorphic germs \(L_i\) at a real point, positive immediately to its right, write \(c_i\) for their first nonzero coefficients. If a balanced sum \(\sum n_i\log|L_i|\) agrees almost everywhere with a harmonic germ of value \(\sum n_i\log B_i\) for \(B_i>0\), then \(\prod c_i^{n_i}=\prod B_i^{n_i}\) and the signed sum of orders vanishes. It suffices to compare potentials modulo any nuisance terms whose coefficient vectors are annihilated by \(n\).

## Why it works

**CHECKED.** A remaining order would contribute a nonzero multiple of \(\log|s-1|\), impossible for a harmonic germ by circle averaging. The constant term gives the modulus and right-hand positivity fixes its sign. Among geometric twists with ranks \(r,0,1\), take weights \(1,r-1,-r\). Both the sum and rank sum vanish. Thus for \(D_i=c_i/B_i\),
\[
 D_E=D_1^r D_0^{1-r}.
\]
To deduce \(D_E=1\) requires both calibrations, or the corresponding combination.

**PROVED / CITED.** The paper reserves one diagram with all marks at integers \(n\ge2\), a CM reference and compatible isogenies, multiples of inverses and conjugates. §§17–18 give the Euler comparison for sum-zero weights by [freezing](arithmetic-freezing.md) and [sampling](harmonic-samples.md). At the center geometric isogeny compares period directions and equal rank cancels split tori in the height extensions. This uses the separate *Periods, heights and regulators* [IV], Thm. 1.1, plus the punctured harmonicity proved here. [H] supplies nonvanishing to the right. The rank and finiteness papers [R] and [FullSha], the rank-zero and rank-one reference results, and §25 on twists enter the absolute conclusion. They are not consequences of taking a quotient.

## Limits

**CHECKED.** Equal dimensions and equal ranks alone do not imply geometric isogeny. Independent constructions may have independent constants. Even all balanced tests leave \(D_i=\exp(a+b r_i)\) invisible.

## Tried on

- **ARGUED · Yang–Mills (2026-12-27), open with a failed shortcut.** For \(F_D=\log Z_D\) set \(\Phi_D=16F_D-F_{2D}\). The next difference \(\Phi_D-\Phi_{2D}=16F_D-17F_{2D}+F_{4D}\) kills a volume term and a constant per torus. Insert \(F_D=fD^4+c\). All next differences vanish but the target is \(15c\). Thus an independently normalized anchor is essential. With normalized Haar measure the coupling-zero anchor is available. Test the signed integral in the coverage report before bounding absolute local errors. Cancellation alone also works in a massless model.
- **ARGUED · BSD over number fields (2026-12-27), untested.** In a common twist family test whether periods and all height-torus terms have the same two coefficient vectors after restriction of scalars. Additional independent local contributions require additional relations or calibrations.
