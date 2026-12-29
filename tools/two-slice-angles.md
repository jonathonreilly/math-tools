---
name: Conditional separation of SU(2) class angles
does: Bounds the expected maximum product of two-slice detour averages over geometrically chosen paths in a Wilson field.
use_when: Two different time slices give a left and a right quaternion multiplication and a single angle mismatch could contract their average.
kind: decay-and-gaps
field: Lattice gauge theory
status: conditional
checked: Hand derivation in the scan, including a conditional density argument and packing. No formal verification or physical path identity.
source: https://doi.org/10.5281/zenodo.25694870, §6 for the transport. The estimate is derived in §§12 and 2 of the 27 December 2026 scan.
found: 2026-12-27
---

## Statement

CHECKED by hand. Under the isotropic periodic four-dimensional SU(2) Wilson probability at $\beta\ge0$, all periods at least four, pair each oriented spatial face with its time translate by one. Let $g,h$ be their holonomies, $\alpha,\alpha'\in[0,\pi]$ their class angles. Conditional on every link except one of the first face,
$$
\Pr(|\alpha-\alpha'|\le u/\sqrt{1+\beta}\mid\mathrm{rest})\le C u\quad(u\ge0).
$$
Fix a root, uniformly bounded-degree adjacency of bounded range and $0<p_0\le1/2$. Along a path of $n$ distinct first faces use $M_p=(1-p)I+pD(g,h)$, $D(g,h)v=g v h^{-1}$ on real quaternions, $p\in[p_0,1-p_0]$. The expectation of the supremum of norms of their products, over paths, parameters and intervening norm-one operators, is at most $C_0 e^{-c_0 n/(1+\beta)}$, with constants depending only on the geometry and $p_0$. Empty supremum means zero.

## Why it works

Conditioned holonomy has spherical tilt of length at most $6\beta$. Pair opposite imaginary directions, giving a mixture of densities proportional to $\sin^2 t\,e^{a\cos t}\cosh(b\sin t)$, $|a|,|b|\le6\beta$. At a maximum reflected into the first half, $2\cos t\le6\beta\sin^2 t$. On a small interval of radius comparable to $(1+\beta)^{-1/2}$ about it the log second derivative is at least $-C(1+\beta)$. Integration bounds each normalized maximum by $C\sqrt{1+\beta}$. Orthogonal planes give $\|M_p\|^2=1-4p(1-p)\sin^2((\alpha-\alpha')/2)$. Half the angles separated suffices. From any half-bad path pack a fixed fraction of link-disjoint pairs. Sequential conditioning costs $Cu$ per pair, beating the exponential count of paths and subsets for sufficiently small fixed $u$.

## Limits

No estimate of a signed sum over paths is implicit. The same face on the same slice has equal angles, so there is no gain there. Repeated sites without a packing hypothesis or vanishing insertion probabilities destroy the argument.

## Tried on

- Yang–Mills (2026-12-27), ARGUED. Open as an input to regrouped detour expansions. Check the negative three-loop weight in §6 of the source first. If regrouping needs exponentially large absolute weights, this gain can be lost. The conditional law must remain the Wilson law or the density proof must be redone.
- Yang-Mills mass gap (2026-12-29), row 2755, gpt-6.3-astra max, four sessions, author only, not checked. Worked out on the Wilson field, one trial. Replace a test on a fixed axis by a small singular value of four quaternion normals. Integrate the corresponding belts under the squared gradient of an arbitrary slow mode using (1)–(4). Outcome: PROVED even for a root chosen by the gradient and a path chosen by the whole field. Conditional small probabilities by themselves do not justify this change of law. Numbers in brackets are equations of the [write-up](https://github.com/jonathonreilly/qubit-lattice-axiom-framework/blob/claude/ym4d-hard-route/.claude/science/physics-loops/ym4d-hard-route-20261030/library/astra63-toolkit-new.md).
