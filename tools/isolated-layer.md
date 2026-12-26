---
name: Splitting an isolated layer by two unit tests
does: Split a compact object by detecting incoming and outgoing interactions on units alone.
use_when: The right adjoints introduce noncompact terms and an ordered family of functors jointly detects zero.
kind: local-to-global
field: Equivariant stable homotopy
status: proved
checked: Codex checked both directions of orthogonality, the fiber induction and the compact support contradiction.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Cyclic-Length-and-Chromatic-Fixed-Point-Loss-September-24-2026/Cyclic-Length-and-Chromatic-Fixed-Point-Loss-September-24-2026.pdf §§7.1–7.3, layer adjunctions, splitting and minimal height
found: 2026-12-26
---

## Statement

PROVED (abstracted from §7.2). In a stable symmetric monoidal category with tensor exact separately let a finite ordered family of exact strong symmetric monoidal functors $\phi_i:\mathcal C\to\mathcal D_i$ jointly detect zero. Give each a fully faithful right adjoint $F_i$. Suppose $\phi_i F_j=0$ for $i<j$. Set $A_j=F_j(1)$, with every $F_j(M)$ a unital $A_j$-module by the lax monoidal structure. For a dualizable object z use the canonical projection formula
$$
 z\otimes F_j(M)\simeq F_j(\phi_j z\otimes M).
$$
If for a particular b and every $j\ne b$ both $\phi_j(z\otimes A_b)=0$ and $\phi_b(z\otimes A_j)=0$, then the unit splits
$$
 z\simeq X\oplus Q,\qquad Q=F_b\phi_b z,\quad
 \phi_b X=0,\quad \phi_j Q=0\ (j\ne b),\quad X\otimes Q=0.
$$
For compact z both pieces are compact.

## Why it works

CHECKED. Initially $X=\operatorname{fib}(z\to Q)=z\otimes\operatorname{fib}(1\to A_b)$ has zero b-component. For each remaining j in order replace the current $X_s=z\otimes w$ by the fiber of its unit to $Y=F_j\phi_j X_s$. The projection formula keeps z as a factor. Full faithfulness kills component j of the new fiber and triangularity preserves earlier zeros. To preserve the b-zero use $Y=z\otimes F_j\phi_j w$. The unit followed by action exhibits $F_j\phi_j w$ as a retract of $A_j\otimes F_j\phi_j w$. Thus the second unit test kills $\phi_b Y$ even for noncompact w.

At the end the fiber vanishes by detection. The first unit test and adjunction give $\operatorname{Map}(Q,Y)=0$ at every step. Descending the fiber sequences gives $\operatorname{Map}(Q,X)=0$ as a spectrum. In particular the original connecting morphism to $\Sigma X$ vanishes. Detection gives tensor orthogonality and compactness passes to retracts.

PROVED. Order subgroup conjugacy classes by size. A layer can contribute higher up only through a normal conjugate. At the first height m violating a bound on specialization from $(G,n)$, lower heights k still pay the cyclic length to G. Concatenating chains forces each outgoing quotient cost d to satisfy $k+d>m$. Incoming proper quotients have positive cost and the isolated subgroup has support only at m. The vanishing theorem in §6 supplies both unit tests. On the finite truncated spectrum realize the closure of $(G,n)$ by tensoring one compact separator for each excluded point. The splitting would express that closure as two disjoint nonempty closed supports, impossible for the closure of a point.

## Limits

The ordered vanishing is required on arbitrary right-adjoint values. Testing the two units for z has a different role. Degree-zero Hom vanishing alone would miss the connecting map. CITED. The paper builds on Balmer–Sanders support splitting. I did not rederive the chromatic localization comparisons.

## Tried on

- ARGUED · Yang–Mills (2026-12-26) · No direct use. A small interaction is insufficient for an exact splitting. Even an exact superselection decomposition would leave the energies and multiplicities inside each summand uncontrolled.
