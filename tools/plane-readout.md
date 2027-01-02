---
name: Two triangular readouts from projective nonincidence
does: Split off twelve order-three coordinates even when one block of cross-readings is unknown.
use_when: Line and plane transfers admit complementary restriction tests over the ternary field.
kind: algebraic
field: Equivariant stable homotopy
status: proved
checked: Codex · multiplied the integral block inverse and verified the retraction
source: https://hexagonmath.org/2612.09413v1 §2, restriction patterns and six coordinates of each kind
found: 2026-12-29
---

## Statement

PROVED · Write $k=\mathbb F_3$. In $k^3$ and its dual take the list of unit vectors followed by $110,101,011$. Let $H_{ij}=n_i(v_j)^2$ using the dual list $n$ and primal list $v$. Suppose an abelian group $A$ has homomorphisms $s,b:k^6\to A$ and $U,V:A\to k^6$ with $Us=Vb=H$ and $Vs=0$. Then the original twelve columns generate a direct summand isomorphic to $k^{12}$, complementary to $\ker U\cap\ker V$. If the readings factor through restrictions, the retraction uses only those restrictions.

## Why it works

CHECKED · $H$ tests whether a point is outside a plane. In three-by-three blocks put $J$ all ones and $F$ with rows $110,101,011$. The zero-one lift of $H$ has rows of blocks $(I,F),(F^T,J)$ with inverse $(-J,F),(F^T,-I)$ since $FF^T=F^TF=I+J$ and row and column sums are two. Set $L=H^{-1}U$, $R=H^{-1}V$. Then $(L,R)$ reads the columns $s,b-sLb$ as the identity. No value of $Ub$ is required.

## Limits

The paper obtains $U$ by detecting an indivisible plane class modulo three and $V$ by restricting to a line and transferring back to a containing plane. Existence and indivisibility are substantive hypotheses here. I did not check the spectral sequence and stable representatives in §§3–7. Counting local dimensions independently would double count.

## Tried on

- ARGUED · Yang–Mills (2026-12-29) No direct use. Even with a ternary center one needs actual additive restriction and transfer patterns, absent from the proposed partition functions.
