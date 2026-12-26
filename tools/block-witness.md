---
name: Pulling aligned block variables back to the original field
does: Use the same terminal cells to certify a microscopic upper mass bound or a separated non-Gaussian continuum moment.
use_when: A multiscale construction has well-aligned coarse variables but they include auxiliary randomness and may not be physical observables.
kind: construction
field: Continuum limits of spin systems
status: proved
checked: CHECKED the conditional factorization, constants, cumulant margin and reflected-state test. The analytic comparison for the actual physical sources was not verified in full.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Sharp-mass-bounds-for-the-two-dimensional-O4-model-September-23-2026/paper.pdf §§10.1–10.2, alignment and support gap | https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/The-canonical-massive-continuum-limit-of-the-two-dimensional-O3-model-October-4-2026/massive-continuum-o3.pdf §§9.1, 10, 11.3, separated fourth cumulant
found: 2026-12-22
---

## Statement

**PROVED · Two distinct conclusions.** Let terminal spins \(V_i\in S^{n-1}\) have a jointly \(O(n)\)-invariant law. Suppose \(E|V_i-V_j|^2\le\varepsilon\) on neighboring sites. Conditioned on original variables, generate spins in disjoint ancestral blocks using independent auxiliary randomness with each kernel reading only its block, including fallback decisions.

1. For two disjoint blocks at graph distance \(r\) in the terminal lattice, the centered physical functions \(F_i=E[V_i^1\mid\text{original variables}]\) have norm at most one and \(E F_iF_j\ge(1-r^2\varepsilon/2)/n\). If this holds in a reflection-positive state with normalized transfer and full gap \(m\) per original step, and their supports are separated in time by at least \(d>0\) original steps, then \(m\le d^{-1}\log(n/(1-r^2\varepsilon/2))\) for positive denominator. The O(4) application uses \(r=3,\varepsilon\le1/9,d=L^N\), giving \((\log8)L^{-N}\).
2. For four fixed cells with separated ordered time supports at bounded mutual graph distances, require more. Let the *specified renormalized physical field* give centered cell smears \(X_i\). Suppose their distinct pair and four-cell moments differ from those of \(V_i^1\) by \(o_H(1)\) uniformly through volume and cutoff limits, with \(\varepsilon=o_H(1)\) for large terminal parameter \(H\). Assume these moments have limits at fixed \(H\), and cell indicators can be approximated in those moments by smooth tests preserving the gaps. Then for sufficiently large fixed \(H\) there are separated smooth tests with a nonzero connected fourth moment. If the pair estimate also holds for two cells reflected across a separated time plane, respecting reflected approximation, reconstruction has a nonzero vacuum complement.

## Why it works

**CHECKED.** A path of \(r\) edges costs at most \(r^2\varepsilon\) in mean-square chord. The dot product is one minus half the squared chord, and isotropy splits it into \(n\) equal terms. Conditional independence makes the two-block product of conditional means exact. Transfer bounds the correlation by \(e^{-md}\) using the gap between the supports, with both half-space norms at most one.

For the second conclusion, telescope bounded component products to replace each spin by the same uniform \(U\in S^{n-1}\) at cost \(O(\sqrt\varepsilon)\). Rotating two coordinates by \(45\) degrees gives \(E U_1^4=3 E U_1^2U_2^2\). Squaring \(\sum U_i^2=1\) gives \(E U_1^4=3/[n(n+2)]\) for \(n\ge2\). Thus the cumulant tends, as \(H\) increases, to
\[
 3/[n(n+2)]-3/n^2=-6/[n^2(n+2)].
\]
For O(3) this is \(-2/15\). Fix \(H\) while the error is smaller than the margin, then smooth. A reflected pair has expectation near \(1/n\), hence positive squared reconstructed norm and zero vacuum expectation.

**PROVED.** The O(3) source transports the joint exponential generating function of the physical smears on a common complex neighborhood. Cauchy estimates transfer its error to the required moments. Boundary strip estimates justify smoothing.

## Limits

An auxiliary conditional expectation can have no limit as a prescribed field. Bounded correlations alone do not prove the second conclusion. Even a nonzero separated cumulant for one composite does not identify a specific interacting gauge theory. The first conclusion bounds the gap from **above**.

## Tried on

- **ARGUED · Yang–Mills (2026-12-22), open for nontriviality.** Use two reflected and four separated gauge-invariant physical smears at one fixed scale. Check first whether subtraction of the identity and one common normalization leave a strictly positive reflected norm uniformly in the cutoff. A witness relying on independent random gauge frames or on coincident products fails. For non-Gaussianity use the actual terminal invariant law. A uniform vector coordinate is not gauge invariant.
