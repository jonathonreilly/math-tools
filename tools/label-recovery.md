---
name: Sharp two-sided affinity bounds for midpoint recovery
does: Convert residual dependence within each label into upper and lower bounds for the missing log purity.
use_when: Two halves have a nonnegative amplitude and the midpoint can be observed more easily than the doubled partition function.
kind: comparison
field: Information theory and transfer operators
status: claimed
checked: Codex derived both sharp exponents, checked endpoint examples by hand and kernel-checked finite integer inequalities Affinity.low and Affinity.high
source: https://github.com/zetareticula/yang-mills-vortex/blob/fdc6b11820e2231b6867542af7237f13d4c76e4f/release/yang-mills-v35-r16-flat.tex lines 15179–15214, sequential entropy principle only. Extends the library entries label-recovery and label-purity, Statements. Two-sided comparison derived here.
found: 2026-12-22
---

## Statement

CHECKED by hand. Let $X\sim r$ on a standard Borel space. Given $X=x$ draw $Y$ with jointly measurable probability density $p_x$ against a fixed sigma-finite measure. Use a finite label $i=i(X)$, masses $w_i>0$, conditional input laws $r_i$, and $\bar p_i=E_{r_i}p_x$. Write $F(p,q)=\int\sqrt{pq}$, $k(x,x')=F(p_x,p_{x'})^2$. For independent draws in each expectation put
$$
 P=E_{r\otimes r}k>0,\quad P_i=E_{r_i\otimes r_i}k,\quad
 h=-\log P,\quad H=\frac{\sum_i w_iP_i}{P},\quad
 a_i=E_{r_i} F(p_x,\bar p_i).
$$
Then $H\ge1$ and
$$
 a_i^4\le P_i\le a_i^{4/3},\qquad
 \log H-\log\sum_i w_i a_i^{4/3}\le h
 \le\log H-\log\sum_i w_i a_i^4 .
$$
The old trial-law bound remains available. Given arbitrary probability densities $\nu_i$, put $d=1-E_r F(p_x,\nu_i)^2,\ J=E_r D_{\rm KL}(p_x\|\nu_i)$. Then
$h\le\log H-2\log(1-d)\le\log H+2J$, in the extended sense.

## Why it works

Within one label take the nonnegative kernel $M(x,y)=\sqrt{p_x(y)}$ from the output space to $L^2(r_i)$. Its row and column lengths are $u=1$ and $v=\sqrt{\bar p_i}$, both unit vectors. Thus $a_i=\langle u,Mv\rangle$ and $P_i=\|MM^*\|_{\rm HS}^2$. Write $s=\|M\|_{\rm op}$. Then $a_i\le s\le P_i^{1/4}$. For the reverse inequality,
$$
 (MM^*M)(x,y)\le s\,u(x)v(y)
$$
by testing $M$ against its column and row. Multiply by $M(x,y)\ge0$ and integrate. This gives $P_i\le s a_i$, hence the exponent $4/3$. The same argument works for a rectangular nonnegative joint amplitude using both marginal square roots as $u,v$.

The conditional mean of the projectors onto $\sqrt{p_x}$ has squared Hilbert–Schmidt norm $P_i$. Averaging these mean projectors gives the unconditional one, proving $H\ge1$ by convexity. Testing on $\sqrt{\nu_i}$ and using Cauchy–Schwarz twice gives $PH\ge(1-d)^2$. Jensen gives $1-d\ge e^{-J}$. The mixture minimizes $J$ by the entropy chain rule. For a list of output coordinates the minimizing cost is the sum of conditional mutual informations $I(X;Y_j\mid i,Y_{<j})$. Use [orbit entropy](orbit-entropy.md) to discard a coordinate's gauge redundancy only when both kernels agree on each orbit given the past.

## Limits

CHECKED by the Lean kernel in [Affinity.lean](../work/2026-12-22/b12/Affinity.lean). For a finite nonnegative integer matrix $M$ let $B=u^TMv,\ L=\|MM^T\|_F^2$. The two results are $B^4\le L\|u\|^4\|v\|^4$ for arbitrary nonnegative integer vectors and $L^3\le B^4$ when they majorize the row and column lengths. Index lists may be padded by zero rows or columns outside the lists. CHECKED by hand. Common scaling clears rational denominators by homogeneity. Approximate the lengths from above and pass to finite real matrices by continuity. The Hilbert space argument, disintegration and lattice application remain hand derivations.

CHECKED sharpness for one label as $\epsilon\downarrow0$. With two atoms of probabilities $1-\epsilon,\epsilon$ copied perfectly, $P=(1-\epsilon)^2+\epsilon^2,\ a=(1-\epsilon)^{3/2}+\epsilon^{3/2}$. Then $h/(-\log a)\to4/3$. Instead take the joint amplitude on two uniform binary marginals to be $\sqrt{1-\epsilon}\,uu^T+\sqrt{\epsilon}\,vv^T$ for $u=(1,1)/\sqrt2,\ v=(1,-1)/\sqrt2$. Its entries are nonnegative for $\epsilon\le1/2$, $P$ is the same and $a=\sqrt{1-\epsilon}$, giving limit 4. Phases can invalidate the comparison. A channel on either coordinate within a label increases affinity by Cauchy–Schwarz. Partial measurements thus give lower tests for $h$. An upper certificate requires controlling the omitted information.

## Tried on

- Yang–Mills mass gap (2026-12-22) · CHECKED reduction, open estimate. For even time length $D$ take real symmetric nonnegative $M=T^{D/2}/\sqrt{Z_D}$ on spatial slices. The joint density of opposite slices in the **short** periodic box is $M(x,y)^2$, and $P=Z_{2D}/Z_D^2$ with spatial size fixed. The label factor $H$ is the sum of doubled-box label coincidence probabilities divided individually by the short-box label masses, by integrating $(M^2)(x,x')^2/P$. With a constant label one gets $(4/3)(-\log a)\le h\le4(-\log a)$. Test a single spatial winding observable first. If its affinity already forces too large a lower bound, no refinement can help that box. Otherwise the unresolved conditional affinities must still be bounded uniformly. The upper bound alone was already implicit in the library's prefix-hellinger entry. The reverse exponent and labelwise test are the contribution here.
- Compact U(1) comparison (2026-12-22) · ARGUED. The corresponding free Gaussian photon fails this test on a single transverse mode, as computed in the coverage report. Passing from the free theory to the compact interacting measure requires additional estimates.
