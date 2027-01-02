---
name: Testing transfer purity by moving an independent probe into a slab
does: Bound a periodic trace defect by averaged covariances of centered unit tests on an open path, with a decreasing cost as the probe approaches the middle.
use_when: Direct estimates for whole boundary operators lose a factor per site and one can average a boundary observable into the slab.
kind: decay-and-gaps
field: Transfer operators and statistical mechanics
status: conditional
checked: Codex derived both comparisons by hand and enumerated finite paths. Rational variance, scalar projection inequalities and budget checked in Lean. The uniform Wilson input is open.
source: https://arxiv.org/pdf/2612.37553v1 Appendix A, Lemma A.2 and Proposition A.3, pp. 12–15, inspiration only. The reduction here is a separate derivation.
found: 2026-12-31
---

## Statement

CHECKED conditional reduction. Let $T$ be a real symmetric positive semidefinite integral operator with continuous nonnegative kernel and strictly positive row integrals on a compact metric probability space $(X,\mu)$. All powers of kernels below mean composition. Fix integers $D\ge8$ and $1\le d\le D/8$. Write $A=T^d$, $r(x)=\|A(x,\cdot)\|_2$, $U(x)=A(x,\cdot)/r(x)$, and sample the open path $(X_0,\ldots,X_{2d})$ with density against product measure
$$Z^{-1} r(x_0)\prod_{i=1}^{2d}T(x_{i-1},x_i)\,r(x_{2d}),\qquad Z=\|Ar\|_2^2.$$
Use the same law for an independent path $X'$. Set
$$m=E U(X_0),\quad b=\|m\|^2>0,\quad
g_s(x)=E[U(X_0)\mid X_s=x]=\frac{T^{d+s}(x,\cdot)}{(T^s r)(x)},\quad 0\le s\le d.$$
Take $v=m/\sqrt b$, $P=I-v\otimes v$. For $z=X'_s$ held fixed test the same scalar function $f_z(x)=\langle U(x),P g_s(z)\rangle$ on both ends. Set
$$K_s=E_z\operatorname{Cov}(f_z(X_0),f_z(X_{2d})),\qquad
L=E[\langle U(X_0),v\rangle\langle U(X_{2d}),v\rangle].$$
Each test is centered and has absolute value at most one. Then $L\ge b$ and
$$K_0\ge K_1\ge\cdots\ge K_d\ge0,\qquad
0\le\log\frac{(\operatorname{Tr}T^D)^2}{\operatorname{Tr}T^{2D}}
\le 2\log(1+K_s/L^2)\le 2K_s/L^2.$$
No choice of a vacuum vector or supremum over boundary readings enters the test.

## Why it works

CHECKED. Given the middle slice, the ends are independent with identical conditional laws by reflection. Thus
$$M=E[U(X_0)\otimes U(X_{2d})]=A^4/Z=m\otimes m+C,\qquad C=\operatorname{Cov}(g_d(X_d))\succeq0.$$
The two factors $r$ cancel the two row normalizations. In particular $L=\langle v,Mv\rangle\ge b$. With $Y=g_d(X_d)-m$ independent of the probe,
$$K_s=E\langle P Y,g_s(X'_s)\rangle^2,\qquad K_d=\operatorname{Tr}((PMP)^2).$$
By the Markov property $E[g_s(X'_s)\mid X'_{s+1}]=g_{s+1}(X'_{s+1})$. Consequently $K_s-K_{s+1}$ is exactly the mean square of $\langle P Y,g_s(X'_s)-g_{s+1}(X'_{s+1})\rangle$. This measures the cost of stopping early.

Write $N=\|M\|_{\rm op}$ and $q=\|PMv\|^2$. Since $0\le M^2\le NM$,
$$L^2+q\le NL,\qquad N^2-L^2-2q=(N-L)^2+2(NL-L^2-q)\ge0.$$
Decomposing along $v$ gives
$$\operatorname{Tr}M^2=L^2+2q+K_d\le N^2+K_d,\qquad
\frac{\operatorname{Tr}M^2}{N^2}\le 1+\frac{K_s}{L^2}.$$
The left ratio sums all eigenvalues of $T$ divided by the top eigenvalue and raised to power $8d$, counted with multiplicity. Increasing the power to $D$ can only decrease this sum. Keep just the top eigenvalue in the denominator $\operatorname{Tr}T^{2D}$ to finish. The lower bound follows by expanding the numerator.

CHECKED comparison. Simply centering the probe with $g_s(z)-m$ in place of $P g_s(z)$ gives a cost $H_s$ decreasing to $H_d=\operatorname{Tr} C^2$. This also works since $K_d\le H_d$ and $L\ge b$. Alternatively put $a=b^2$, $u=\langle m,Cm\rangle$. The Rayleigh bound gives $\operatorname{Tr}M^2/N^2\le a(a+2u+H_d)/(a+u)^2\le1+H_s/a$. Projection can improve this version by an unbounded factor.

CHECKED in Lean over the rationals. [Projection](../work/2026-12-23/b21/Projection.lean) covers the cleared inequality above. [Checks](../work/2026-12-23/b21/Checks.lean) covers a finite conditional variance step, the unprojected comparison and the box arithmetic. See the projection and other axiom reports. The Hilbert space identities, spectral argument and logarithms are by hand. A second computation by direct path enumeration tested four projected cases and three unprojected cases. The source supplies the common-state strategy. The reduction here is my derivation.

## Limits

CHECKED. Let $d=1$, $D=8$, $t=1/n$ with $n\ge2$ and take $k+1$ uniform atoms. Use orthonormal coordinates.

- **Why project.** For $T=\operatorname{diag}(1,t,\ldots,t)$ set $Z=1+kt^4$. Then $M=\operatorname{diag}(1,t^4,\ldots,t^4)/Z$ and $m=(1,t^4,\ldots,t^4)/Z$. The first diagonal of $C$ gives $\sqrt{H_1}/b\ge kt^4/(1+kt^8)$. But $\|Pe_1\|^2=kt^8/(1+kt^8)$ and $L\ge1/[Z(1+kt^8)]$. Splitting $ZM=t^4 I+(1-t^4)e_1\otimes e_1$ gives $\sqrt{K_1}/L\le(1+kt^8)\sqrt{k}\,t^4+kt^8$. For $k=n^7$ the unprojected cost diverges and the projected cost vanishes. The separation persists by continuity after sufficiently small strictly positive perturbations at each $n$.
- **Why move and normalize.** For $T=\Pi+t(I-\Pi)$, where $\Pi$ averages, $L=b=1/(1+kt^2)$. On mean-zero functions the covariance of $g_s$ has eigenvalue $bt^{2+2s}$ of multiplicity $k$. Thus $K_0/L^2=kt^6$ while $K_1/L^2=kt^8$. For $k=n^7$, the first diverges and the second vanishes. For $k=n^8$ the best cost is one and the trace ratio tends to four, even though every covariance across the open ends of two scalar tests bounded by one is at most $t^2$ in absolute value by the $T^2$ transition.

The open ensemble differs from the periodic guard law in the library's guard-compression. This controls an operator covariance of conditional unit rows, without assuming that interior marginals are well conditioned. At the midpoint the remaining estimate could be as hard as the target.

## Tried on

- Yang–Mills (2026-12-31). ARGUED, worth trying with $d=\lfloor D/8\rfloor$, $s=d$. Use the four rectangular transfers at the **same** coupling, doubling one side at a time, under the stated kernel hypotheses and partition trace identities. The weights are $8,4,2,1$ by telescoping. Each $K_d/L^2\le1/3000$ suffices. For any orthonormal tests $v_j$ perpendicular to $m$, $\sum_j\operatorname{Var}(\langle v_j,g_d(X_d)\rangle)^2\le K_d$ by Bessel on the diagonal matrix units. Exceeding $L^2/3000$ rejects this allocation on that rectangle. Try projecting a trace of a winding loop and $1-\mathrm{Re}\operatorname{tr}(UVU^{-1}V^{-1})/2$ for two based SU(2) loops. The latter vanishes for commuting holonomies. Orthonormalize the nonzero projections. Passing these tests leaves every unmeasured direction to control. No cutoff-uniform bound or separation from weak U(1) has been proved.
