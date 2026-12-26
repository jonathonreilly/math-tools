---
name: Rank-one section from a single parabolic fiber
does: Recover a rank-one idempotent in a generically split endomorphism algebra by a trace pairing at one point.
use_when: An unknown change of basis hides a full block triangular algebra and global sections can be evaluated and lifted.
kind: algebraic
field: Vector bundles and linear algebra
status: proved
checked: CHECKED here by matrix units in arbitrary characteristic, the common kernel and the characteristic-polynomial lift. Construction of the ambient orders not audited.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Deterministic-Polynomial-Factorization-over-Prime-Fields-October-4-2026/Deterministic-Polynomial-Factorization-over-Prime-Fields.pdf §6 Splitting on the projective line and Extracting a rank-one fiber idempotent
found: 2026-12-22
---

## Statement

PROVED · Over any field \(k\), suppose a basis of \(\mathcal B\subset M_q(k)\) is given, with \(\mathcal B\) conjugate to the **full** block upper triangular algebra for some block sizes. Linear algebra yields a rank-one idempotent without the conjugation or sizes. For a rank \(q\ge1\) vector bundle \(\mathcal V\) on \(\mathbb P^1_k\), the image of all global endomorphisms at a rational point has this property. Given evaluation in fiber coordinates and linear lifting to global endomorphisms, any lift \(b\) of the constructed idempotent has \(b^q\) a rank-one idempotent on the generic fiber.

## Why it works

PROVED · Compute \(\mathcal N=\{a\in\mathcal B:\operatorname{tr}(ab)=0\ \forall b\in\mathcal B\}\) and \(U=\bigcap_{a\in\mathcal N}\ker a\). Take nonzero \(v\in U\) and a row \(w\) with \(wv=1\). Use \(vw\).

CHECKED · Pairing opposite matrix units detects every entry of each diagonal block, even when its size vanishes in \(k\). Thus \(\mathcal N\) consists of strictly upper blocks and the common kernel is the first block space, including the one-block case. Arbitrary first block rows belong to \(\mathcal B\), and \((vw)^2=vw\). The bundle argument uses the paper's proof of splitting as \(\bigoplus\mathcal O(d_i)\) in decreasing degree. Sections of \(\mathcal O(d_i-d_j)\) evaluate surjectively for nonnegative difference and vanish for negative difference. The coefficients of the lifted characteristic polynomial are global regular functions, hence constant. The polynomial is \(T^{q-1}(T-1)\), so the \(q\)-th power kills the nilpotent part and fixes the simple eigenline.

## Limits

A subalgebra merely contained in a parabolic need not contain such an idempotent. Scalar matrices in dimension two are a counterexample. A single fiber does not generally determine a characteristic polynomial on a nonproper base.

## Tried on

- Yang–Mills (2026-12-22) · ARGUED · No use seen. A finite operator truncation would need an exact algebra of this form. Even a rank-one projection in it gives neither vacuum identification nor a uniform bound on the complementary spectrum.
