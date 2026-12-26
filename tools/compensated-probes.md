---
name: Compensated Gaussian probes with marked samples
does: Enforce approximate overlap identities for a tilted conditional law even when the kernel diagonal varies.
use_when: A comparison needs overlap tests that can observe the samples’ descendants as well as the overlaps.
kind: comparison
field: Spin glasses and satisfiability
status: proved
checked: CHECKED by Codex by differentiating the convex correction and verifying the diagonal cancellation and normalization in finite dimension. Infinite-dimensional passage read only.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Computing-the-Random-3-SAT-Threshold-September-27-2026/article.pdf §7.3 conditional Gaussian probing, §7.4 selection
found: 2026-12-22
---

## Statement

PROVED. Let $\mu$ be a probability on a standard Borel space and $C_j$, $j\ge1$, be measurable positive semidefinite kernels with measurable features in separable Hilbert spaces and diagonal at most one. Use independent centered Gaussian fields $g_j$ of covariance $C_j$. For $a_j=2^{-j}$, $1\le x_j\le2$, $s\ge1$, tilt $\mu$ proportionally to
$$e^{h(\zeta)},\qquad h(\zeta)=s\sum_j a_jx_jg_j(\zeta)-\tfrac12s^2\sum_j a_j^2x_j^2 C_j(\zeta,\zeta).$$
Brackets sample independent replicas from the normalized tilt conditional on the fields. Marks of the first $n$ replicas may be generated jointly from them, without further field dependence. Write $E$ for field average and $C(i,k)=C_l(\zeta^i,\zeta^k)$ at fixed $l$. Put $V=g_l/(sa_lx_l)-C_l(\cdot,\cdot)_{\rm diag}$ and $e_l=E\langle|V(\zeta^1)-E\langle V\rangle|\rangle$. For any $n\ge1$ and measurable test $|f|\le1$ of those replicas and marks,
$$\left|nE\langle f C(1,n+1)\rangle-\sum_{i=2}^n E\langle f C(1,i)\rangle-E\langle f\rangle E\langle C(1,2)\rangle\right|\le e_l.$$
Also $\int_1^2 e_l\,dx_l=o(1)$ as $s\to\infty$ uniformly in $\mu$, kernels and other parameters for fixed $l$.

## Why it works

CHECKED. The negative diagonal in the exponent gives $E\mu(e^h)=1$. Average marks first. Gaussian integration by parts inserts $\sum_{i=1}^n C(1,i)-n C(1,n+1)$ in place of $g_l(\zeta^1)/(sa_lx_l)$ inside the tested expectation. The subtraction in $V$ removes $i=1$. The constant one-replica test gives $E\langle V\rangle=-E\langle C(1,2)\rangle$. Subtract and use the absolute deviation.

PROVED control. Extend $x=x_l$ to $[0,3]$ and put $\Psi=\log\mu(e^h)/(s^2a_l^2)+x^2/2$. Then
$$\Psi'=x\langle V\rangle+x,\qquad \Psi''=s^2a_l^2\operatorname{Var}_{\langle\,\rangle}(xV)+1-\langle C(1,1)\rangle\ge0$$
using $xV=g_l/(sa_l)-xC_l(\zeta,\zeta)$ at zero. Jensen bounds $E\Psi$ on the enlarged interval, hence its interior slopes. Integrate the curvature to control thermal fluctuations. Gaussian variance of $\Psi$ is $O_l(s^{-2})$ by the feature norm bound. Bound the derivative between adjacent secants of width $s^{-1/2}$. Integrated over $[1,2]$ their mean slope difference is $O_l(s^{-1/2})$ and dividing the function fluctuations by the width costs the same. Finite-rank truncation passes by exponential moments and $\mu(e^h)^{-q}\le\mu(e^{-qh})$ for $q>0$.

## Limits

The small error is averaged over the selected strength. It need not hold at a prescribed strength or uniformly in the kernel index. The final measure could differ substantially from the original. Deducing an ordered representation still needs separate structural theorems.

## Tried on

- Yang–Mills (2026-12-22) · ARGUED · Untested. Use inner products of bounded gauge-invariant block observables as kernels, conditioning on the outer field. First bound the effect of the tilt on the *unnormalized* doubled-box difference. A cost small per volume can still exceed the entire allowance. No return to the untilted Wilson law is available. ARGUED · Natural for overlap identities in finite-dimensional spin glasses, including questions about the Edwards–Anderson overlap distribution.
