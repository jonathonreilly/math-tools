---
name: Changing quadratic forms through signed Clifford lifts
does: Transfer an exact multiplication tensor between polarizations using only operations on the two target factors.
use_when: A change of source form is available linearly but no algebraic realization of its spectral projections is known.
kind: algebraic
field: Hodge theory
status: proved
checked: CHECKED by Codex via individual sign reversals, including an opposite overall sign, and the connected lift argument.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/A-Conditional-Reduction-for-Algebraic-Kuga-Satake-Correspondences-September-10-2026/paper.pdf §3 and §6, change of quadratic polarization
found: 2026-12-26
---

## Statement

PROVED. Let $T\subset H^2(S,\mathbb Q)$ be a rational Hodge substructure of K3 type on a complex projective K3 surface. Let $q_0,q_1$ be nondegenerate rational Hodge forms, each definite on the real period plane and of the opposite sign on its $(1,1)$ complement. With $x^2=q_j(x,x)$, put $P^\pm_j=C^\pm(T,q_j)$ with circle acting by left multiplication by $\cos t+\epsilon_j e_1e_2\sin t$, where $\epsilon_j$ is the plane sign and $e_1+i e_2$ spans $H^{2,0}$ with orthogonal unit vectors of norm squared $\epsilon_j$. Realize these weight-one spaces as $H^1$ of abelian varieties. Identify the dual input slot by a rational polarization.

If a rational codimension-two cycle from $S$ to the product of abelian factors induces $x\mapsto L_x:P^+_0\to P^-_0$ on $T(1)$ (left multiplication, with $(1)$ the Tate twist), such a cycle exists for $q_1$. One may then use any specified invertible odd right multiplier to identify the parities. If starting with a larger polarized space containing $T$ and the same period plane, first include the smaller even algebra and retract the larger odd algebra by a rational Hodge splitting.

## Why it works

PROVED. Write $q_1(x,y)=q_0(Px,y)$. Reversing the negative directions of $q_0$ gives a positive metric for which $P$ is self-adjoint, since it preserves the period plane and its complement. Write $P=\sum_i\lambda_i p_i$ in distinct eigenvalues and choose $\nu_i^2=\lambda_i$ over $\overline{\mathbb Q}$. Each $R_s=\sum s_i\nu_i p_i$, $s_i=\pm1$, is an isometry from $q_1$ to $q_0$. The induced Clifford isomorphism $F_s$ intertwines the joint Hodge group. Indeed $R_s$ commutes with its action on $T$, so the two spin lifts differ by a morphism to $\mu_2$, constant on a connected group and trivial at the identity. Equivariance is rational linear, so both parity maps and their inverses lie in the scalar extension of rational Hodge Hom spaces. CITED algebraicity on $H^1$ implements these on the target slots.

CHECKED. Conjugation gives $(F_s^-)^{-1}L_x^{(0)} F_s^+=L_{R_s^{-1}x}^{(1)}$. With $+$ the all-positive sign list and $s(i)$ flipping only $i$,
\[
 \tfrac{\nu_i}{2}(R_+^{-1}-R_{s(i)}^{-1})=p_i.
\]
Thus $r+1$ lists suffice for $r$ eigenvalues instead of averaging all $2^r$. Sum to recover the identity. Rational row reduction descends the resulting rational tensor, without descending the individual roots. For $q_1=-q_0$, $R=iI$ sends the signed plane bivector back to the original one because $i^2=-1$.

## Limits

The proof needs diagonalizability, invertibility, connectedness and realization of the full target Hom operations. The formula gives a linear span, with no positivity or uniform norm guarantee. I did not reconstruct the abelian models.

## Tried on

- Kuga–Satake conjecture (2026-12-26). PROVED removes the choice of polarization once one exact realization exists, even at extra endomorphisms. A merely nonzero map at such a point does not meet that test.
- Yang–Mills (2026-12-26). ARGUED no direct use. The subtraction that isolates a projection need not preserve positive transfer weights, and spectral projection alone gives no estimate of their sizes.
