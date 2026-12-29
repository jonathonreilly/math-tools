---
name: Simultaneous slicing by a projective family of hypersurfaces
does: Pass a nearby-cycle vanishing test to an arbitrary simultaneous cut without controlling any intermediate singular support.
use_when: Every nonzero combination of the chosen differentials avoids the bad cone and tests survive smooth parameter extension.
kind: local-to-global
field: Microlocal sheaf theory
status: proved
checked: CHECKED by Codex by computing the two fibers and testing cancellation between individually good covectors.
source: https://github.com/openai/math/blob/25d68c071b/preprints/The-Restricted-Geometric-Langlands-Equivalence-in-Positive-Characteristic-September-24-2026/paper.pdf §6, projectivizing the linear system | https://github.com/openai/math/blob/25d68c071b/preprints/Constructible-tame-Hecke-eigensheaves-in-positive-characteristic-October-5-2026/constructible-tame-hecke-eigensheaves-positive-characteristic.pdf §4, the incidence test | https://github.com/openai/math/blob/25d68c071b/preprints/Tame-Hecke-Eigensheaves-with-Several-Marked-Points-October-5-2026/Tame-Hecke-Eigensheaves-with-Several-Marked-Points.pdf §4, the test with several flags
found: 2026-12-26
---

## Statement

**PROVED.** On a finite-type scheme $U$ over a trait, let $x$ be a geometric point on the special fiber, $F$ a bounded constructible $\overline{\mathbb Q}_\ell$-complex on the geometric generic fiber with $\ell$ invertible, $(\Psi F)_x=0$. Let $f_1,\ldots,f_d$ vanish at $x$, $d\ge1$. Suppose the hypersurface nearby-cycle vanishing test holds at every point above $x$ on the affine charts of
$$p:I=\{(u,[c]):\sum c_if_i(u)=0\}\subset U\times\mathbb P^{d-1}\longrightarrow U$$
for the pullback of $F$. Then $(\Psi_Z(F|_{Z_{\bar\eta}}))_x=0$ for $i:Z=V(f_1,\ldots,f_d)\hookrightarrow U$.

A sufficient hypothesis on smooth charts is a hypersurface test stable under smooth product with affine space for all differentials outside the pulled-back bad cone, with the $df_i(x)$ independent on the special fiber and their span meeting that cone only at zero.

## Why it works

**CHECKED.** Derivatives in the coefficient directions vanish over $x$. The remaining differential is a nonzero linear combination of the $df_i$. Proper comparison gives vanishing on $Rp_*p^*F$. On the generic fiber remove the first $d-1$ hyperplane powers from $Rp_*E_I$ for the constant coefficients $E$. Off $Z$ these exhaust the cohomology of $\mathbb P^{d-2}$, over $Z$ the product with $\mathbb P^{d-1}$ leaves exactly the constant top class. Localization therefore identifies the cone with $i_*E_Z(1-d)[2-2d]$. Tensor by $F$ and apply nearby cycles. For $d=1$ the removed sum is empty. Proper base change and the projective bundle formula are CITED.

## Limits

Checking the separate $df_i$ would miss a bad line spanned by $df_1+df_2$. Testing only fixed coefficients does not automatically prove the family test. Existence of sufficiently many cuts through an actual generic stalk is a further geometric step not verified here.

## Tried on

- Yang–Mills (2026-12-26) — ARGUED, no direct use. For any analogous family of source directions test a cancelling linear combination first. Separate bounds miss mixed terms.
- Wild geometric Langlands (2026-12-26) — ARGUED, open. Seek the one-hypersurface test stable under arbitrary smooth chart enlargement.
