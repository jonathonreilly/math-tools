---
name: Recovering fibre mass from a determinant class
does: Control of a normalized direct-image determinant turns a large total mixed volume into a lower bound for the generic rank.
use_when: The pushforward is only pseudo-effective and a rank fraction must survive a restriction or blowup.
kind: bound
field: Complex geometry and intersection theory
status: proved
checked: CHECKED by Codex for the leading coefficients, mixed-intersection ratios and product case.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Log-abundance-for-compact-Kahler-spaces-under-logarithmic-Iitaka-subadditivity-October-6-2026/build/sections/06-simple-nonvanishing.tex#L523-L670 (A direct-image estimate) and https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Log-abundance-for-compact-Kahler-spaces-under-logarithmic-Iitaka-subadditivity-October-6-2026/build/sections/06-simple-nonvanishing.tex#L760-L935 (Restriction to the diagonal)
found: 2026-12-26
---

## Statement

**PROVED.** Let \(f:U\to Z\) be surjective projective between smooth connected compact Kähler manifolds of dimensions \(b+e,b\) with \(b,e\ge1\). Let \(\beta=f^*G+c_1(\Lambda)\) be Kähler, \(G\) a real Bott–Chern \((1,1)\)-class and \(\Lambda\) a rational holomorphic line. Put \(w=\int_{U_z}\beta^e\) on a general fibre. For sufficiently divisible \(j\to\infty\) write \(F_j=f_*\mathcal O_U(j\Lambda)\), \(R_j=\operatorname{rk}F_j\). Then
\[
 R_j=\frac{w j^e}{e!}+O(j^{e-1}),\qquad
 B=G+\lim_j\frac{c_1(\det F_j)}{j R_j}
   =\frac{f_*\beta^{e+1}}{(e+1)w}
\]
where the class \(B\) is pseudo-effective, and
\[
 \int_U\beta^{b+e}\le(e+1)^b w\,\operatorname{vol}(B).
\]
For instance, if \(F_j\subset\operatorname{Sym}^{js} E\), \(\operatorname{rk}E=e+1\), \(s>0\) rational and \(js\) integral, its limiting rank fraction is \(w/s^e\).

## Why it works

**PROVED.** Relative ampleness gives higher direct image vanishing. **CITED.** Analytic Grothendieck–Riemann–Roch gives the rank and the leading determinant term \(j^{e+1}f_*c_1(\Lambda)^{e+1}/(e+1)!\). Only the term with one base factor must be restored in the numerator for \(B\).

**PROVED.** Flatten over a smooth modification \(p:Z'\to Z\), resolve the main transform, and use the pulled-back form \(\beta'\). The analogous pushforward \(B'\) is nef. On the equidimensional cycle use finite local projections with \(b-1\) base coordinates and \(e+1\) further coordinates. Over a ball of radius \(\delta\) the first give \(O(\delta^{2(b-1)})\). The remaining ranges on compact charts shrink to an image of an \(e\)-dimensional fibre, of zero \(2(e+1)\)-measure. This gives zero Lelong numbers. **CITED.** Regularization and relative negativity give nefness and \(B'=p^*B-[D]\) with \(D\) effective exceptional.

**CHECKED.** With \(C=B'+\varepsilon\omega\) Kähler let \(I_k=\int(\beta')^{e+k}f'^*C^{b-k}\). Then \(I_0=w\int C^b\), \(I_1=(e+1)w\int B'C^{b-1}\le(e+1)I_0\). Mixed nef log-concavity bounds every subsequent positive ratio by \(e+1\). Let \(\varepsilon\downarrow0\) and use \(\int(B')^b\le\operatorname{vol}(B)\).

## Limits

**CHECKED.** On a product with the sum of two Kähler classes, the pullback from the base is the horizontal term and \(B=G\) for a purely vertical \(\Lambda\). The exact coefficient is \(\binom{b+e}{b}\le(e+1)^b\). The loss is exponential in \(b\). I did not reconstruct analytic flattening or verify all projection charts. Replacing \(\operatorname{vol}(B)\) by a top self-intersection without nefness is unjustified.

## Tried on

- **ARGUED · Yang–Mills (2026-12-26).** No useful bound seen. A number of horizontal degrees of freedom growing with the boundary would make the displayed loss unbounded.
- **ARGUED · Kähler nonvanishing (2026-12-26).** In the source, integrate a restricted volume in a diagonal pole parameter \(s\), find a slice of mass \(\gtrsim q s^e\), and use \(\operatorname{vol}(B)\lesssim q\) to force a positive rank fraction. The first test elsewhere is whether the determinant bound survives at that same slice.
