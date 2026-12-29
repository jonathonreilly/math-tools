---
name: Nonvanishing after forgetting torus enhancements
does: Turn character identities at several marked points into a surviving compactly supported cohomology class on one fiber.
use_when: Monodromies commute but their Jordan types and sizes are uncontrolled.
kind: local-to-global
field: Geometric representation theory
status: proved
checked: CHECKED by Codex for the joint character argument, finite nilpotence exponent and the spectral sequence corner.
source: https://github.com/openai/math/blob/25d68c071b/preprints/Constructible-tame-Hecke-eigensheaves-in-positive-characteristic-October-5-2026/constructible-tame-hecke-eigensheaves-positive-characteristic.pdf §7, detecting a fiber by coinvariants | https://github.com/openai/math/blob/25d68c071b/preprints/Tame-Hecke-Eigensheaves-with-Several-Marked-Points-October-5-2026/Tame-Hecke-Eigensheaves-with-Several-Marked-Points.pdf §6, multiple boundary tests
found: 2026-12-26
---

## Statement

**PROVED fiber criterion.** Let $q$ be a complex algebraic torus torsor with fiber $H=T^s$ of complex dimension $r$. On some fiber the restriction of a constructible complex $Q$ is nonzero and bounded with local system cohomology of finite rank over an algebraically closed characteristic-zero field. Fix the highest nonzero degree $j$ there with stalk $W$. Write $\mu_i$ for the commuting monodromy of the $i$th torus. Identify $\operatorname{Hom}(\pi_1T,E^\times)$ with the maximal torus of a connected reductive dual group. Suppose for each $i$ and every algebraic representation $V$ of that group
$$\chi_V(\mu_i)=\dim(V)\,1_W,$$
evaluating the Laurent character in the commuting operators. Then $H_c^{2r+j}(H,Q|_H)\ne0$ and $Rq_!Q\ne0$ wherever fiberwise compact-support base change applies.

## Why it works

**CHECKED.** All joint eigencharacters have the identity’s image in each Weyl quotient since characters span the invariant functions (CITED). Only the identity belongs to its Weyl orbit. Thus each lattice generator acts as $1+N_i$ with commuting nilpotents. If their orders are $b_i$, every product of $1+\sum(b_i-1)$ differences vanishes by counting exponents. Nonzero $W$ therefore has nonzero coinvariants. Poincaré duality identifies these with top compactly supported cohomology up to orientation. In the hypercohomology spectral sequence no differential enters $(2r,j)$ from a higher sheaf degree or leaves to a higher space degree.

**PROVED use.** Each local central kernel identifies these characters with traces of unipotent boundary monodromy, transporting all other levels. This geometric identity and Betti comparison were not independently verified.

## Limits

Individual operator traces do not replace the character identities. A nontrivial rank-one monodromy on one circle already kills coinvariants. No uniform Jordan bound is claimed.

## Tried on

- Yang–Mills (2026-12-26) — ARGUED, no use seen. A nonzero invariant space alone gives no distance between its leading two transfer eigenvalues.
- Tame ramified geometric Langlands (2026-12-26) — PROVED in the source settings. ARGUED extension to nonunipotent levels requires isolating a joint character before twisting to the identity.
