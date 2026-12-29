---
name: A conditional SU(2) contraction for a chain of adjoint averages
does: Bound the conditional mean norm of a three-term adjoint average and sum responses along a chain of disjoint loop pairs.
use_when: A two-sided estimate uses adjoint rotations in a common frame and the controlling loops retain long unrevealed link sets.
kind: decay-and-gaps
field: Holomorphic cylinder estimates applied to lattice gauge theory
status: conditional
checked: CHECKED by Codex by a quaternion plane argument and a conditional spin-one moment calculation. Lean checked the Gram polynomial and scalar bounds. The response inequality is an assumption.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Global-Spherical-Shells-on-Minimal-Surfaces-of-Class-VII-September-24-2026/build/sections/cylinder.tex#L192-L354 (§6, source of the chain argument only. The Wilson calculation below is a local synthesis)
found: 2026-12-26
---

## Statement

**ARGUED · local application of [flat-chain](flat-chain.md).** The manuscript treats holomorphic cylinders. The following Wilson calculation is additional. Write \(H,G\) for two fixed based loop words at the same site of a finite periodic four-dimensional SU(2) Wilson lattice, all periods at least three, weight proportional to \(\exp(\beta\sum_p\operatorname{ReTr}(U_p)/2)\) against Haar links, \(\beta\ge0\). Use one orientation per plaquette. In **each** word select \(n\ge\max(1,6\beta)\) distinct unoriented links, each used exactly once and absent from the other word. Within each selected set no two links belong to one plaquette. The two lengths may differ. Condition on all links outside the two sets. For the Euclidean operator norm on imaginary quaternions put
\[
 M=\tfrac13(I+\operatorname{Ad}_H+\operatorname{Ad}_G),\quad
 r=\|M\|,\quad D=|\operatorname{Im}H\times\operatorname{Im}G|^2 .
\]
**CHECKED by hand.** Pointwise \(1-r\ge8D/27\). Almost surely \(r<1\), and
\[
 \mathbb E[D\mid{\rm outside}]\ge6/25,\qquad
 \mathbb E[r\mid{\rm outside}]\le209/225 .
\]

**ARGUED · conditional chain.** Use pairs indexed by \(1,\ldots,L\). No selected link may occur in another pair's words. Fix an integer \(P\ge1\). Suppose finite nonnegative responses on the interval and its width-\(P\) exterior satisfy \(m_i\le B\) on the exterior, with \(B\) deterministic, and
\[
 m_j\le r_j\max_{|k-j|\le P}m_k,\qquad 1\le j\le L .
\]
They may depend on the whole configuration. With \(\rho=1-(8/27)(6/25)^P\),
\[
 \mathbb E m_j\le B\left(\rho^{\lfloor j/P\rfloor}
 +\rho^{\lfloor (L+1-j)/P\rfloor}\right),\qquad
 \sum_{j=1}^L\mathbb E m_j\le\frac{2PB}{1-\rho}.
\]
For instance the premise holds for the norms of vectors updated by applying \(M_j\) to a convex combination of isometrically transported neighbours. No such inequality for the full physical transfer has been shown.

## Why it works

**CHECKED · three quaternions.** Write \(q_i=1,H,G\). The Gram matrix of these three real unit four-vectors has eigenvalues \(a\ge b\ge z\ge0\), sum three and product \(D\) by subtracting the real coordinates along the first vector. For unit imaginary \(v,w\), the orthogonal involution \(q\mapsto-wqv\) has fixed plane \(\Pi=\{q:qv=wq\}\). Right multiplication by any unit imaginary perpendicular to \(v\) interchanges its two eigenspaces. Hence
\[
 6(1-\langle w,Mv\rangle)
 =\sum_i|q_i v-wq_i|^2=4\sum_i\operatorname{dist}(q_i,\Pi)^2 .
\]
Every real two-plane arises this way. For an orthonormal basis \(p,q\) use \(v=p^{-1}q,\ w=qp^{-1}\). The least residual over planes is \(z\), by diagonalizing \(\sum_i q_i q_i^T\) and keeping its two largest eigenvalues. Thus \(1-r=2z/3\). Since \(4ab\le(a+b)^2\le9\), this gives the stated bound. It detects the half-trace defect \(1-\operatorname{ReTr}([H,G])/2=2D\) by comparing \(HG\) and \(GH\).

**CHECKED · conditional moment.** Fix all but one selected set. Each link sees six staples. The real part of its product with their quaternion sum is a Euclidean linear form, so a translation gives density proportional to \(e^{\kappa t}\) with \(t\) the real coordinate and \(0\le\kappa\le A=6\beta\). No plaquette uses two selected links in this set, hence conditional independence. Translations or inversions only change rotations in the mean adjoint. For a central tilt its mean is \(b_\kappa I\), where \(3b_\kappa=\mathbb E(4t^2-1)\) by conjugation symmetry and the adjoint trace. Haar has radial density proportional to \(\sqrt{1-t^2}\). Integrate the derivative of \(t(1-t^2)^{3/2}e^{\kappa t}\) from \(-1\) to \(1\) to obtain
\[
 0\le3b_\kappa=\kappa\mathbb E[t(1-t^2)]
 \le\kappa\mathbb E[1-t^2]=3\kappa(1-b_\kappa)/4 .
\]
The sign follows by pairing \(t,-t\). Thus \(0\le b_\kappa\le A/(A+4)\). The norm of the conditional mean rotation of the word is at most \((A/(A+4))^n\le A/(A+4n)\le1/5\) for \(A>0\), and zero at \(A=0\).

**CHECKED · two successive conditionings.** For fixed \(y=\operatorname{Im}G\), \(2D=|y|^2-y\cdot\operatorname{Ad}_H y\). First integrate the \(H\) set, giving at least \((2/5)|y|^2\) for \(D\). Next use \(4|y|^2=3-\operatorname{tr}\operatorname{Ad}_G\) conditional on the complement of the \(G\) set, giving at least \(3/5\) for \(|y|^2\). Both inequalities descend to the common exterior by the tower property. Positive continuous conditional densities exclude \(G=\pm1\) and alignment with a given nonzero \(y\) almost surely. This argument uses only the first adjoint moment. The existing library entry commutator-tail.md instead controls small values of \(D\).

**CHECKED · crossing a strip.** From a positive \(m_j\), follow a maximizing neighbour. Values strictly increase until the path exits. On a left exit it visits each full band of \(P\) sites counted from site 1 up to \(j\), since a jump over the band takes at least \(P+1\) steps in the index. Drop other factors and bound by the product of those band maxima of \(r_i\). Add the right-exit bound for the other direction. For a band \(F\),
\[
 \max_{i\in F}r_i\le 1-\tfrac8{27}\min_{i\in F}D_i
 \le 1-\tfrac8{27}\prod_{i\in F}D_i .
\]
Conditional on every link outside the band's selected sets, the mean product is at least \((6/25)^P\) by peeling one pair at a time. Other bands' maxima are measurable at each band removal. This yields the two geometric tails without summing over paths or assuming independent bands. Each depth occurs at most \(P\) times per side.

## Limits

**CHECKED · separate finite test.** The [integer check](../work/rotation_check.py) constructs rotation matrices directly on primitive four-tuples in \([-2,2]^4\) modulo overall sign, normalizing by their lengths. It checks all seven principal minors of \((1-8D/27)^2I-M^TM\) after clearing denominators. In [37,128 unordered pairs](../work/rotation.log) the only singular slacks were the 1,176 commuting pairs. This finite check does not prove the general formula.

**CHECKED.** The [Lean file](../work/Checks.lean) checks the Gram expansion, the polynomial inequalities for \(8D/27\), the product induction and conversion to \(209/225\). The plane minimization, conditional laws and path argument are hand checks. The coefficient \(8/27\) is approached as the three unit quaternions approach a planar equilateral triple through independent triples, with \(a,b\to3/2\). With only two rotations their relative rotation has a fixed axis, so their average has norm one. Commuting loops also give \(r=1\). Uniformity needs fixed \(P\) and the stated link lengths. Reweighting by a function of the selected links can invalidate the moment bound.

## Tried on

- **CHECKED · Wilson loop pairs (2026-12-26).** Take straight windings in spatial directions 1 and 2 at one site per distinct time slice, spatial periods at least \(\max(3,6\beta)\). All selected links qualify. At \(P=1\) the resulting bound is independent of chain length and coupling. In U(1) the adjoint average is the identity. Worked for the auxiliary response.
- **ARGUED · Yang–Mills mass gap (2026-12-26).** First try to represent the centered physical response with the displayed neighbour inequality. The fastest rejection test is the invariant tensor \(\sum_{i=1}^3 e_i\otimes e_i\) in two adjoint factors. Every simultaneous rotation fixes it. Subtracting the vacuum alone does not remove arbitrary singlet excitations. A proof needs control of that sector and of any amplification from summing modes. Open.
