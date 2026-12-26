---
name: Codimension cost of arc directions
does: Bound generic local length by charging independent constraints at each order of contact.
use_when: A family of square polynomial systems has bounded codimension and generic jets may be singular.
kind: bound
field: Local algebra
status: proved
checked: CHECKED by Codex via the socle of the Jacobian image and the monomial equality case
source: https://hexagonmath.org/2612.08366v1 · §2, successive-order and length lemmas
found: 2026-12-26
---

## Statement

PROVED. In the complex space of n-tuples of polynomials in n variables with zero constants and individual degree caps $D_i$, take the geometric generic F on an irreducible locally closed locus of codimension q. For $1\le j\le D\le\min D_i$ and integer $m\ge1$, take the dimension of the closed image (Zariski closure) of possible $v\ne0$ with $x=t^m(v+\cdots+v_{(j-1)m}t^{(j-1)m})$, $F(x)=0\bmod t^{jm+1}$. Count the empty image as zero and maximize these dimensions over m to obtain $h_j$. Then
$$\sum_{j=1}^D h_j {h_j+j-1\choose j}\le q.$$
If $h_D=0$ (automatic for $D>q$), every lift of the D-jet has the same isolated length, at most $\prod_{j<D}(1+1/j)^{h_j}$.

## Why it works

CHECKED. Degree-j initial forms G of tangent variations of order at least j have total graded codimension q including all degrees. At a generic arc on a maximizing component, generic smoothness lifts variations. Over $A=K[t]/t^{a+1}$ with $a=(j-1)m$, $J_F(x)u=-t^a G(v)$. Fibre tangents supply $h_j$ kernel vectors independent modulo t. Hence the image has at most $n-h_j$ cyclic summands, each contributing at most one socle dimension. Evaluate simultaneously at $\binom{h_j+j-1}j$ independent points using linear Noether normalization of the cone. Each evaluation costs at least $h_j$.

PROVED. A very general i-plane avoids the projective directions at $d=\min\{j:h_j<n-i+1\}$. On each branch cut by i−1 general combinations, replacing a generic hyperplane by the next equation multiplies intersection length by at most d. Multiply down the flag. CITED valuation and parameter-ideal facts give lift invariance.

## Limits

CHECKED. For one variable and order s the cost is s−1 and the product telescopes to s. Do not take the dimension of the union over m. Characteristic zero matters for lifting. I did not check the growing-dimension excess estimate.

## Tried on

- Yang–Mills (2026-12-26) · ARGUED. No direct use. A Wilson critical locus is a special fixed system, without generic variation in the ambient coefficients.
