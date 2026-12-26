---
name: Projective untwisting with full obstruction space
does: Replace a torsion-twisted sheaf by an ordinary one in a smooth family and extract its character after deformation.
use_when: A finite twist prevents ordinary deformation theory and the entire horizontal character stays Hodge.
kind: construction
field: Complex algebraic geometry
status: proved
checked: CHECKED by Codex, cocycle and determinant bookkeeping, derived cancellation and fiber integral.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Weil-classes-and-Hodge-classes-on-abelian-powers-October-6-2026/paper.pdf §§7.1.2–7.1.3, 7.2, 8.2
found: 2026-12-26
---

## Statement

PROVED. Let $Y\to S$ be a polarized holomorphic abelian scheme of relative dimension six over a sufficiently small contractible representative of a smooth complex analytic germ. On $Y_0$ let $\mathcal B$ be a coherent sheaf twisted with weight one by $\alpha\in H^2(Y_0,\mu_r)$, $r\ge1$. Suppose the full trace
\[
 v\longmapsto \operatorname{Tr}(\exp(a_{\mathcal B})[2]\circ v)
 \quad\text{from twisted }\operatorname{Ext}^2(\mathcal B,\mathcal B)
 \text{ to }\bigoplus_j H^{j+2}(\Omega^j_{Y_0})
\]
is injective. Here $a$ is the first-jet class with $a=-\mathrm{At}_{\rm BF}$. Suppose the rational Betti Chern character on the finite gerbe, identified with rational cohomology of the base, extends to a flat class $\kappa$ whose degree $2k$ parts have type $(k,k)$ throughout. Then on a common smaller germ each part is algebraic on every fiber.

## Why it works

PROVED. Set $m=r^{12}$. Realize the alternating pairing $b$ representing $\alpha$ on the lattice $\Lambda=H_1(Y_0,\mathbb Z)$ by $c(x,y)=\prod_{i<j}b(e_i,e_j)^{x_i y_j}$ on $\Lambda/r\Lambda$. The projective regular action $T_x v_y=c(x,y)v_{x+y}$ forms a projective bundle $p:Z\to Y$ via the multiplication-by-$r$ torsor. On the central torus the obstruction to determinant-one lifts is determined by the alternating commutator, since the lattice is free. Adjust the lifts by a $\mu_m$ cochain to get the prescribed multiplier exactly. This gives a determinant-trivial twisted rank-$m$ bundle $Q_0$.

CHECKED. With lines as projective points the dual tautological line $\ell=\mathcal O(1)$ has opposite twist. $F_0=p_0^*\mathcal B\otimes\ell$ is ordinary. Cancellation of lines in derived Hom, flat pullback and $Rp_{0*}\mathcal O=\mathcal O$ preserve all of $\operatorname{Ext}^2$. By the Euler sequence the global relative anticanonical line restricts centrally to $\ell^m$. Thus $\zeta=c_1(\omega_{Z/Y}^{-1})/m$ is a flat rational hyperplane class. The trace transforms by pullback and multiplication by $\exp(\zeta)$ in compared degrees, with a factor $2\pi i$ per degree-two class in raw Hodge cohomology. Both operations are injective.

PROVED following CITED Buchweitz–Flenner. The ordinary full trace injection and flat Hodge character $A=p^*\kappa\,e^\zeta$ give a local flat coherent deformation over the projective germ. Its character is algebraic on each fiber. CHECKED. Push forward $\zeta^{m-1}e^{-\zeta}A$ to get $\kappa$ because $\int_{\mathbb P^{m-1}}\zeta^{m-1}=1$. The exponentials are finite polynomials.

## Limits

ARGUED. Projective fibers have dimension $r^{12}-1$. A Brauer class alone can lose the finite determinant normalization. Horizontality of one exceptional summand alone does not ensure the stated deformation. The infinitesimal lifting and analytic effectivity arguments were not independently proved here.

## Tried on

- Yang–Mills (2026-12-26). ARGUED. No estimate for a positive transfer operator follows from preserving a derived endomorphism group. No use seen.
- Variational Hodge conjecture (2026-12-26). ARGUED. For a twisted kernel on another family first test whether the torsion pairing extends as projective monodromy and whether the full Ext trace is injective. The proof supplies a local result. Global propagation requires a separate argument.
