---
name: Cancelling a scalar cocycle while retaining rank
does: Turn weight-one projective transport into genuine equivariance and recover the input rank by an Euler characteristic.
use_when: Generic transport depends on scalar choices for universal lines and the rank must survive descent.
kind: algebraic
field: Algebraic geometry
status: proved
checked: Codex · Checked the scalar exponents, cyclic stabilizer argument and top-degree determinant.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Commuting-Division-Coefficient-Forms-and-the-Artinian-Eisenbud-Green-Harris-Conjecture-September-23-2026/paper.pdf §5.3 and §6.1–6.2
found: 2026-12-27
---

## Statement

PROVED · Let a finite group $G$ act freely on a smooth connected projective complex curve $C$, by transport $(g^{-1})^*$ on line bundles. Set $B=\mathrm{Pic}^0 C$, $P=\mathrm{Pic}^1 C$, and choose universal lines $A,V$ normalized at a fixed point. On $B\times P$ put
$$
\mathcal D=\det Rq_*(A\otimes V)^{-1}\otimes\det Rq_*A\otimes\det Rq_*V,
$$
where $q$ projects off $C$ and the inverse applies to the first determinant. Suppose a coherent object on $B$ has transport functorial in local identifications of the transported $A$ with $A$, respecting composition for composed identifications, and scaling by $\lambda$ when an identification is multiplied by $\lambda$. Then its pullback tensored by $\mathcal D$ has genuine equivariance, and $G$ acts freely on the product. For any vector-bundle class $\gamma$ on $B$,
$$
\chi(B\times P,\operatorname{pr}_B^*\gamma\otimes\mathcal D)=\pm\operatorname{rk}\gamma
$$
with fixed sign. The correction works componentwise for products of such curves and weight one on each factor.

## Why it works

CHECKED · If a nonidentity element fixes a degree-one line, rescale its lift to make the cyclic group law exact. Descent to the cyclic quotient would make its order divide one. Determinant weights are Euler characteristics. For genus $g$ the two exponents are $-(2-g)+(1-g)=-1$ and $-(2-g)+(2-g)=0$. This cancels the two identification ambiguities without choosing an invariant trivialization.

CITED · Grothendieck–Riemann–Roch gives $c_1(\mathcal D)=-q_*(c_1(A)c_1(V))$. Normalization and degrees leave just a mixed class with unimodular matrix on the two integral first cohomology lattices, by the Abel map and intersection pairing. CHECKED · Its $2g$th power divided by $(2g)!$ integrates to the signed determinant. Saturating the $P$ degree already saturates $B$. All higher terms of $\mathrm{ch}(\gamma)$ vanish in the integral, and the tangent Todd class is one.

PROVED · In §6 a generic module is spread by summing translates of a coherent lattice with the Hom lines of the identifications. After correction and derived restriction along an auxiliary representation's zero section, the class descends freely. Euler characteristics upstairs multiply by $|G|$ even on a singular projective quotient. Indeed the torsor pushforward of the structure sheaf minus its rank acts nilpotently by lowering support dimension. Pullback kills that difference, so the projection formula kills its action rationally, enough for integer Euler characteristics.

## Limits

An unrelated projective cocycle is not cancelled. Degree $d$ instead of one would give weight $-d$ and may allow stabilizers. The numerical identity needs a class pulled from $B$ before the correction. I did not check every base-change or determinant functor convention.

## Tried on

- Division after scalar extension (2026-12-27) — PROVED use in §§6–7. A primitive matrix idempotent over a splitting field turns the recovered rank into reduced rank.
- Yang–Mills (2026-12-27) — ARGUED, no direct use. The cancellation uses signed Euler characteristics. It does not remove positive transfer multiplicities.
