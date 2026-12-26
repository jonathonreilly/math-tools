---
name: Collision factors and isotropic evaluations
does: Force twice the interpolation dimension in a signed support by testing a cycle identity twice.
use_when: Disjoint pairs are unknown, shared endpoints have order data, and a bilinear form vanishes on cycles.
kind: counting
field: Algebraic graph theory
status: proved
checked: CHECKED by Codex for the polynomial reduction, signs and factor descent, without assuming the drawing theorem.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/The-crossing-number-of-complete-graphs-September-23-2026/paper.pdf §§2–4, cycle pairing, injectivity and odd lower bound
found: 2026-12-26
---

## Statement

**PROVED (algebraic part).** On the oriented edges of \(K_{2s+1}\), \(s\ge2\), take a real skew bilinear form \(J\), with \([ip]=-[pi]\), \([ii]=0\). Suppose it vanishes on pairs of cycles (zero vertex boundary), and at each \(i\), \(J([ip],[iq])\) equals half the sign of a fixed order on its neighbours for distinct \(p,q\). Then at least \(\binom{s}{2}^2\) **unordered** pairs of disjoint unoriented edges have nonzero pairing. In the plane, add the half-order terms with orientation signs to interior signed crossings. Averaging two opposite displacements of shared tracks cancels the tied spokes, and total signed intersection of closed walks vanishes.

## Why it works

Assign distinct real labels \(t_i\), \(w_i=1/\prod_{j\ne i}(t_i-t_j)\). The sum of \(J([ip],[kq])H(t_i,t_p,t_k,t_q)\) with weights \(w_iw_pw_kw_q\) is zero whenever each degree of \(H(x,u,y,v)\) is at most \(2s-1\). Indeed each monomial gives two cycles by the Lagrange moment identity.

Evaluate polynomials \(P\) of separate degree \(\le s-2\), symmetric within each pair of variables, on the **ordered** disjoint support. Suppose \(P\) vanishes there. Test with
\[
 H=P(u-v)(u-y)(v-x)U(x)V(y)B(u,v)
\]
where the factors following \(P\) multiply it, \(\deg U,\deg V\le s\), and \(B\) has bidegree at most \((s-1,s-1)\). Only \(i=k\) survives. Products \(UV\) span through degree \(2s\), so isolate each \(i\). Factors \(u-y,v-x\) remove node \(i\) from the neighbour weights. The [even order detector](order-detector.md) forces \(P(t_i,u,t_i,v)=0\). Interpolate in \(t_i\), then use symmetry to divide out all four cross differences. Their product is symmetric within pairs and nonzero on the support. Repeating forces \(P=0\).

Now test two such polynomials multiplied together and by the four-variable Vandermonde. All collisions vanish. The orientation changes of \(J\) and the Vandermonde cancel. This gives a nonsingular diagonal form on the ordered coordinates, identically zero on pairs of evaluation vectors. The image dimension is at most half the support size.

## Limits

**CHECKED.** The first degree totals are bounded by \(2s-1\) in all slots, the second reaches \(2(s-2)+3=2s-1\). The four factors are distinct primes and lower each degree by two. Pair exchange changes the diagonal sign, so merging the two orders before the dimension count would erase the form. There are \(\binom{s}{2}\) symmetric monomials per pair. No verification here of continuous-arc normalization.

## Tried on

- **ARGUED — Yang–Mills (2026-12-26), no direct use.** Even an exact loop identity would need controlled contact values and a nondegenerate weighted pairing. Four-dimensional Wilson loops lack the plane intersection identity used here.
