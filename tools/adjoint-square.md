---
name: An adjoint-square gap for short pencil factorizations
does: Reduce all improvements over a double-section length to two ruling genera and small intersection lattices.
use_when: A positive factorization gives a pencil with more base points than the canonical degree of a genus-g curve.
kind: bound
field: Symplectic four-manifolds
status: proved
checked: Codex checked the adjunction identities, rank-one positive cone argument and final large-genus exclusion.
source: [Shortest positive factorizations of boundary multitwists with many boundary components](https://github.com/sxhhliu/K3-Topology-Results/blob/22c26b59e80a523c1d779a54f11fe19fc164c2e0/2.21/boundary-multitwists.pdf) · §§2.1–2.3 Proposition 2.2 and (2.6)–(2.7), §4 pp. 7–8
found: 2026-12-29
---

## Statement

PROVED. On the oriented genus $g\ge3$ surface with $2g-2<b\le4g+4$ boundary circles, factor their positive multitwist into $\ell$ right twists about curves neither trivial nor peripheral. Separating curves are allowed. Blow down the $b$ sections of the associated Lefschetz fibration to obtain member $C$ in $Y$ with canonical class $K$. Let $h$ be ruling genus (zero for rational surfaces), $k$ blowups from a sphere bundle ($-1$ for the projective plane), $4g+4-b=8H+s$, $0\le s\le7$. Then
$$p=(K+C)^2=8(H-h)+s-k,\qquad \ell=8g+4-12h-p,\qquad p=0\ \text{or}\ p\ge g+h-2.$$
If $\ell<L=8g+4-12H$, necessarily $j=H-h\in\{0,1\}$, $k<s-4j$ and $0<p\le16$. In particular $\ell\ge L$ for $g\ge18$.

## Why it works

CITED symplectic inputs in §2. Negative $K\cdot C=2g-2-b$ puts $Y$ on the rational or ruled branch. Maximality and $g>h$ give an adjoint representative by disjoint symplectic surfaces of nonnegative square. For $g>h$ compress a vanishing circle before projecting the member to the ruling base. Degree survives on some lower-genus component.

CHECKED. With one positive direction, a positive-square component leaves a negative definite orthogonal complement, excluding every other component by positive area. Adjunction gives its genus $1+(p+K\cdot(K+C))/2=p+2-g$. Projection to the base has positive degree when $h>0$, forcing genus at least $h$. Use $K^2=8-8h-k$ and $C^2=b$ for the formulas. Now $h\le H$ and $\ell-L=4j+k-s$. For $g\ge18$ only $g=18,h=0,j=1,s=7,k=-1$ could improve, requiring square $61$ in the plane, impossible.

## Limits

The gap uses existence of the disjoint representative. Numerical class identities alone allow spurious cases. I did not verify the imported symplectic lemmas, the small-genus enumeration or the exceptional pencils.

## Tried on

- Yang–Mills (2026-12-29) · ARGUED, no use seen. This positive-cone gap depends on the rank of an intersection form, with no matching coercive structure for Wilson free energies.
