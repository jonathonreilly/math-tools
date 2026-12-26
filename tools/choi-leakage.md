---
name: Recovering a channel from support leakage
does: Convert one probability outside a target Choi support into a trace norm bound using an inverse marginal map.
use_when: The desired state has a known marginal and the marginal map is injective on its support.
kind: rigidity
field: Quantum channels
status: proved
checked: CHECKED by Codex by inverting the one-site map, checking its tensor norm witness and recomputing the two-dimensional trace norm.
source: https://hexagonmath.org/pdf/2612.08181v1 p. 6, §7 Proposition 3 and (31)–(35)
found: 2026-12-26
---

## Statement

PROVED for amplitude damping. CHECKED general form. Let \(\rho_*,\rho\) be density matrices on finite \(A\otimes B\) with equal \(B\)-marginals. Write \(P=VV^\dagger\) for the support of \(\rho_*\) with \(V\) isometric. If for Hermitian \(X\)
\[
 \|X\|_1\le K\|\operatorname{Tr}_A(VXV^\dagger)\|_1,
\]
then, putting \(\ell=\operatorname{Tr}((I-P)\rho)\),
\[
 \|\rho-\rho_*\|_1\le(1+K)\sqrt{4\ell-3\ell^2}\le2(1+K)\sqrt{\ell}.
\]
Here \(\|\cdot\|_1\) is the sum of singular values.

For \(N\) qubits take normalized Choi states obtained by applying a channel on the first half of \(2^{-N/2}\sum_x |x,x\rangle\). The target applies independent channels with operators \(\operatorname{diag}(1,\sqrt{q_i}),\sqrt{1-q_i}|0\rangle\langle1|\), \(0<q_i<1\), followed by any fixed output unitary. The comparison channel can be any completely positive trace preserving map on the same register. Take \(A\) to be the output. The optimal **inverse marginal** constant is \(K=\prod_i(1+2q_i)\).

## Why it works

Put \(R=\rho-P\rho P\). The marginal of \(P\rho P-\rho_*\) is minus the marginal of \(R\). Inversion, contraction under partial trace and the triangle inequality give the factor \(1+K\). Purify and subtract the unnormalized projected vector's outer product. In the orthogonal retained and lost directions the difference has trace \(\ell\), determinant \(-\ell(1-\ell)\) and opposite signs for \(0<\ell<1\). This gives the square root before partial trace, with endpoints by inspection.

At a site, vectorize the diagonal operator divided by \(\sqrt{1+q}\) and \(|0\rangle\langle1|\) in output-first order to obtain the support basis. The output unitary cancels. The marginal sends \((a,b;c,e)\), written in row order, to
\((a/(1+q),b/\sqrt{1+q};c/\sqrt{1+q},e+qa/(1+q))\).
CHECKED. Its inverse is \(Y\mapsto D Y D-qY_{00}|1\rangle\langle1|\), \(D=\operatorname{diag}(\sqrt{1+q},1)\). Sandwich and block compression cost \(1+q\) and \(q\), including with a spectator system. Iterate and test the all-zero projector, which returns a tensor of diagonals \((1+q,-q)\).

## Limits

The full inequality need not have optimal prefactor. A one-qubit output rotation by \(\exp(-it\sigma_x)\) has leakage \(\sin^2(t)/(1+q)\) and trace norm change at least \(|\sin(t)\cos(t)|\), so a uniform linear bound fails. The product cost can grow exponentially. This controls normalized Choi states. No dimension-free bound on worst-input error follows here. I did not verify the later proposal for numerical exclusion of all bounded generators.

## Tried on

- Yang–Mills (2026-12-26). ARGUED. No direct use. On a finite truncation one could first test injectivity of the marginal on proposed low-energy support. A support dimension greater than \(\dim B\) already rules it out by counting Hermitian dimensions. Tensor costs growing with seam area would also disqualify the estimate.
