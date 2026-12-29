---
name: Recovering a hypersurface from a split quadratic vertex
does: Convert vanishing at one suspended vertex into vanishing on the original hypersurface by subtracting projective hyperplane classes.
use_when: A pair of correspondences agrees on a diagonal and the conormal coefficient has a transverse zero.
kind: local-to-global
field: Étale cohomology
status: proved
checked: CHECKED by Codex for the étale Jacobian, the middle degree and the vertex reduction, including m equal to one.
source: https://github.com/openai/math/blob/25d68c071b/preprints/The-Restricted-Geometric-Langlands-Equivalence-in-Positive-Characteristic-September-24-2026/paper.pdf §5, diagonal coordinates, §6, the suspended hypersurface | https://github.com/openai/math/blob/25d68c071b/preprints/Constructible-tame-Hecke-eigensheaves-in-positive-characteristic-October-5-2026/constructible-tame-hecke-eigensheaves-positive-characteristic.pdf §4, the one-equation test
found: 2026-12-26
---

## Statement

**PROVED.** Over an algebraically closed field of characteristic different from $\ell$, take a finite-type scheme $B$, $E=\overline{\mathbb Q}_\ell$, a regular function $f$, $i:D=V(f)\hookrightarrow B$, and $m\ge1$. In $\mathbb P^{2m}_B$ put $g:Q=\{\sum_{j=1}^m u_jv_j+fw^2=0\}\to B$. Then
$$\operatorname{Cone}\left(\bigoplus_{j=0}^{2m-1}E_B(-j)[-2j]\xrightarrow{1,h,\ldots,h^{2m-1}} Rg_* E_Q\right)\simeq i_*E_D(-m)[-2m],$$
up to a choice of generator, with $h$ the hyperplane class. No smoothness of $D$ is needed.

On a trait with $\ell$ invertible, use the same equation over a finite-type base and this formula on the geometric generic fiber. For a bounded constructible complex $F$ there on the base, suppose its nearby cycles vanish at a special point $x$ with $f(x)=0$. If those of the pulled-back complex vanish at the single affine vertex over $x$ ($w=1,u=v=0$), then nearby cycles of $F|_{D_{\bar\eta}}$ vanish at $x$.

## Why it works

**CHECKED.** Off $D$ the odd smooth quadrics have precisely the displayed classes. Over $D$ the family is constant. Removing the vertex leaves a line bundle on a smooth even quadric, moving its extra middle class from degree $2m-2$ to $2m$. For $m=1$ the two lines supply two top classes. The hyperplane top power has degree two even on the cone, so exactly one extra class remains. Localization gives the cone formula. Away from the vertex some $u_i$ or $v_i$ is nonzero, so smooth base change gives vanishing there. Apply proper comparison, projection formula and the triangle. The base-change theorems are CITED.

**PROVED construction.** For a smooth map $P\to T$ of relative dimension $2m$ with $T$ smooth, take a smooth diagonal $\Delta/T$ of relative dimension $m$ with ideal generated locally by $v_1,\ldots,v_m$ forming a conormal frame. Write a difference vanishing on it exactly as $\sum u_i v_i$. If the coefficient section on $\Delta$ vanishes with invertible vertical derivative, $(u,v)$ gives étale coordinates over $T$. Indeed the $dv_i$ first cut the relative tangent down to that of $\Delta$, then the $du_i$ kill the remainder. This produces the displayed suspension without dividing by two.

## Limits

Knowing only the value at one diagonal point does not give the derivative along the fiber. One must isolate the vertex and keep the sheaf a pullback. The Hecke transversality and all bad-characteristic hypotheses were not checked.

## Tried on

- Yang–Mills (2026-12-26) — ARGUED, no use seen. Vanishing of a derived stalk does not bound the size of a positive integral. A Gaussian determinant that depends on the mesh would already break a numerical analogy.
- Ramified geometric Langlands (2026-12-26) — PROVED use for the one-point setting of the second source. ARGUED, open for wild levels where a split normal form is missing.
