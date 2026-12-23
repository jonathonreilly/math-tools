---
name: Cancellation of short walks in paired Gaussian determinants
does: Gives an absolute finite-size error for a uniformly conditioned finite-range quadratic integral on a torus and its double.
use_when: The same local operator can be lifted to both periods, including any local constraints and the integration measure.
kind: bound
field: Lattice renormalization group
status: conditional
checked: Codex derived the trace cancellation and bounds by hand. Lean checked the listed integer certificates, not the operator theorem or an interacting application.
source: Local derivation from the finite-range strategy in https://github.com/scottnarmstrong/balaban-lean/blob/493e9eb97292ebf6070c1c217a09bcf1adc23857/Balaban/LargeField/Base/BaseFRWhite.lean lines 342–400 and the determinant question in https://github.com/marikgoldstein/qed3-mass-gap/blob/ae798153b56caf21b5efdfac843fa8aeece07744/paper/mass_gap_abelian_higgs_3d.pdf §8, Lemma 8.3. Neither source states this paired bound. See work/Budget.lean and work/HardMean.lean.
found: 2026-12-22
---

## Statement

**CHECKED · hand derivation.** On a four-dimensional torus of side $D$ in block units and its double take symmetric real precision matrices $A_D,A_{2D}$, $p$ coordinates per block. They are periodizations of the **same** $D$-periodic kernel on the cover, zero for $\ell^\infty$ displacement $>r$ with $r\ge1$. Include all images when periodizing. Both spectra lie in $[a,b]$ with $0<a<b$. Let $Z_L$ be the Euclidean Gaussian integral with exponent $-x^TA_Lx/2$ and Lebesgue measure. Common extensive normalizations are allowed. Put $h=\lceil D/r\rceil$, $q=(\sqrt{b/a}-1)/(\sqrt{b/a}+1)$. Then
\[
 |16\log Z_D-\log Z_{2D}|\le 32pD^4\frac{q^h}{h(1-q)}.
\]
The same conclusion holds on orthogonal block-local hard constraints tiled identically, using induced Euclidean measure and $p$ an upper bound on the dimension per block. Extend the precision by the identity on discarded modes when $1\in[a,b]$. Account separately for any delta-function coarea factor.

## Why it works

**CHECKED** Put $B=((a+b)I-2A)/(b-a)$ and $c=(\sqrt b+\sqrt a)^2/4$. Then $A=c(I-2qB+q^2I)$. Expanding the scalar logarithm at $B=\cos\theta$ gives
\[
 \log A=(\log c) I-2\sum_{m\ge1} q^m T_m(B)/m,\qquad \|T_m(B)\|\le1 .
\]
Every closed walk of length $m<h$ lifts to a closed walk, since a nonzero winding costs displacement at least $D$. Each trace of a polynomial of degree below $h$ on the double therefore equals sixteen times its small-torus counterpart. The remaining two traces each cost $16pD^4$ after volume weighting. The factor two cancels the Gaussian half. This is a trace comparison before taking absolute values.

**CHECKED · two concrete tests.** Use the [transported mean bound](transported-means.md) at $l=5,d=4$, real fibre dimension at most 12, $p\le7500$, $r=1$. Denote the full nearest-neighbor energy by $E$ and squared norm by $u$. Assume the transports, constraints and symmetric form errors repeat on the double. Write $D_j=D_0 5^j$ for any finite list $0\le j\le J$. Bounds below sum the absolute paired errors for the independent Gaussian factors at all these scales.

1. Add all the path means to the precision form, $25E+\sum_{B,z}\|\mu_z\|^2+t$, where $|t|\le u/8$ and $t$ has range one. The within-block estimate gives $5(u-\sum\|\mu_z\|^2)\le192 E$ and $E\le16u$ by the edge triangle inequality. Hence $[a,b]=[1/2,402]$ works, $q\le14/15$. With $D_0=625$, $(14/15)^{125}\le1/5000$. The ratio of successive upper bounds is at most $125(14/15)^{4D_0}<1/2$. Thus the sum is below $2\cdot32\cdot7500\cdot15\cdot625^3/5000^5<10^{-3}$.
2. Impose one prescribed mean $r_B u_{\rm field}=0$ per block with $\gamma_B\ge1/4$ everywhere, and use $25E+t$ on this kernel with a range-one error $|t|\le u/128$. Now $5u\le3072 E$, so $[1/32,401]$ works on the kernel. The block projection does not enlarge block range. With $D_0=3125$, $q\le57/58$, $(57/58)^{625}\le1/40000$. The same ratio test gives a sum below $2\cdot32\cdot7500\cdot58\cdot3125^3/40000^5<10^{-5}$.

The purely integer checks are [Budget.lean](../work/qed3/b00/Budget.lean) and [HardMean.lean](../work/qed3/b00/HardMean.lean). Their linear inequalities are in integer units. The real inequalities follow directly by the displayed bounds.

## Limits

**CHECKED** These are explicit auxiliary models. No claim that the true Wilson Hessian, its constraints or the coarse integral have this form. An inverse bound on each torus separately does not give the common covering kernel. For a field-dependent matrix a periodic repetition tests just one paired background. Two independent integrations over coarse configurations are different.

## Tried on

- **CHECKED · Yang–Mills diagnostic (2026-12-22), worked for the stated Gaussian factors only.** First check a tiled background and the actual constrained Hessian. Reject this estimate if the domain projection is nonlocal, a non-extensive coarea term survives, or the spectral interval degenerates. Removing the penalty and constraints already fails on the massless flat quadratic action. The trial also succeeds for the constrained abelian model.
- **ARGUED · Low-temperature O(N) expansion (2026-12-22), open.** Test the periodic Gaussian normalizers before attempting to compare nonlinear activities.
