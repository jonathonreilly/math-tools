---
name: Four parity queries with a small pair operator
does: Construct an exact parity test for quadratic lines whose pair correlations are controlled by the rank of a random bilinear form.
use_when: A few locally constrained queries must mix on both a spatial address and an auxiliary nonzero mask.
kind: construction
field: Discrete probability and approximation hardness
status: proved
checked: CHECKED by Codex — derived the exact mask eigenvalue, checked the rank average and the evaluation zero count. Tower linear algebra and the full hardness proof were not verified.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Constant-factor-hardness-of-uniform-sparsest-cut-September-24-2026/Constant-factor-hardness-of-uniform-sparsest-cut-September-24-2026.pdf §2, quadratic pencil, §3.1, matrix walk and masked pairs
found: 2026-12-26
---

## Statement

**PROVED.** Let \(q\ge4\) be a power of two, \(d,b\ge1\) and \(u_j\in\mathbb F_q^d,\ 1\le j\le m\), a nonempty list on which each homogeneous quadratic form either vanishes everywhere or has zero fraction at most \(\lambda_0\in[0,1]\). Take the additive space
\(G=\operatorname{Mat}_{b\times b}(\operatorname{span}_{\mathbb F_q}\{u_ju_j^T\})\).
Choose uniform independent \(j,c,e\) from the list indices and two copies of \(\mathbb F_q^b\), and put \(h=(c\otimes u_j)(e\otimes u_j)^T\). Take independent uniform \(A\in G,\ \sigma\in\mathbb F_q^*\) and an ordered sample of four distinct field elements \(t_i\). Query
\[
 (A+t_i h,\sigma\alpha_i),\qquad
 \alpha_i=\Big(\prod_{k\ne i}(t_i-t_k)\Big)^{-1}.
\]
For any fixed nonzero binary linear functional \(\ell\) on the field, the four bits \(\ell(\sigma\alpha_i P(A+t_i h))\) sum to zero modulo two whenever \(P\) has degree at most two along each sampled line. Each position is uniform. On mean-zero functions of a position the conditional operator to any other position has \(L^2\) norm at most \(\max\{\lambda_0+q^{-1},2/(q-3)\}\).

**CHECKED sharpening.** Replace the bound by
\[
 \max\{\lambda_0+(1-\lambda_0)/q,\ 2/((q-2)(q-3))\}.
\]

## Why it works

**CHECKED.** The parity identity is the vanishing cubic coefficient in Lagrange interpolation. Conditioning on one entire position leaves times and direction unchanged in law. The spatial displacement is a nonzero scalar times \(h\), hence has law \(h\) independently of the mask ratio. A nontrivial additive character is \((-1)^{\ell(L(\cdot))}\) for a nonzero field-linear \(L\). Write \(L(h)=c^TM_je\). A nonzero entry somewhere is quadratic on the list, so \(M_j=0\) on at most a \(\lambda_0\) fraction. The eigenvalue is the average of \(q^{-\operatorname{rank}M_j}\) by first integrating over \(c\).

**CHECKED refinement.** Fix the first two times \(a,b'\). As the other two range without replacement, \(\alpha_a/\alpha_{b'}\) is the product of two uniform distinct elements of \(\mathbb F_q^*\setminus\{1\}\) by the bijection \(t\mapsto(b'-t)/(a-t)\). In characteristic two there is no extra sign. For any nontrivial multiplicative character \(\chi\), the sums of both \(\chi\) and \(\chi^2\) over this set equal \(-1\), since the group has odd order. Removing the diagonal leaves numerator \((-1)^2-(-1)=2\). Dividing by \((q-2)(q-3)\) gives the exact eigenvalue, unchanged on taking the inverse ratio. The paper bounds the mask after fixing a third time. Averaging both remaining times gives the extra saving. Constants and centered functions on each factor give the maximum bound. [Masks.lean](../work/Masks.lean) checks the off-diagonal numerator from the two sums. [Finite counts](../work/finite.log) verify the product distribution at six field sizes.

**PROVED input construction.** For any fixed \(0<\lambda_0<1\) and sufficiently large power of two \(r,\ q=r^2,\ 2(r+1)/(q-r)\le\lambda_0\), §2 supplies \(m=O_r(d)\) including all basis vectors in \(2^{O_r(d)}\) bit operations. It uses the Garcia–Stichtenoth tower with \(S(x)=x^r+x,\ S(x_{i+1})=x_i^{r+1}/S(x_i)\). Take the least \(N=r^{l-1}\ge d\). Above any \(x_1\notin\mathbb F_r\) in \(\mathbb F_q\) each next value has exactly \(r\) choices, so there are \((q-r)N\) evaluation columns. The paper's local integral lattices give at least \(N\) independent functions integral at finite places and with pole bounded by \(r+1\) in base units at infinity. A nonzero quadratic combination has polynomial field norm of degree at most \(2(r+1)N\). In a split fiber its order counts zeros with multiplicity on **all** branches. This gives the fraction and injectivity, so pivoting \(d\) independent rows installs the standard columns.

## Limits

The pencil need not hit every nonzero formal quadratic. The walk only needs forms nonzero on its span of sampled matrices. Pair mixing is consistent with deterministic four-way dependence. For \(q=4\) the mask eigenvalue is one.

## Tried on

- **ARGUED — SU(2) Wilson theory (2026-12-26), no direct use.** A parity constraint on the center does not supply either a uniform binary field mask or the conditional law of the remaining spins. Even a perfectly mixing pair test can have an exact four-way obstruction, relevant to four-copy estimates.
- **ARGUED — Probabilistically checkable proofs and small-set expansion (2026-12-26), untested beyond this reduction.** For higher-degree line tests, average characters over distinct remaining times before bounding the mask. Check immediately whether the spatial eigenvalue already dominates.
