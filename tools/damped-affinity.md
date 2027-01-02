---
name: Damped covariance bound for row affinity
does: Bound the doubled-period trace loss by differences of posterior covariances with a discount for common posterior variance.
use_when: Rows of a squared amplitude are mixtures of translated Gaussians with common first moment and large common variance.
kind: decay-and-gaps
field: Gaussian observations and transfer operators
status: conditional
checked: Heat derivatives, Wilson factorization and a Gaussian scale test by Codex (hand check)
source: https://hexagonmath.org/2612.09512v1 §§6–7 for motivation only. New derivation using LIBRARY gaussian-half-step.md and heat-score-purity.md
found: 2026-12-29
---

## Statement

CHECKED by hand, conditional transfer derived here. The cited paper motivates removing affine information. It does not state this inequality. Let $x\sim m$ index measurable probability laws $\pi_x$ supported in a common finite ball in $\mathbb R^d$, with the same mean. Let $p_x$ be the law density of $S+G$ for $S\sim\pi_x$ and independent standard Gaussian $G$. Define
$$R=\mathbb E_{x,x'}\left(\int\sqrt{p_xp_{x'}}\right)^2$$
with independent indices and Lebesgue measure. For $0\le t\le1$ use $y\sim N(0,tI)$, expectation $E_t$ (a point mass at zero for $t=0$). Tilt each prior by
$$e^{s\cdot y-t|s|^2/2},$$
writing $L_x$ for its normalizing integral and $m_x,C_x$ for its normalized mean and covariance. Use the **same** $y$ for both laws. For a fixed pair put
$$A=\sqrt{L_xL_{x'}},\quad F=E_t A,\quad \delta=m_x-m_{x'},\quad Q=C_x+C_{x'},\quad H=C_x-C_{x'}.$$
For any continuous nonnegative $\lambda(t)$ fixed for this pair, put
$$w(t)=\int_t^1\exp\left(-\int_t^u\lambda(v)\,dv\right)du,$$
$$B(x,x')=\int_0^1 w(t) F(t) E_t\left[A\left(\|H\|_F^2+
 [\lambda(t)|\delta|^2-\delta^TQ\delta]_+\right)\right]dt.$$
Then $1-R\le\mathbb E B/4$. Only the scalar direction $\delta$ matters for the penalty. This needs no pointwise positive lower bound on the smallest eigenvalue. With $\lambda=0$ the penalty vanishes and $w=1-t$.

## Why it works

CHECKED. Under Gaussian integration the differentiation operator is $\mathcal D=\partial_t+\Delta_y/2$. It kills $L_x$ and $L_xm_x$. Hence $\nabla\log L_x=m_x$, $\nabla m_x=C_x$, $\mathcal Dm_x=-C_xm_x$. With $b=(m_x+m_{x'})/2$,
$$\nabla A=Ab,\qquad \mathcal D A=-A|\delta|^2/8,\qquad
(\mathcal D+b\cdot\nabla)\delta=-Q\delta/2.$$
The last equality follows by subtracting the mean equations. Write $g=E_t A|\delta|^2$. Product differentiation now gives
$$F'=-g/8,\quad g'=E_t A(\|H\|_F^2-\delta^TQ\delta-|\delta|^4/8).$$
Bounded support gives exponential-in-$|y|$ domination of the differentiated integrands, including the right limit at zero. In $(Fg)'$ discard $-g^2/8$ and the negative fourth-power term. Move $\lambda Fg$ to the left and pay the positive part on the right. The common mean gives $g(0)=0$. Solve the scalar differential inequality and integrate once more using $-(F^2)'=Fg/4$. Finally $F(0)=1$ and $F(1)$ is the desired affinity.

CHECKED scale test. For two centered scalar Gaussian priors of variances $a=21b/20$ and $b\ge2$, direct Gaussian integration gives $F^2=2\sqrt{rs}/(r+s)$, $r=1+at,s=1+bt$, $H=(a-b)/(rs)$ and $Q=a/r+b/s$. These unbounded priors also satisfy the derivative identities by the explicit formulas. With $\lambda=2b/s\le Q$, $w=(1-t)s/(1+b)$ and
$$B\le\frac{(a-b)^2}{1+b}\int_0^1(1+bt)^{-3}dt\le1/800.$$
With $\lambda=0$, restrict to $t\le1/b$ where $F^2\ge2/5$, $1-t\ge1/2$, $|H|\ge b/120$. Then $B\ge b/72000$. Only the undamped sufficient bound diverges. The actual defect is bounded by one.

## Limits

A large common variance is useful only along the posterior mean difference. A chosen damping rate can cost more in the penalty than it saves. The Frobenius norm sums all entries, including distant pairs. Affinity.lean checks the coordinate drift cancellations and the final arithmetic. The analytic derivation has no Lean replay. The Gaussian example tests scale dependence only.

## Tried on

- Yang–Mills (2026-12-29), CHECKED finite reduction, ARGUED open estimate. In each short periodic rectangle expose a Gaussian half step opposite another cut. The conditional law is $S+G$ with $S=\sqrt\beta(U+V)$ for two endpoint link vectors tilted together by $e^{\beta U\cdot V}$. Gauge symmetry gives the common zero mean. Squaring affinity and averaging gives the exact ratio $Z_{\rm long}/Z_{\rm short}^2$. The sufficient budget is $\mathbb E B\le4/1501$ per rectangle. Test the cost restricted to one time interval or just the diagonal link blocks of $H$. Exceeding the budget kills that choice of $\lambda$. The same reduction applies to U(1). See the batch [Wilson calculation](../work/2026-12-27/b07/Wilson.md) for all normalizations, both parities and the open bound.
