---
name: Whole-fibre residue test for denominators
does: A bounded index on a connected reduced fibre kills the character of a cyclic root of the base parameter.
use_when: Ramification multiplicities are unbounded and the deck group can permute every component.
kind: algebraic
field: Logarithmic geometry
status: proved
checked: CHECKED by Codex for the root degree, conductor sign and return to uniform degree
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Relative-denominators-and-effective-systems-for-log-Calabi-Yau-fibrations-September-27-2026/build/sections/residue.tex#L15-L213 (reduced fibre and index) and https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Relative-denominators-and-effective-systems-for-log-Calabi-Yau-fibrations-September-27-2026/build/sections/residue.tex#L214-L416 (cyclic test)
found: 2026-12-26
---

## Statement

**PROVED.** Fix finite \(\Phi\subset[0,1]\cap\mathbb Q\) and \(p_0>0\) integral clearing it. Let \(f:N\to C\) be a projective contraction from a normal integral \(\mathbb Q\)-factorial complex variety of dimension 1 through 4 to a smooth curve. Put \(F=f^*c,\ T=F_{\rm red}\). Suppose \((N,T+H)\) is dlt, \(H\) effective horizontal with coefficients in \(\Phi\), and near \(F\) one has equality of **actual divisors**
\[
 p_0(K_N+T+H)+\operatorname{div}\psi=p_0\beta F
\]
for rational \(\beta\) and nonzero rational function \(\psi\). Then \(p\beta\in\mathbb Z\) for one multiple \(p\) of \(p_0\) depending only on \(\Phi,p_0\). Use a common even multiple also principalizing the adjoint of the entire semi-log-canonical reduced fibre with its induced boundary.

## Why it works

**PROVED.** Let \(p_0\beta=a/m\) in lowest terms. Then \(m\) divides every multiplicity of \(F\). Normalize the pullback under \(w^m=z\), \(z\) a base parameter. Regularity of the generic field extension gives degree \(m\) and connected reduced special fibre upstairs. Generically on a component of multiplicity \(e\), divide \(w\) by a local parameter to power \(e/m\) to obtain a root of a unit. The cover is étale in codimension one. For a top form \(\theta\) defining \(K_N\), the lifted \(\theta^{p_0}\psi w^{-a}\) is a log generator of deck weight \(-a\).

Compare the residues of its \(p/p_0\)-th power with the pulled back degree-\(p\) fibre generator. On each normalized component the ratio is constant. Indeed at a possibly unbounded further power both are generators by Cartier adjunction, so the original rational ratio has zero divisor. At a crossing both tuples have matching nonzero iterated residues because interchanging the normal coordinates contributes \((-1)^p\). Constants coincide around the entire connected graph. Thus the tuple is invariant even if no vertex is fixed.

## Limits

**CHECKED.** The character now gives \(m\mid a(p/p_0)\), hence \(m\mid p/p_0\). Doing this at the auxiliary Cartier power would only give divisibility after an uncontrolled factor. Without gluing, on an \(m\)-cycle the tuple of successive \(m\)-th roots of unity has constant modulus and primitive character. **CITED** global ACC and the index theorem through dimension three supply uniform \(p\). I did not verify the full slc adjunction construction or the preceding curve reduction.

## Tried on

- **ARGUED · Yang–Mills (2026-12-26).** Failed as a direct gap test. Even exact equality across all components only kills a character. A second invariant state can have arbitrarily small positive energy.
- **PROVED · Effective Iitaka problem (2026-12-26).** Applied to the corrected threshold coefficient on transverse curves. The resulting integer controls the moduli part, leaving the discriminant in a descending-chain class.
