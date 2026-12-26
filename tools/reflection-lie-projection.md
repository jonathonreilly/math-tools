---
name: A rank-one Lie element from a normalizing reflection
does: Recover standard special linear or symplectic action using one semisimple reflection without taking its logarithm.
use_when: A connected irreducible group is normalized by an element with one exceptional eigenline.
kind: rigidity
field: Algebraic monodromy and representation theory
status: proved
checked: CHECKED by Codex on the adjoint filter, isotypic obstruction, root transpositions and a colliding-eigenvalue example.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Abelian-covers-Gale-correspondences-and-the-Hodge-conjecture-for-powers-October-6-2026/paper.pdf §§4.2–4.3 and 4.5, infinite sphere monodromy
found: 2026-12-26
---

## Statement

PROVED steps combined. Over $\overline{\mathbb Q}$ or $\mathbb C$ let $H\subset\mathrm{GL}(V)$ be connected reductive acting irreducibly, $\dim V\ge2$. Suppose either its Lie algebra contains a rank-one nilpotent or an element normalizing $H$, up to a nonzero scalar, is $R=\operatorname{diag}(\lambda,I)$ on $V=L\oplus U$, $\dim L=1$, $\lambda\ne0,\pm1$. Then the derived image is the full standard $\mathrm{SL}(V)$ or $\mathrm{Sp}(V,\omega)$ for some nondegenerate alternating form. In the reflection case only $\mathrm{SL}(V)$ is needed ($\mathrm{Sp}_2=\mathrm{SL}_2$).

A way to verify the connected hypothesis for a group generated up to scalars by rank-one changes of identity is to prove irreducibility of the full group and exhibit a rank-one nilpotent in the Lie algebra of its Zariski closure. Then the identity component already acts irreducibly.

## Why it works

CHECKED. Put $A=\operatorname{Ad}R$. The polynomial
\[
 \frac{(A-I)(A-\lambda^{-1}I)}{(\lambda-1)(\lambda-\lambda^{-1})}
\]
preserves $\mathfrak h$ and extracts the block $U\to L$. Interchange $\lambda$ and $\lambda^{-1}$ for $L\to U$. Some off-diagonal block occurs by connected irreducibility. It is square zero of rank one. In symplectic dimension at least four a normalizer preserves the alternating form up to scale. The fixed hyperplane exceeds half dimension and forces scale one. The exceptional line would then be radical.

PROVED. A rank-one nilpotent on an irreducible tensor representation can act in only one simple ideal. Two active Jordan strings give a nonzero square, and a spectator factor multiplies rank. Degenerate within a Borel to a root vector by a generic torus scaling. Closedness of rank at most one gives one doublet and otherwise singlets under that root $\mathfrak{sl}_2$. All same-length root reflections transpose just two weights. Three disjoint transpositions cannot all meet one transposition. CITED root classification leaves a path of simplex weights (type A, standard or dual) or disjoint axes (symplectic standard, including $B_2=C_2$). In the path cases inside $B_3,C_3,G_2$, full Weyl negation is incompatible with the simplex. Short half-axis weights in $B_\ell$ and the diagonal half-roots in $C_2$ are excluded by the weight lattice.

For the connectedness test the unipotent radical is trivial since its fixed vectors are full-group invariant. The full group permutes connected isotypic pieces transitively. Rank one forces multiplicity one and dimension at least two on an active piece, hence on each. Moving one such piece to another would cost rank at least two. All generators must therefore preserve the pieces, leaving just one.

## Limits

At $\lambda=-1$ the two off-diagonal spaces collide. For example a coordinate sign flip normalizes $\mathrm{SO}_3$ and the skew matrices have no rank-one elements. For a semisimple witness, irreducibility of the disconnected group alone is insufficient. A monomial group with full diagonal torus exhibits this failure. I did not reprove the sphere family's exclusion of that case.

## Tried on

- Yang–Mills (2026-12-26). ARGUED useful as a diagnostic of small-angle degeneracy. For the defining SU(2) action a diagonal holonomy has ratio $e^{2i\theta}$. The filter denominator has magnitude $4|\sin\theta\sin2\theta|$, so bounding errors termwise loses order $\theta^{-2}$ near identity. The exact unitary projection itself has norm one. A higher spin has many weight lines. Testing a coarse holonomy with colliding phases kills the single-reflection estimate.
- Big monodromy for families of covers (2026-12-26). PROVED application to infinite sphere projections. Nonorthogonal directions of twists $I+u_i\ell_i$ propagate irreducibility if the fixed hyperplanes have zero intersection and the direction graph is connected.
