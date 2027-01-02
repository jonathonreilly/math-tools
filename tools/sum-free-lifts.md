---
name: A free word from sum-free deck displacements
does: Turn a disjointness condition on lifts into a noncommutative obstruction to slicing.
use_when: Signed counts vanish but the order of intersections along a boundary loop may obstruct a filling.
kind: algebraic
field: Virtual strings and three-manifold topology
status: proved
checked: Codex checked the signs and noncrossing reduction, and rederived the height readout on the explicit generators.
source: [Free subgroups and coverings of open virtual strings](https://github.com/sxhhliu/K3-Topology-Results/blob/22c26b59e80a523c1d779a54f11fe19fc164c2e0/1.83/open-virtual-strings.pdf) · §2 Theorem 2.1, §3 and Example 3.2, pp. 2–5
found: 2026-12-29
---

## Statement

PROVED. Take a finite arrow diagram on an oriented interval, endpoints distinct. Close it and let $n(e)$ count tails minus heads strictly on the oriented arc from tail to head. Suppose **all** indices belong to $S=-S\subset\mathbb Z$, $(S-S)\cap S=\varnothing$. Read the interval using $z_{n(e)}$ at a tail and $z_{-n(e)}^{-1}$ at a head, with distinct free generators indexed by $S$. If the closure is realized by an immersed loop null-homotopic in an oriented compact three-manifold with the realizing surface on its boundary, the word is trivial. Thus the word gives a homomorphism on cobordism classes admitting such indices, since cobordism tests sliceness of the product with the reversed inverse.

## Why it works

CITED duality and Dehn's lemma. The disk gives a cyclic cover with displacement $n(e)$ along the arrow loop. Each lift is embedded as zero is excluded. Neighbours of lift zero are pairwise disjoint by the difference condition. Fill the finitely many neighbours by disjoint disks, removing intersection circles by innermost surgery. Pull them back transversely to a filling disk of lift zero.

CHECKED. At index $n$ the tail meets translate $-n$, the head translate $n$. Opposite intersection signs on each preimage arc therefore match $z_{-j}$ with its inverse for a single translate $j$. A shortest pair in the linear order is adjacent because disjoint arcs cannot interleave. Cancel recursively.

For odd $S=2\mathbb Z+1$, count height by $+1$ on generators and $-1$ on inverses. Retain only crossings of the edge $0\leftrightarrow1$ with subscript $j\ge3$, outputting $x_{j+1}^{\pm1}$. Cancellations respect this and blocks reset. For even $m\ge4$, arrows $(2i,2i+2m),(4i+1,4i+3)$ for $0\le i<m$ have indices $m-1-2i$ and $\pm1$. Every interior cut straddles an arrow and all point forward. Only the first and last steps cross the edge, yielding $x_m$ since the last subscript is one.

## Limits

Example 3.2 disproves discarding the even letters of an arbitrary diagram. I did not verify the ambient integer characters or all covering claims.

## Tried on

- Yang–Mills (2026-12-29) · ARGUED, no use seen. Four-dimensional filling surfaces can intersect in isolated points, so the disjoint disk argument has no direct analogue.
