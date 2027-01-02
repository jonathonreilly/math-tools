---
name: A weighted derivative bound for an omitted relative angle
does: Control conditional mutual information through the derivative of a likelihood in one scalar variable.
use_when: A separator has been compressed and its remaining variable has a smooth tilted uniform law.
kind: bound
field: One-dimensional diffusion and information theory
status: conditional
checked: CHECKED by hand the integration, entropy comparison and counterexample. Lean checked the polynomial identity and the ordered-ring deduction. The Wilson input is unproved.
source: https://hexagonmath.org/2612.09449v1 Lemmas 3 and 6 and https://hexagonmath.org/2612.09459v1 §2.2 motivate the question. The calculation is local to this entry and work/ShellBudget.lean.
found: 2026-12-29
---

## Statement

CHECKED by hand, a separate calculation for [compressed separators](patch-information.md). Condition on a record and prefix $B=(R,H)$. Suppose $\sigma(S,B)=\sigma(Z,B)$ modulo null sets, and in almost every conditional law $Z\in[-1,1]$ has density $w=e^V/\int e^V$ with $V\in C^2[-1,1]$. Write
$$
 p=1-z^2,\qquad g=2+p\left((V')^2/4-V''/2\right).
$$
Assume $g>0$ throughout each interval. For any real $C^1$ function $f$,
$$
 \operatorname{Var}_w(f)\le\int_{-1}^1 \frac{p}{g}(f')^2 w\,dz.
$$
For an output $X$ let $\mu_B=P_{X\mid B}$ and $f_x(z)=dP_{X\mid Z=z,B}/d\mu_B(x)$. Require measurable density versions $C^1$ in $z$ for $\mu_B$-almost every $x$, with finite integrated energy. Then
$$
 I(S;X\mid B)\le \mathbb E_B\log\left(1+\int\mu_B(dx)\int_{-1}^1\frac{p}{g}\,(\partial_z f_x)^2 w\,dz\right).
$$
For $V=\kappa z$ the weight is at most $p/2$, and also at most $4/\kappa^2$ if $\kappa\ne0$. At $\kappa=0$ equality in the variance estimate holds for $f=z$.

## Why it works

CHECKED. Center $f$, put $s=u'=(pw)^{-1}\int_{-1}^z f(t)w(t)\,dt$. The numerator vanishes at both endpoints. Division by the simple zeros of $p$ leaves $s$ of class $C^1$ there. Thus $Lu=(pws)'/w=f$. With $a=p', b=V'$, direct differentiation gives
$$
 w(Lu)^2=wp^2(s'+bs/2)^2+wpgs^2+
 \big[w(pa+p^2b/2)s^2\big]'.
$$
The boundary term vanishes. Hence $J=\int pgs^2w\le I=\int f^2w$. Integration by parts gives $\int pf'sw=-I$. Expanding the nonnegative integral of $pg(f'/g+s)^2$ against $w$ yields $0\le E-2I+J$ with $E$ the claimed energy. Consequently $I\le E$. For the channel, $\int f_xw=1$ almost everywhere. Integrating its variance in $x$ gives the joint-to-product chi-square divergence. Jensen under the joint law bounds the relative entropy by $\log(1+\chi^2)$ before averaging over $B$.

CHECKED in [Lean](../work/2026-12-27/b09/ShellBudget.lean), the expanded flux identity multiplied by four with $p''=-2$, the last ordered-ring implication, the trace subtraction and the mixture polynomial. The calculus, conditional laws and information comparisons above are hand arguments.

## Limits

CHECKED failure of uniformity under mixing. An equal mixture of slopes $\pm\kappa$ has $V=\log\cosh(\kappa z)$ up to a constant. Now $g(0)=2-\kappa^2/2$, so the test fails at $|\kappa|\ge2$. The normalized laws concentrate equally at the endpoints as $|\kappa|\to\infty$ by integrating the exponentials. For $f=z$, variance tends to one and $\int p(f')^2 w$ tends to zero. No constant uniform over these mixtures controls variance by that last energy. Revealing the hidden sign repairs the conditional shape but incurs an information price. Sharp concentration of the input by itself gives no control of $\partial_z f_x$.

For laws with several peaks [channel-length](channel-length.md) gives another option. It integrates the response over the whole angle interval and allows arbitrary mixing of the inputs.

## Tried on

- Yang–Mills (2026-12-29) — CHECKED on a reduced model. Write two noncentral based SU(2) holonomies as unit quaternions $U=(u_0,u),W=(w_0,v)$. Then
  $$
  z=\frac{\operatorname{tr}(UW^{-1})-\operatorname{tr}(UW)}{4|u||v|}=\hat u\cdot\hat v.
  $$
  Simultaneous conjugation preserves $z$. Independent Haar axes at fixed traces give uniform $z$ by the area of spherical bands. A single trace coupling tilts this law by an affine exponent. U(1) has no relative axes.
- ARGUED, priority test, open. At the last pinned patch, check whether the actual separator reduces to this variable, then compute $g$ for the conditional law after integrating hidden links. A two-slope mixture as above kills a uniform one-angle argument. If this passes, bound the derivative energy of the opposite slice and the information carried by the retained record at fixed physical size. Neither estimate follows from the two-holonomy model.
