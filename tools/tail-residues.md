---
name: Residue independence from uniqueness on one end
does: An end condition on primitives makes distinct curve residues linearly independent in a common finite-dimensional cohomology.
use_when: Local residues have meromorphic primitives but the global complex forbids nonzero holomorphic tails.
kind: rigidity
field: Weighted Dolbeault cohomology
status: proved
checked: CHECKED by Codex for propagation of support and a normal test-function argument.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Global-Spherical-Shells-on-Minimal-Surfaces-of-Class-VII-September-24-2026/build/sections/curves.tex#L205-L234 (§5, admissible currents) and https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Global-Spherical-Shells-on-Minimal-Surfaces-of-Class-VII-September-24-2026/build/sections/curves.tex#L296-L378 (§5, residue obstruction) and https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Global-Spherical-Shells-on-Minimal-Surfaces-of-Class-VII-September-24-2026/build/sections/weighted.tex#L504-L534 (§4, uniqueness at the positive end)
found: 2026-12-26
---

## Statement

**PROVED (support argument).** On a connected complex surface \(Y\) with a height \(h\) unbounded above and a holomorphic line bundle \(F\), take a Dolbeault subcomplex of distributional \((2,q)\)-forms with values in \(F\). Suppose any degree-zero primitive whose derivative has support bounded above in height vanishes on a positive tail. Let \(B_i\) be distinct closed irreducible analytic curves, individually bounded above in height. On each normalization take a nonzero holomorphic one-form with coefficients in the pulled-back \(F\). Assume its pushforward current belongs to this complex. Their degree-one classes are linearly independent. In particular their number cannot exceed the dimension of this cohomology.

## Why it works

**PROVED.** Pair a pushforward with a compactly supported test form by integrating on the normalization. Stokes gives closedness. For a finite exact combination the primitive vanishes first on a common positive tail and then throughout the complement by holomorphicity and connectedness. Paths can avoid the curves there by transversality.

**CHECKED.** At an isolated smooth patch of one curve take \(w=0\) as normal equation. In a holomorphic frame the primitive is \(u\,dz\wedge dw\) supported on the curve. The normal coefficient of its derivative is \(\partial_{\bar w}u\). Test against \(\psi(z)\chi(w)\) with \(\chi=1\) near zero. The derivative of the test function in the normal direction vanishes near the support, so the pairing is zero. A nonzero density \(a(z)\delta_0(w)\) gives a nonzero pairing for some \(\psi\). This bypasses expansion into all normal jets.

## Limits

**PROVED.** The paper uses Sobolev orders \(-3-q\) with rates \((-\epsilon,b)\), \(b>\epsilon>0\). A common negative-slab mass exponent \(\mu<b\) suffices even with different prefactors. Without the support conclusion a principal-value pole can produce a delta. I did not verify Fredholmness, contour continuation or the surface-specific tail theorem.

## Tried on

- **ARGUED · Yang–Mills (2026-12-26).** No use seen. Inverting a transfer generator typically leaves a nonzero tail. Decay alone fails the support test.
- **ARGUED · Global spherical shell problem (2026-12-26).** A plane component would supply infinitely many distinct translates after [gauge cancellation](cylinder-gauge.md). Check that one bundle and one pair of rates cover all translates. Worked under the paper's weighted theory.
