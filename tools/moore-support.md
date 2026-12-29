---
name: Choosing a unipotent embedding through a prescribed support point
does: Force a restricted Steinberg tensor product to retain nonprojectivity by solving a reversed Frobenius system.
use_when: A minimal-rank obstruction disappears on every proper subgroup and a generic embedding might miss it.
kind: construction
field: Modular representation theory
status: proved
checked: Codex verified the induced-module hyperplane and the additive polynomial proof including rank one.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Fiber-functors-for-finite-symmetric-tensor-categories-in-positive-characteristic-September-24-2026/paper.pdf §§5–6, support independence, Moore selection and support selection
found: 2026-12-28
---

## Statement

**PROVED.** Let \(k\) be algebraically closed of characteristic \(p>0\), \(E=(\mathbb Z/p)^r,\ r\ge1\), with generators \(g_i\). Let a finite dimensional nonprojective \(kE\)-module \(M\) restrict projectively to every proper subgroup. Take any projective point \([\alpha]\) where \(M\) is not free over \(k[t]/(t^p)\) via \(t=\sum\alpha_i(g_i-1)\). Then there are \(\mathbb F_p\)-independent \(\lambda_i\in k\) satisfying
\[
 \sum_i\alpha_i\lambda_i^{p^j}=0\qquad(0\le j\le r-2).
\]
Embed \(g_i\mapsto\left(\begin{smallmatrix}1&\lambda_i\\0&1\end{smallmatrix}\right)\) in \(SL_2(k)\). The tensor of \(M\) with the restriction of the simple of highest weight \(p^{r-1}-1\) remains nonprojective at that point.

## Why it works

**CITED.** Rank varieties detect projectivity and turn tensor products into intersections. For a nonzero functional \(c:E\to\mathbb F_p\), tensor \(M\) with the regular module of \(E/\ker c\). The result is induced from a projective module, so supports are disjoint. On that regular module \(t\) acts by \(\sum_i\alpha_i((1+z)^{c_i}-1)\) modulo \(z^p\). A nonzero linear coefficient gives an automorphism by substitution. Otherwise the \((p-1)\)st power vanishes, impossible on a free rank-one module. Thus all rational hyperplanes miss \(\alpha\).

**CHECKED.** If \(r=1\) take \(\lambda_1=1\). Otherwise put \(b_i=\alpha_i^{p^{-(r-2)}}\). Take any nonzero kernel vector of the matrix with rows \((b_i^{p^s})_i,\ 0\le s\le r-2\). A row combination has entries \(f(b_i)\) for an additive polynomial of degree at most \(p^{r-2}\). If these are in \(\mathbb F_p\), \(f^p-f\) has \(p^r\) roots and degree at most \(p^{r-1}\), forcing \(f=0\). Thus the kernel is a line and its annihilator contains no nonzero rational vector. Reverse rows and raise to the appropriate powers to get the equations. The first Steinberg factor has one \(p\)-block, so its support tests precisely the linear coefficient as above. Tensor its \(r-1\) successive twists starting at twist zero to impose all the equations.

## Limits

No guarantee for an arbitrary support point with dependent coordinates. The minimal-rank input in §5 uses internal group norms to preserve independent product actions under exact faithful evaluation, then Chouinard and a cited symmetrizer-ideal theorem. I did not rebuild those theorems or the categorical reconstruction.

## Tried on

- **Yang–Mills (2026-12-28), no use seen.** This picks a subgroup in characteristic \(p\) with an exact obstruction. Already the nilpotent truncated polynomial action disappears in the real spectral problem.
