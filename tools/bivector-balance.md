---
name: Balancing separating twists by projected bivectors
does: Detect impossible handlebody extensions and force sign pairings among invariant subsurfaces.
use_when: A power of the boundary map is a multitwist and its nested supports are permuted by the original map.
kind: rigidity
field: Low-dimensional topology
status: proved
checked: Codex checked the commutator label, the two projection identities and the exclusion of a third root.
source: [Intervals in the ribbon concordance order](https://github.com/sxhhliu/K3-Topology-Results/blob/22c26b59e80a523c1d779a54f11fe19fc164c2e0/1.54/ribbon-intervals.pdf) · §§2.3–3.2, pp. 5–7, Lemmas 2.2, 3.1, 3.2
found: 2026-12-29
---

## Statement

PROVED. On the oriented boundary of a compact orientable handlebody $H$, take a finite family of disjoint separating curves bounding chosen connected one-boundary sides $U$ (parallel copies allowed). Let $Q:H_1(\partial H;\mathbb Q)\to W=H_1(H;\mathbb Q)$ be inclusion and $Z_U=\sum_i Qa_i\wedge Qb_i$ for a symplectic basis of the side. If $\prod_U t_{\partial U}^{Nc_U}$ extends across $H$, with right twists and rational $c_U$ cleared by a common positive integer $N$, then for every nonzero $Z$
$$\sum_{U:Z_U=\pm Z} c_U=0.$$
Disjoint sides with equal nonzero labels modulo sign have opposite bivectors. Nested sides with that property have equal bivectors. Thus a label occurring only on mutually disjoint sides with nonzero coefficients occurs in a pair with cancelling coefficients.

## Why it works

CITED McCullough's extension theorem in §2.3 supplies disk and annulus twists on the listed classes. In the class-two quotient of the free handlebody group, the boundary word is a product of commutators giving precisely $\pm Z_U$ in the rationalized commutator layer. Disks give zero. The two annulus boundaries agree up to reversal and carry opposite **twist exponents**. Combine parallel curves before using independence of the remaining twists.

CHECKED. Let $L=\ker Q$, a Lagrangian, and $P_U$ the symplectic projection to the side. Pair a linear combination of labels against two covectors on $W$, identified via intersection with elements of $L$. Vanishing says the same combination of projections preserves $L=L^\perp$. For disjoint equal bivectors, both $P_U-P_D$ and its square $P_U+P_D$ preserve $L$, forcing individual vanishing. For $D\subset U$ with opposite labels, square $P_U+P_D$ and subtract itself to obtain $2P_D$. Three disjoint sides would repeat a sign.

## Limits

Necessary only. Zero labels escape. To isolate a fixed root label the paper uses a symmetry moving every deeper candidate to a disjoint copy with the same sign. I did not rebuild the extension theorem or the recursive cabling classification.

## Tried on

- Yang–Mills (2026-12-29) · ARGUED, no use seen. A signed relation in a free group's commutator quotient has no control of Wilson weights.
- Hom–Park cable predecessor conjectures (2026-12-29) · CITED in §1, p. 2, with the graph-companion case PROVED there via (1.1). ARGUED for other companions. First test whether a power still isolates the root twist and whether every deeper possible partner has a disjoint translate of the same sign. A residual action on another component prevents using the bare multitwist criterion.
