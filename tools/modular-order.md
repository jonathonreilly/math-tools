---
name: Genus-one orders from a pair of modular forms
does: A weighted integrability threshold gives the signed common order of two Hodge sections on every smooth base model.
use_when: There is an actual pluricanonical pullback over a genus-one family, possibly without a section or with multiple fibres.
kind: comparison
field: Kähler fibrations and modular forms
status: proved
checked: CHECKED by Codex for both local exponents, signed transformation law and a multiple fibre.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Conditional-good-minimal-models-for-compact-Kahler-fourfolds-October-6-2026/build/sections/positive_dimension.tex#L434-L528 (A threefold base and genus-one orders) and https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Conditional-good-minimal-models-for-compact-Kahler-fourfolds-October-6-2026/build/sections/positive_dimension.tex#L529-L661 (The divisorial order identity) and https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Conditional-good-minimal-models-for-compact-Kahler-fourfolds-October-6-2026/build/sections/positive_dimension.tex#L662-L711 (A klt adjoint on the original base)
found: 2026-12-26
---

## Statement

**PROVED.** Use the resolved situation of a proper surjective holomorphic map \(f:M\to S\) of smooth compact Kähler fourfold to smooth projective threefold, with connected fibres, smooth of genus one over a dense Zariski open \(U\). Suppose there is a specified isomorphism
\[
 mK_M\simeq f^*(mA)+mR
\]
in additive line notation, with \(m>0\) divisible by 12, \(mA\) Cartier and \(mR\) integral effective, supported outside \(f^{-1}U\). Keep the comparison under resolution, adding the relative canonical divisor to \(R\). On \(U\) the \(m\)-th power of the Hodge line of fibre differentials identifies with \(L=m(A-K_S)\). In normalized period frames set \(e_1=E_4^{m/4}\), \(e_2=\Delta_{\rm mod}^{m/12}\), using the weight-four Eisenstein series and modular discriminant.

Both extend as meromorphic sections of \(L\). For each prime \(P\), resolve \(R+f^*P\) to normal crossings. With \(h_E\) the new coefficient of \(R\), \(d_E=\operatorname{ord}_E f^*P\), and \(s\) a local nonvanishing frame,
\[
 \frac1m\min_{i:e_i\not\equiv0}\operatorname{ord}_P(e_i/s)
 = 1-\min_{E\ \mathrm{dominating}\ P}\frac{1+h_E}{d_E}.
\]
Take only components with \(d_E>0\). The same \(m\) works over smooth modifications of the base with \(A\) pulled back and the new canonical bundle used.

## Why it works

**PROVED.** Evaluation trivializes the relative canonical line along each good fibre, so connectedness and the specified comparison identify the powered Hodge line without a flat ambiguity. In a modular fundamental domain the two scalar forms have no common zero even at the cusp. The joint Hodge norm to power \(2/m\) is bounded below and grows at most as a power of \(1+|\log |t||\) transversally to \(P=(t=0)\). **CITED.** Schwarz–Pick on the lifted punctured disk controls the period height.

**PROVED.** Rule out essential singularities before speaking of orders. In a chart \(t=x^d\) the relative pluriform has exponent \(m(h-d+1)\) after division by the base Jacobian. A fixed fibre disk gives \(\|s\|^{2/m}\ge c|t|^{2(h-d+1)/d}\). The modular coefficients therefore have at most poles. Hartogs handles codimension two. If their common order is \(\ell\), the frame norm to power \(2/m\) behaves as \(|t|^{-2\ell/m}\) up to logarithmic powers. The integrability threshold of \(|t|^{-2u}\|s\|^{2/m}\) is \(u=1-\ell/m\). Fubini upstairs gives factors \(|x_E|^{2(h_E-u d_E)}\), hence the other expression.

## Limits

**CHECKED.** A component with \(h=0\) and multiplicity \(d\) computing the minimum gives \(1-1/d\), consistent with the Jacobian bound. On a blowup \(\rho\), the new line is \(\rho^*L-mK_{\rm rel}\). Over a codimension-two centre with unit modular coefficient this subtracts \(m\) on the exceptional prime. Truncating negative orders would break the formula. The local calculation does not construct the given isomorphism. I did not audit the global birational program supplying it.

## Tried on

- **ARGUED · Yang–Mills (2026-12-26).** No direct use seen. Replacing an observable by its integrability exponent loses finite constants. Multiplying it by a large scalar leaves the exponent unchanged.
- **ARGUED · Effective b-semiampleness (2026-12-26).** For other variations look for a bounded-weight collection with a positive joint lower bound at every cusp. A degeneration where all normalized forms decay by a positive power kills this version. Open in that generality.
