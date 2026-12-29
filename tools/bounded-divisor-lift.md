---
name: Lifting intersection divisors without jumps in periods
does: Turn a homologous family of cycles into bounded real Abel–Jacobi coordinates through collision of intersection points.
use_when: A torus-valued incidence map must be moved coherently into one fibre on a noncompact moduli space.
kind: local-to-global
field: Symplectic geometry
status: proved
checked: Codex checked the relative homology construction, collision argument and parity implication under the stated compactness and transversality hypotheses. No full isotopy proof audit.
source: https://github.com/fireflySentinel-experiments/wp-open-math-problem-llm-experiment/blob/912d4edc8afd0cdaffa56dc2e66c747b7f5a3202/symplectic-isotopy/paper/symplectic_isotopy.pdf §§3–4, Lemmas 3.1–3.2, Proposition 4.1 and Lemma 4.2, pp. 6–10
found: 2026-12-28
---

## Statement

**PROVED** in the curve setting. Use a closed oriented smooth four-manifold $X$ with $H_3(X;\mathbb Z)=0$, a connected embedded compact Riemann surface $C$ with oriented normal bundle and a reference two-cycle $B_*$ meeting it properly with positive divisor $D_*$. Use integral oriented two-cycles $Z$ homologous to $B_*$, with finitely many intersections with $C$ of positive local degrees giving $I(Z)$ of degree $m=\deg D_*$. Assume every sequence in the family has a subsequence converging to another such cycle (possibly a boundary cycle), eventually contained and homologous to the limit in every open neighbourhood of its support.

Then $Z\mapsto [\mathcal O_C(I(Z)-D_*)]$ admits a bounded lift to $\mathbb R^{2g}$ in integral period coordinates, continuous along such convergences and smooth on smooth parameter pieces where $I$ is smooth.

## Why it works

**CHECKED.** Surround the distinct points of $I(Z)+D_*$ by disjoint open disks $S$ on $C$. Put $W=X\setminus(C\setminus S)$. The relative boundary map gives a unique class in $H_3(X,W)$ bounding $[Z]-[B_*]$. Excise to a tube of $C$, cap with the normal Thom class and project to $H_1(C,S)$. Local degrees give the prescribed boundary. Replacing disks by their centres gives an isomorphic relative group and shrinking commutes with the construction. Integrate the harmonic representatives of an integral cohomology basis on this relative chain with finite endpoints. Modulo periods these are the Abel–Jacobi coordinates of the divisor difference.

For a converging subsequence the relative classes agree in the fixed disks. The boundary gives the same total multiplicities in each disk. Subtract short arcs from the centres to the nearby divisor points. The remaining absolute cycle dies in $H_1(C,S)$ and hence in $H_1(C)$ since $H_1(S)=0$. This rules out a whole period jump. Arc integrals tend to zero, giving boundedness by subsequences.

## Limits

**CHECKED.** Ambient homology alone does not give the neighbourhood convergence. A limit containing $C$ needs separate exclusion. Over integral coefficients $b_1(X)=0$ suffices for $H_3=0$ by duality with $H^1$, even when $H_1$ has torsion.

**PROVED** application for $m>2g-2$ with $\mathcal O(D_*)=L$. The Abel map on $\mathrm{Sym}^m C$ is submersive by **CITED** Serre duality. Horizontally transport along the straight lifted contraction to $|L|$. If incidence of real codimension $2n$ misses $|L|$, the original map from a boundaryless $2n$-manifold is transverse, and all escaping lifted limits lie in countably many smooth images of dimension $\le2n-2$ missing incidence at time zero, a generic relative perturbation avoids those images throughout. The incidence cobordism is compact and the original count is even.

## Tried on

- Yang–Mills (2026-12-28) · **ARGUED.** No direct use. The bounded lift requires topological and compactness control that a fluctuating holonomy does not supply.
- Symplectic isotopy problem (2026-12-28) · **PROVED** use in the paper. A tube contributes just the reference curve through the chosen points. The lift kills the exterior count modulo two in each isotopy class. The genericity and degeneration claims require separate verification.
