---
name: Grouping signed local degrees within a branching budget
does: Replace signed fibres of a sphere map by positive groups with the same total ramification bound as a branched cover.
use_when: A comparison needs positive multiplicities but the original map has folds and cancelling local degrees.
kind: local-to-global
field: Topology of maps of surfaces
status: proved
checked: Codex checked the winding correction, Euler count and multiplicity consequence.
source: [Sharp degree bounds for truncated Heegaard Floer homology of Seifert manifolds](https://github.com/sxhhliu/K3-Topology-Results/blob/22c26b59e80a523c1d779a54f11fe19fc164c2e0/3.62/seifert-degree-bounds.pdf) · §5 Lemma 5.1 pp. 7–8 and §6 Proposition 6.1 pp. 8–9
found: 2026-12-29
---

## Statement

PROVED. For a continuous map of oriented two-spheres of positive degree $m$, choose $\nu\ge1$ distinct values with finite fibres. For each value $j$ partition the list of all local degrees, retaining zeros and multiplicities, into groups of positive integer sums $a_i$. This can be done so that
$$\sum_{i\to j}a_i=m,\qquad B=\sum_i(a_i-1)\le2m-2.$$
The assertion is existence of these partitions, without a branched-cover hypothesis on the map.

## Why it works

PROVED. Allow a disjoint union of domain spheres preserving all lists together. Minimize the number of simple roots of a further regular value. Opposite roots on different spheres cancel by gluing the two punctures. Remove root disks and cut the target disk into one-mark disks by $\nu-1$ proper arcs. Remove circular preimages by surgery. A preimage arc returning to the same target end joins opposite roots with contractible image, also cancellable. The remaining arcs run between different ends. Straighten them relative to their ends.

CHECKED. If one region had oppositely signed boundary covers, connect points above the same outer boundary value. Slide one endpoint by a lift of the image winding, using a shear supported in its collar. The adjusted arc has zero winding in the punctured target disk, giving another cancellation. Thus all surviving roots have positive sign. With $l\ge1$ root-bearing spheres the cut regions have total Euler characteristic $2l-m+(\nu-1)m$. Each has positive degree and Euler characteristic at most one. At least $2l+(\nu-2)m$ groups result. Absorb rootless zero-sum lists into groups at the same value. Subtract from $\nu m$ to obtain the bound.

PROVED use. For positive integers $p_j$ put $d_j=\gcd(p_j,(a_i)_{i\to j})$ and let $G$ be the kernel of summation from $\prod_j(\frac1{d_j}\mathbb Z/\mathbb Z)$ to $\mathbb Q/\mathbb Z$. Its coordinate characters of orders $e_j$ generate the dual and sum to zero. They give a connected translation cover with completed Euler characteristic $|G|(2-\sum(1-1/e_j))\le2$. Since each $e_j$ divides every corresponding $a_i$, $\sum(1-1/e_j)\le B/m$. Hence $|G|\le m$.

## Limits

The map supplies compatibility between lists. Arbitrary lists summing to the same degree need not satisfy the bound. I did not verify the reduction of general Seifert maps to such lists or the examples of sharpness.

## Tried on

- Yang–Mills (2026-12-29) · ARGUED, no use seen. The source uses the Euler characteristic of sphere domains and integral local degree. Wilson sector multiplicities have no such budget here.
