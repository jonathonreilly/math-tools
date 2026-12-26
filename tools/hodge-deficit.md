---
name: Hodge norm growth from two orthogonal tests
does: A zero cup product saves a fixed power in anisotropic middle-degree norm growth.
use_when: A pointwise variation has one poorly controlled coefficient but two global tests see it in orthogonal spaces.
kind: decay-and-gaps
field: Hodge theory
status: proved
checked: CHECKED by Codex via a sharper two-test inequality with scalar core checked in Lean in work/Deficit.lean
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Uniform-indices-for-semi-log-canonical-log-Calabi-Yau-pairs-October-5-2026/build/sections/hodge.tex#L62-L158 (Hodge norm gap) and https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Uniform-indices-for-semi-log-canonical-log-Calabi-Yau-pairs-October-5-2026/build/sections/diagonal.tex#L416-L532 (diagonal rank application)
found: 2026-12-26
---

## Statement

**PROVED.** Let \(M\) be compact Kähler of complex dimension \(2n\), \(n\ge1\). Let \(D\) be Kähler and \(H\) a smooth closed semipositive \((1,1)\)-form of pointwise rank \(\le n\). For \(z\in H^{n,n}(M)\) with \([H]^n z=0\), \(R\ge1\), and \(N=\binom{2n}n\), the harmonic norm satisfies
\[
 \|z\|_{D+RH}^2\le R^{n-\delta}\|z\|_{D+H}^2 .
\]
The manuscript proves \(\delta=1/(N+2)\). **CHECKED** below is a refinement to \(\delta=1/N\). The Lean proof covers the ordered scalar implication of the refinement. The geometric argument is by hand.

## Why it works

**PROVED setup.** Put \(\omega=D+RH,\ Q=RH\), and let \(\gamma\) represent \(z\) harmonically at the current metric. In a unitary diagonal frame let \(b_i\in[0,1]\) be the eigenvalues of \(Q\), \(b_I=\sum_{i\in I} b_i\). Holding the representative fixed gives an upper derivative in \(\log R\) for the minimum squared norm. The volume contributes \(\sum b_i\) and the two covariant index sets contribute \(-b_I-b_J\). The pointwise loss from rate \(n\) is
\[
 e=\sum_{I,J}(n-\sum b_i+b_I+b_J)|\gamma_{I\bar J}|^2 .
\]
Set \(A=\omega^n\wedge\gamma/n!,\ B=Q^n\wedge\gamma/n!\). Kähler commutation makes \(A\) harmonic. The cup condition makes \(B\) exact. Hence \(A\perp B\).

**CHECKED refinement.** At rank \(n\) let \(a\) be the top form made from the single kernel-kernel coefficient with its sign in \(A\). At lower rank choose measurably an \(n\)-plane in the kernel and use its signed coefficient. For example, work on rank strata and select the first independent projected frame vectors before orthonormalizing. Thus \(B=pa\) where \(p\) is the product of the \(n\) positive eigenvalues at rank \(n\) and zero elsewhere. Every other coefficient pays at least one in \(e\), since cancelling any positive eigenvalue leaves at most \(n-1\) terms. At lower rank every coefficient pays at least one. With \(U=\|\gamma\|^2-\|a\|^2,\ V=\int(n-\mathrm{tr}_\omega Q)|a|^2\,dV_\omega\), one has
\[
 U+V\le\int e,\qquad
 \|a-A\|^2\le(N-1)U,\qquad \|a-B\|^2\le V .
\]
The middle estimate uses only the remaining \(N-1\) diagonal coefficients. The last follows from \((1-p)^2\le n-\mathrm{tr}_\omega Q\), including lower rank.

Orthogonality gives the exact identity
\[
 \|a-A\|^2+\|a-B\|^2-\|a\|^2=\|a-A-B\|^2 .
\]
Thus \(\|\gamma\|^2\le NU+V\le N\int e\). Independently, project \(a\) to the harmonic top forms and their orthogonal complement. Its two projected norms are bounded by those of \(a-B\) and \(a-A\), respectively. Local Lipschitz continuity by metric comparison permits integration of the upper derivative to get the exponent.

## Limits

**CHECKED.** Without the cup condition a flat product of two \(n\)-tori with \(H\) the first Kähler form pulled back and \(z\) the second volume class has squared norm growing as \((1+R)^n\). The binomial loss grows rapidly. Converting this norm growth estimate into a spectral gap requires a separate argument. I did not verify the full diagonal blowup construction bounding Hodge ranks.

## Tried on

- **ARGUED · Yang–Mills (2026-12-26).** Best test in this batch. Look for two maps on a fixed physical block approximating the same exceptional part, with orthogonal outputs by an exact identity. Bound both approximation errors by the complementary energy at a cost independent of the mesh. Try a long-wavelength abelian transverse mode first. If the maps leave it intact and the proposed error bounds are group blind, reject the bounds. Open for Wilson theory. See the [two-test calculation and neutral counterexample](../work/openai/b38/Swap-test.md).
- **PROVED · Index problem (2026-12-26).** A primitive diagonal class of norm \(O(r^{-1/2}+R^{-n/2})\) pairs to a fixed nonzero number with a corrected test killed by \(H^n\). First take \(R\) large, then \(r\), to contradict unbounded rank.
