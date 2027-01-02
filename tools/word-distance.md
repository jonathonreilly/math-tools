---
name: Faithful planar realization of transposition graphs
does: Converts a clique restriction on balanced words into an exact integer-distance graph in general position.
use_when: Edges should have rational lengths simultaneously while every nonedge must stay irrational.
kind: construction
field: Discrete geometry
status: proved
checked: CHECKED by Codex — rank obstruction, Laurent factors, cross-ratio test and edge formula
source: https://github.com/Javilop/erdos-130-integer-distance-graphs/blob/0141b44f6d344eb4f089bf3215be5785f2b5130f/paper.pdf §2 Proposition 1 pp. 2–3
found: 2026-12-26
---

## Statement

PROVED with CITED simultaneous specialization. Fix integers $q\ge2,m\ge1$. On words with $m$ copies of each of $1,\ldots,q$, join distinct words differing by one transposition. Every induced subgraph containing no $K_4$ admits distinct points in $\mathbb R^2$ with no three collinear and no four concyclic such that edges have integral lengths and nonedges irrational lengths.

## Why it works

Use independent parameters $t_j$, $w_j=(1+it_j)/(1-it_j)$, $Z_j=w_j^2$, $z_x=\sum x_j Z_j$. For rational parameters a swap has length $2|x_a-x_b||\Im(w_a\bar w_b)|$. A nonedge involves at least three positions. Its difference $L$ in the $Z_j$ is prime in the Laurent ring and cannot equal a monomial times a reciprocal linear form, since three distinct unit vectors cannot be reflected to unit vectors by one translation. Differences sharing an endpoint cannot be proportional since all words have equal Euclidean norm. If the cross ratio were identically real, a nonedge factor would divide a reciprocal or an adjacent difference. Both are impossible. Hence this degeneracy lies in a proper algebraic subset. The same argument handles nonclique triples. In a triangle the two swaps from one word have a common position with the same change, so the images lie on one translated scaled circle.

CHECKED. In the birational $w$ variables the nonedge numerator $\sum (x_j-y_j) w_j^2$ has rank at least three and cannot factor into two linear forms. Its reciprocal is nonassociate. Hence the squared distance has a factor of odd order. Apply the cited simultaneous nonsquare specialization for finitely many rational polynomials, avoiding the finite degeneracy conditions, then clear the edge denominators.

## Limits

Genericity alone would not ensure nonsquare rational values. I did not reprove the specialization theorem or check all sampling constants.

## Tried on

- Yang–Mills (2026-12-26) · ARGUED. No use seen. This preserves a finite adjacency predicate and provides no control of a positive measure.
- Erdős 130 (2026-12-26) · ARGUED, open for sharper parameters. Test candidate high-chromatic word families for a four-clique on one line first.
