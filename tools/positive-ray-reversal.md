---
name: Positive reversal of quantum dilogarithm factors
does: Reverse a planar product of quantum torus factors with nonnegative integral multiplicities at every output ray.
use_when: Inverting an ordered factorization produces alternating signs although the input factors have positive expansions.
kind: algebraic
field: Algebraic combinatorics
status: proved
checked: CHECKED by Codex at the first mixed exponent and for the truncation inequality.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Elementary-Positivity-of-Chromatic-Quasisymmetric-Functions-September-24-2026/paper.pdf §3, positive reordering and primitive strings, §4 wall factors
found: 2026-12-26
---

## Statement

**PROVED.** Let \(C\) be an additive lattice monoid in a strictly convex planar cone with integral alternating form \(\Omega\) and additive integer charge positive off zero with finite sublevels. Work charge-adically over \(\mathbb Q((v^{-1}))\), with \(X_a X_b=v^{\Omega(a,b)}X_{a+b}\). For \(0\ne p\in C,\ k\in\mathbb Z\), use
\[
 E_{p,k}=\prod_{j\ge0}(1+v^{k-2j}X_p),\qquad
 H_{p,k}=\prod_{j\ge0}(1-v^{k-2j}X_p)^{-1}.
\]
At bounded charge assume parameters bounded above and finitely many occurrences above each lower threshold. Order rays so \(\Omega(p_i,p_j)>0\) for distinct rays with \(i<j\). The product equals a product of such units in reverse ray order with nonnegative integer multiplicities and the same finiteness properties. This applies at every finite charge cutoff. Ray series are uniquely recovered by subtraction at increasing charge.

## Why it works

For a finite list put \(a_{ii}=0,1\) for \(E,H\), respectively, \(a_{ji}=\max(\Omega(p_i,p_j),0)\) off diagonal, and \(\chi(d,e)=d\cdot e-d^Tae\). Use polynomials symmetric within packs of \(d_i\) variables. Multiply by summing over pack shuffles with cross factors \((y_j-x_i)^{a_{ij}-[i=j]}\) for each variable pair. Quotient in degree \(d\) by all two-block products whose first block has higher slope than the total, with slope increasing in the original order. Separated centers distinguish decreasing-slope products. Their degree corrections reproduce the torus twist because \(\chi(d,e)-\chi(e,d)=\Omega(\sum d_ip_i,\sum e_ip_i)\).

The crucial second grading filters restrictions to equal-slope groups. Merging two centers before splitting them forces the leading symbol to have the exact divisibility needed to remove negative separation powers. This permits a coproduct at coincident centers. A signed Poincaré–Birkhoff–Witt decomposition counts primitive generators. Common differentiation \(D\) and multiplication by the mean variable \(T\) satisfy \([D,T]=1\), so primitives occur in strings \(T^j\ker D\). A string starting at polynomial degree \(b\) produces a factor at \(\sum d_ip_i\) with
\[
 k=\sum d_i(k_i+1-a_{ii})-\chi(d,d)-2b.
\]
Odd \(\chi(d,d)\) gives exterior generators \(E\), even gives polynomial generators \(H\).

## Limits

**CHECKED.** For two independent input vectors \(p,r\) of pairing \(m>0\) and parameters \(k,l\), removing the reversed endpoint factors at \(p+r\) leaves
\[
 v^{k+l}(v^m-v^{-m})/(1-v^{-2})^2
 =\sum_{i=0}^{m-1}v^{k+l+m-2i}/(1-v^{-2}).
\]
The sign condition matters already here. For charge at most \(B\), bound input parameters by \(K\ge0\) and absolute pairings by \(A\ge1\). As \(\sum d_i\le B\), a desired \(k\ge L\) only needs inputs \(k_i\ge L-(B-1)K-B-AB^2\), by singling out one copy in the displayed formula. I did not reconstruct the full shuffle coproduct or wall consistency proof.

## Tried on

- **ARGUED — Yang–Mills (2026-12-26), no direct use.** A single scalar twist would have to account for noncommuting holonomies. Already two fundamental SU(2) matrices can have products in opposite orders that are not scalar multiples, so the naive torus model fails.
