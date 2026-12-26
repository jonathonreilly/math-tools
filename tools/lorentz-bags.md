---
name: Simultaneous Gram bounds via a tree of hyperbolic flats
does: Convert bounded distances of Lorentz orthogonal flats into subtree intersections with dimension-free Gram bounds in each bag.
use_when: Positive subspaces can be normalized separately but boosts may make their joint Gram matrix unbounded.
kind: comparison
field: Hyperbolic geometry and spectral graph theory
status: proved
checked: Codex checked the chain correction, lifting error and time-row estimate.
source: https://github.com/openai/math/blob/25d68c071b/preprints/A-counterexample-to-the-Colin-de-Verdiere-chromatic-conjecture-September-23-2026/paper.pdf §2, finite tree principle and segment comparison, matrix-trees.tex
found: 2026-12-26
---

## Statement

PROVED. In a sequence of real Lorentz spaces with one negative square, take a fixed number $k\ge1$ of positive definite subspaces $P_{i,s}$. Put $F_{i,s}=P_{i,s}^\perp\cap\mathbb H$, where $\mathbb H$ consists of future unit timelike vectors and $\cosh d(x,y)=-[x,y]$. For a fixed pair set $E$ suppose distances between the corresponding flats are at most $D$ for every $s$. Pass to a subsequence. There is one finite tree with a nonempty connected vertex set $S_i$ per label. Required pairs intersect. For any node the concatenation of arbitrary Lorentz-orthonormal bases of all blocks meeting the node has Gram operator norm at most
$$k(\cosh^2 R_*+\sinh^2 R_*),\qquad R_*=D+1+K(l)+11K(l+2),$$
where $l=k+2|E|$, $K(l)=4+2\log\max(1,l-1)$.

## Why it works

PROVED. Mark a point per flat and two witnesses per pair within $D+1$. About a marked origin write each point as $(\cosh r_i,\sinh r_i\,u_i)$. Give rays common depth $a_{ij}=\min(r_i,r_j,-\log(\|u_i-u_j\|/2))$ for distinct points. The hyperbolic cosine formula gives distance $r_i+r_j-2a_{ij}$ within four. Replace depths by maximum bottlenecks along chains. Simple chains have at most $l-1$ edges so the direction triangle inequality increases depth by at most $\log\max(1,l-1)$. The new depths glue rays into a tree. Thicken the hull of each label's marks by $(D+1+K(l))/2$, then subdivide at interval endpoints. With at most $2l(2k+1)$ nodes a constant pattern recurs.

CHECKED. A point in a hull lies on a marked segment. Lift at the same fractional distance. For two lifts build a second tree including them. An added mark is within $2K(l+2)$ of its intended segment position by the maximum of the two endpoint distance errors after subtracting the prescribed lengths. This costs $5K(l+2)$ for the pair including distance distortion. In a tree the distance of two segment points is the maximum over endpoint pairs of endpoint distance minus the two distances along the segments. Comparing those three terms costs another $6K(l+2)$.

## Limits

Thus one lifted point is within $R_*$ of all flats in its bag. In its rest frame the squared time-row norm of each block is $\sinh^2 d(x,F)$ by normalizing the projection onto $P^\perp$. The spatial Gram is identity plus the time-row outer product. Concatenate and use Cauchy–Schwarz. Constants deteriorate with $k,D$. No claim of a single node meeting every block. The one negative direction is essential to this proof.

## Tried on

- Yang–Mills (2026-12-26) · ARGUED. No use seen for Wilson transfer matrices. Reflection positivity does not provide this family of positive blocks in a common space of index one.
