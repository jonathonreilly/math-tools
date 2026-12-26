---
name: Cutting off a divergence comparison at equal replica likelihood
does: Certify small loss of affinity by a signed drift on the tails of a likelihood ratio with an explicit allowance for errors.
use_when: Direct and exchanged probability densities live on the same compact manifold and different vector fields work on the two tails.
kind: comparison
field: Geometric analysis and transfer operators
status: claimed
checked: Codex by hand, the weak identity, a circle example and conditional scores. Lean checked the pointwise implication, drift algebra, budget and bracket identities under stated algebraic hypotheses
source: https://hexagonmath.org/2612.08140v1 §14 for the common-flux idea. This threshold inequality is derived here. The purity interpretation uses the library entry pairing-projection, Why it works.
found: 2026-12-26
---

## Statement

CHECKED by hand here. Let $v,w$ be smooth strictly positive functions of unit $L^2(dx)$ norm on a compact Riemannian manifold without boundary. Write
$$
 m=(v^2+w^2)/2,\quad \ell=\log(v/w),\quad b=\tanh\ell,\quad s=|b|,
 \quad H(s)=1-\sqrt{1-s^2},\quad L=1-\int vw\,dx=E_m H(s).
$$
For $0<t<1$ choose separate smooth vector fields on $b>t$ and $b<-t$, each extending smoothly past the closure of its own region. Denote them by $X$ on their respective regions and put $g=-m^{-1}\operatorname{div}(mX)$. On $s>t$ define
$$
 R=s\sqrt{1-s^2}\,X\ell+(H(s)-H(t))(1-\mathrm{sgn}(b)g).
$$
For every $0\le\epsilon<1/2$,
$$
 (1-2\epsilon)L\le H(t)+E_m[\mathbf1_{s>t}(R-\epsilon s^2)_+].
$$
In particular the following two inequalities on the tails give zero error
$$
 \mathrm{sgn}(b)g\ge1,\qquad
 X\ell\le\epsilon s/\sqrt{1-s^2}.
$$
These are sufficient conditions. The integrated positive part permits localized failures.

## Why it works

CHECKED. Use the signed multiplier $F=\mathrm{sgn}(b)(H(s)-H(t))_+$. The flux $mFX$ vanishes where a tail meets the middle region. Extension by zero gives the weak product rule even for critical thresholds, by the Lipschitz chain rule. On both tails $XF=s\sqrt{1-s^2}\,X\ell$. Thus $E_m[Fg]=E_m[XF]$, with both integrands zero in the middle. Consequently
$$
 E_m[\mathbf1_{s>t}R]=E_m(H(s)-H(t))_+.
$$
Keep the signs until the two contributions have been combined. Use $s^2\le2H(s)$ and bound the uncharged part of $H$ by $H(t)$. The fields need no agreement across the middle.

CHECKED nonempty example. On the circle let $u=\cos\theta,\ m\propto e^{-2050u^2},\ b=u/2,\ v^2=m(1+b),\ w^2=m(1-b)$ with $m$ normalized. Both densities integrate to one by symmetry. Take $t=1/50,\epsilon=1/4,\ f=(1+150(1-u^2))^{-1}$ and $X=-f\sin\theta\,\partial_\theta$. Differentiating gives
$$
 g=fu[1+(4100-300f)(1-u^2)],\qquad
 X\ell=\frac{f(1-u^2)}{2(1-u^2/4)}\le1/225 .
$$
For $a=|u|\ge1/25$, $3800a\ge152$, so $a[1+3800(1-a^2)]\ge1+150(1-a^2)$ by factoring $1-a$. Thus the drift condition holds, and $1/225< t/4$ gives the second condition. The test works even though the maximum of $s$ is $1/2$.

CHECKED reduction to conditional expectations. Suppose the amplitudes have positive integral representations $v(z)=\int W_v(z,\xi)d\xi$ and $w(z)=\int W_w(z,\eta)d\eta$ with smooth weights on compact product manifolds without boundary, using fixed volume measures. The base field $X$ depends only on $z$. Choose an arbitrary smooth fibre field $Y_v$, and put
$$
 A_v=X\log W_v+Y_v\log W_v+\operatorname{div}_\xi Y_v.
$$
Use the analogous $A_w$. Under any coupling of the normalized conditional weights at fixed $z$, the means are $X\log v$ and $X\log w$. The fibre divergence integrates to zero. Thus
$$
 X\ell=E[A_v-A_w\mid z],\qquad
 g=-\operatorname{div}X-E[(1+b)A_v+(1-b)A_w\mid z].
$$
Substitute the samples for their means **before** the positive part in the error estimate. Conditional Jensen gives a sufficient upper bound because the expression inside is affine in the two scores. Common fluctuations can be cancelled by coupling the fillings of the two slabs and choosing fibre fields. The boundary likelihood $b$ is still needed. Uncontrolled independent samples may make this bound much worse.

CHECKED test on a product of compact Lie groups with a bi-invariant metric. Write $p,q$ for the gradients of $\log v,\log w$ in a common left trivialization, with componentwise Lie bracket. Put $h=[p,q]$, $C=\|h\|^2$. **The field $h$ fails.** Invariance of the metric gives $\langle p,h\rangle=\langle q,h\rangle=0$, so it cannot change the likelihood. For the double bracket $X=[p+q,h]$, the same calculation gives
$$
 X\log v=C,\qquad X\log w=-C,\qquad X\ell=2C,\qquad
 g=-\operatorname{div}X-2bC .
$$
For example $\langle p,[p+q,h]\rangle=\langle[p,p+q],h\rangle$. Combine the two terms of $R$ before estimating. For a smooth scalar multiplier $\alpha$ and the field $\alpha X$ the exact result on the tails is
$$
 R_\alpha=(H(s)-H(t))(1+\operatorname{sgn}(b)\operatorname{div}(\alpha X))
            +2\alpha s\sqrt{1-t^2}\, C .
$$
The derivative of $\alpha$ is part of this divergence. The bracket vanishes in an abelian Lie algebra. In the imaginary unit quaternions $p=i,q=j$ instead give $C=4$ and $X=4(i-j)$. Thus group dependence is explicit, although the divergence still has to pay for the positive term when $\alpha>0$.

CHECKED failure of two shortcuts. If $v,w$ each depend only on individual half traces, their gradients in each SU(2) factor are collinear and $X$ vanishes. Also $[p,q]=[p,p+q]$ makes $X$ at least quadratic in $p+q$. At any critical point of $vw$ both $X$ and its first derivative vanish. If such a point is in a tail, a smooth multiplier cannot make the pointwise drift test hold there. The integrated error test allows such points.

## Limits

CHECKED. A field tangent to the likelihood levels has $X\ell=0$. Then the integrated identity forces zero tail excess if the pointwise drift condition holds. In particular, along a pure gauge orbit the drift cannot work for a nonempty open tail of a gauge-invariant likelihood. An unrestricted solution of a divergence equation can merely repackage the unknown loss. The test is useful when both terms of $R$ admit estimates from other data. It does not require the curvature hypotheses of [paired-flux](paired-flux.md).

## Tried on

- Yang–Mills (2026-12-26) · CHECKED reduction, open estimate. In one rectangle with an even time length $D$, let $M=T^{D/2}$ be a smooth positive symmetric half-transfer kernel and $Z=\operatorname{Tr}M^2$. Use $v=M(x,y)M(x',y')/Z$, $w=M(x,y')M(x',y)/Z$ on the product of four slices. Then $\int vw=\operatorname{Tr}M^4/Z^2=P$. At $t=1/50,\epsilon=1/4$ an error expectation at most $1/10000$ gives $1-P\le2(1/4800+1/10000)<1/1501$ since $H(t)=t^2/(1+\sqrt{1-t^2})$. Apply this to all four rectangles at the same coupling. ARGUED. Test $R_\alpha$ using the pair of full boundary scores, which can be expressed through conditional plaquette derivatives. The first quantity to retain is the divergence of the double bracket, including derivatives of the conditional expectations. Reject the field if the positive part of $R_\alpha-s^2/4$ stays over budget across the admissible boxes. No bound for this term in the interacting theory has been established.
