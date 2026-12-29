---
name: Binary subspace changes as one butterfly per residual dimension
does: Factor a change of Walsh phase into forward two-point kernels with a count controlled by the difference of two nested dimensions.
use_when: Many columns require identical binary changes of coordinates and a reverse operation would otherwise duplicate recursion.
kind: algebraic
field: Fast transforms
status: proved
checked: CHECKED by Codex — verified the mod-four expansion, inverse signs, nonalternating criterion and routed endpoint correction.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Integer-multiplication-below-n-log-n-September-23-2026/paper.pdf §3, binary phase interface, and §5.1, simultaneous layer
found: 2026-12-26
---

## Statement

**PROVED.** Work on arrays indexed by \(\mathbb F_2^m\) with values in \(\mathbb Z[i,1/2]\). For each subspace \(U\) nondegenerate under the binary dot product define
\[
 D_U=H^{\otimes m}\operatorname{diag}_x(i^{\mathrm{wt}(P_Ux)})H^{\otimes m},\qquad
 H=2^{-1/2}\begin{pmatrix}1&1\\1&-1\end{pmatrix}.
\]
Here \(P_U\) is orthogonal projection. Suppose \(U,V\) are nested and the orthogonal complement of the smaller in the larger has an orthonormal basis \(v_1,\ldots,v_r\). With \(X_vf(x)=f(x+v),\ a=(1+i)/2,\ b=(1-i)/2\),
\[
 D_VD_U^{-1}=\prod_{j=1}^r(aI+bX_{v_j})^{\epsilon_j},\qquad
 \epsilon_j\equiv\operatorname{sgn}(\dim V-\dim U)\,\mathrm{wt}(v_j)\pmod4,\quad \epsilon_j=\pm1.
\]
Equal labels give the identity. For \(k\) columns use the tensor power. This needs \(r\) forward operations \(C^{\otimes k}\), \(C=aI+bX_1\) on one bit, plus binary permutations and diagonal phases.

## Why it works

**CHECKED.** Orthogonal binary vectors overlap in an even number of positions. Their weights therefore add modulo four. On a residual unit line the exponent changes by \(\epsilon_j[v_j\cdot x]\). Expand the phase in the two functions \(1,(-1)^{v_j\cdot x}\). Walsh conjugation sends the character to \(X_{v_j}\). Extend the residual basis to the columns of any invertible binary matrix. Its address permutation takes coordinate shifts to those columns. Conjugate once for the whole product. A reverse factor costs one forward factor since \(C^{-1}=-iZCZ,\ Z=\operatorname{diag}(1,-1)\). Also \(bSCS=H/\sqrt2,\ S=\operatorname{diag}(1,i)\), giving the half-scaled butterfly. All implemented factors are Gaussian dyadic.

**PROVED use.** In the [routing construction](network-frames.md) replace labels by binary spaces and values by Gaussian dyadics. Give distinct triples of even intersection a side wire. Add a central sum over all sources. Subtract it from each central scatter before halving, so the coefficient is \((|T\cap S|-1)/2\). Cancel exactly that coefficient by the side wire when present. Neighbors are binary orthogonal. Use the same subspace schedule, with input phase \(D_{U_a}\) on X. The routed X-to-Y change has exponent \(\mathrm{wt}(x)+2[u_a\cdot x]\) modulo four, where \(u_a\) spans \(U_a\). This puts inverse factors on its 27 supported bits. Correct them using \(C=iZC^{-1}Z\) before and after the route, then undo the signed permutation. With the notation of that construction the total number of child calls is
\(Wm-2N+2I\cdot101\cdot100<Wm\),
where \(W=2N+I(v\cdot147731+101)\). Each child handles all \(k\) columns together.

## Limits

A nonzero alternating residual admits no orthonormal basis. A nondegenerate nonalternating one does. Split off unit lines and hyperbolic planes. Replace a spare unit \(w\) and an orthogonal hyperbolic pair \(a',b'\) by \(w+a', w+b', w+a'+b'\), obtaining three orthogonal units. Repeat. The paper checks the actual residuals. I have not verified the complete precision and runtime analysis. The cost of the basis permutations matters, which motivates the [packed flips](packed-xor.md).

## Tried on

- **ARGUED — SU(2) Wilson theory (2026-12-26), no direct use.** Binary center labels admit these phases, but the trivial center sector already contains infinitely many spins. A center-only norm estimate misses those modes.
- **ARGUED — Fast Walsh transforms (2026-12-26), untested for arithmetic circuit savings.** Count the additions in all changes of coordinates and scalar gates before claiming a gain in a model charging those operations.
