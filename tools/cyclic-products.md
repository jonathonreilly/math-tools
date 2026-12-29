---
name: Filling a product rectangle from two cyclic relators
does: Two opposite positive-word identities produce finite factors whose products all have multiple representations.
use_when: A group has cyclic relations using opposite powers of the same generator and a common separator.
kind: construction
field: Combinatorial group theory
status: proved
checked: CHECKED by Codex by tracing all four edges of each exponent rectangle
source: https://doi.org/10.5281/zenodo.25656483 Criteria.pdf §2 Theorem 2.1 pp. 3–4
found: 2026-12-26
---

## Statement

PROVED. In a group take u,s both nonidentity and nonempty lists of positive integers p_i and q_j. Assume the ordered products of u^{p_i}s and of u^{−q_j}s both equal the identity. There are nonempty finite A,B of sizes at most Σ_i(p_i+1), Σ_j(q_j+1) respectively such that every element of AB has at least two representations in A×B.

## Why it works

CHECKED. Take x_i the prefix before factor i in the positive product, y_j the suffix beginning at factor j in the negative product. Then cyclically x_i u^{p_i}s=x_{i+1} and u^{q_j}y_j=s y_{j+1}. Use A={x_i u^r:0≤r≤p_i}, B={u^t y_j:0≤t≤q_j}. Preserve r+t by a unit transfer whenever possible. Positivity leaves only the simultaneous minima and simultaneous maxima. At both maxima replace the pair by (x_{i+1},y_{j+1}). At both minima use the preceding maxima. Unit transfers change the first factor by u or its inverse, and the corners by s or its inverse.

## Limits

Repeated elements in a list are harmless because the alternative first factor is genuinely different. A zero exponent can leave a boundary point without a move. This is a sufficient condition. I did not verify the census applications.

## Tried on

- Yang–Mills (2026-12-26), ARGUED. No use seen. A relation in a fixed group is not an identity for a random plaquette product with free holonomies.
- Kaplansky's unit conjecture, ARGUED. Use the rectangles to generate candidate supports. Test the signed coefficient equations and uniqueness at the identity before attaching significance to a collision.
