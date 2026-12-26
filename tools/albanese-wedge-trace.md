---
name: A surface cover test for an abelian correspondence
does: Replace a nonzero primitive map by a trace of two one-forms and adjust its degree by squaring a mixed divisor.
use_when: There is a generically finite surface cover with irregularity, but constructing a specified cycle directly is hard.
kind: construction
field: K3 surfaces and algebraic cycles
status: proved
checked: CHECKED by Codex, projection pairings, degree adjustment, Koszul sign and failure of the trace test on a product quotient with no invariant two-form.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/A-Conditional-Reduction-for-Algebraic-Kuga-Satake-Correspondences-September-10-2026/paper.pdf §§1.2 and 2, correspondence and surface cover equivalence
found: 2026-12-26
---

## Statement

PROVED. Let $S$ be a complex projective K3 surface with primitive ample class $h$, $V=h^\perp\subset H^2(S,\mathbb Q)$, and Hodge group on $V$ the full special orthogonal group of its cup form. The following are equivalent.

1. There is a complex abelian variety $B$ and a rational cycle in $\mathrm{CH}^2(S\times B)$ with nonzero action on $V$.
2. There is a dominant generically finite morphism $f:Y\to S$ from a smooth connected projective surface and there are holomorphic one-forms $\alpha,\gamma$ on $Y$ with $f_*(\alpha\wedge\gamma)\ne0$.

The forward implication only needs a cycle acting nontrivially on the period line. The reverse needs no group hypothesis. In particular, at a Picard jump the equivalence still holds with condition 1 restricted to nonzero action on $H^{2,0}$. For the full group apply [spin-slot-recovery](spin-slot-recovery.md) afterward.

## Why it works

PROVED. Let $a:Y\to D=\mathrm{Alb}(Y)$, $b=\dim D$. By the Albanese property write the wedge as $a^*\beta$. With $y=f_*a^*\beta$, the pairing of $a_*f^*\bar y$ with $\beta$ is $\int_S y\bar y\ne0$. This map lands in degree $2b-2$.

CHECKED. Take an ample class $L$ on $D$ and $E=m^*L-p_1^*L-p_2^*L$ on $D^2$ with $m$ addition. Only the mixed part survives. Writing $E=\sum u_i\otimes v_i$ in a basis of $U=H^1(D)$ gives an invertible $M:U^\vee\to U$ from the alternating form since $L^b\ne0$. In $E^2$, crossing $v_i$ past $u_j$ costs a minus and the two orders of each pair agree. By Poincaré duality $(E^2)_*=-2\wedge^2 M$ maps $H^{2b-2}(D)(b-2)$ isomorphically to $H^2(D)$. Composition with the pushed surface has codimension $b+2-b=2$.

PROVED. Conversely the full standard representation makes a nonzero action injective. Write $\eta$ for the image of a nonzero period $\sigma$. Intersect the cycle with $\dim B-2$ ample divisors pulled from $B$. The resulting surface pairs nontrivially with $\bar\sigma\otimes\eta$ by CITED Hodge–Riemann. Resolve one component with nonzero integral. Pullback of $\sigma$ rules out image dimension below two. Expand $\eta$ into wedges on $B$. Some pulled-back wedge has nonzero trace.

## Limits

CHECKED. Large irregularity alone fails. For the product of two elliptic curves quotient one factor by inversion. All one-forms from that factor change sign, so every holomorphic two-form has zero trace. This tests the proposed shortcut on a general surface quotient. I did not construct the requisite cover of a general K3. Even absolute Hodge classes would not provide the required geometric input here.

## Tried on

- Kuga–Satake conjecture (2026-12-26). ARGUED. For a proposed Galois cover sum a wedge over the deck group first. A zero invariant projection for every wedge kills the witness. Open in general.
- Yang–Mills (2026-12-26). ARGUED. Projection to the invariant sector is relevant, but nonzero projection supplies no upper bound on that sector's trace. No direct use seen.
