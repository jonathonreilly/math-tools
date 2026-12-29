---
name: Concavity of multiplication profiles by a determinant filtration
does: Convert a common invariant kernel for all multiplication slices into an arithmetic concavity inequality between adjacent input lengths.
use_when: Two neighboring dimensions occur as the quotient and kernel of a doubled module.
kind: algebraic
field: Tensor geometry
status: proved
checked: CHECKED by Codex — checked the exact sequence, degeneration signs and reversed middle sector including the endpoint lengths.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Matrix-Multiplication-Nine-Fourths-October-2-2026/paper.pdf §4, discrete concavity and shifted tripling lemmas, using §3
found: 2026-12-26
---

## Statement

**PROVED.** For positive integers \(a,b\), set \(C(a,b)=\sum_{i<a,j<b}x_i y_j z_{i+j}\), starting at zero. Let \(\lambda\) be a nonnegative character on complex trilinear tensors, additive on full direct sums, multiplicative on products, normalized on rank one, monotone under legwise linear substitutions and degenerations. Write \(p_X=\log_2\lambda(x\sum_{i=1}^2 y_i z_i)\), and similarly \(p_Y,p_Z\). Assume \(t=(p_X+p_Y+p_Z)/3>0\). Permute the three legs by \(\pi\) and put
\[
 P(a,b)=\Big(\prod_{\pi\in S_3}\lambda(\pi C(a,b))\Big)^{1/(6t)} .
\]
Then \(P\) is symmetric, \(P(1,b)=b\), \(P(a,b)\le(a+b-1)^{1/t}\), and
\[
 2P(a,b)\ge P(a,b-1)+P(a,b+1)\quad(b\ge2),\qquad
 P(a,3h+a-1)\ge3P(a,h)\quad(h\ge1).
\]

## Why it works

**CHECKED.** Let \(V_e\) be binary forms of degree \(e\) in \(u,v\). On \(V_e\otimes\langle s,w\rangle\), substituting \((s,w)=(u,v)\) surjects onto \(V_{e+1}\) with kernel \((uw-vs)V_{e-1}\) by dimension. Use this filtration at \(e=b-1,a+b-2\). Multiplication by every \(f\in V_{a-1}\) preserves the kernel. In the doubled tensor give kernel input weight \(-1\), dual kernel output \(+1\), others zero. The only negative block vanishes. The limit is \(C(a,b+1)\) and \(C(a,b-1)\) sharing the first leg.

Apply [shared-leg entropy](shared-leg.md) with **one common law** on the two pieces for all six permutations. The sum of shared-leg exponents is \(6t\). Thus the geometric product gives \(2P\ge e^{H(q)}P_-^{q_-}P_+^{q_+}\). Choose \(q\) proportional to the two values to recover their sum. Interpolation at \(a+b-1\) distinct points gives the upper bound, and powering dot products gives the boundary normalization.

For tripling partition the longer input in consecutive lengths \(h,h+a-1,h\) and the output in lengths \(h+a-1,h,h+a-1\). Give their middle groups weights \(+1,-1\) respectively. The outer inputs land only in the corresponding outer outputs. In the middle, \(x_{a-1-u}y_{h+u+r}z_{h+a-1+r}\), \(0\le u<a,0\le r<h\), gives one copy with last two legs swapped and first reversed. Use the uniform law on three pieces and multiply over permutations.

## Limits

Reversal identifies one individual block for valuation. Applying different substitutions to the same shared leg would be invalid. A collection of unrelated slice filtrations is insufficient.

## Tried on

- **ARGUED — SU(2) Wilson theory (2026-12-26), failed for bare fusion.** The two neighboring representations in a fundamental tensor product suggest the filtration. A plaquette coupling involves independent group actions. Test \(uw-vs\) under \(-I\) on just the first pair of variables and then under a diagonal matrix with unequal eigenvalues there. The latter does not preserve its line. Diagonal covariance alone does not supply a common slice kernel.
- **ARGUED — Tensor complexity of other multiplication maps (2026-12-26), untested.** Test the multiplication of sections of a graded ring first for surjectivity and a common two-generator syzygy of precisely the required dimension.
