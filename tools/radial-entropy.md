---
name: Radial entropy defect from a centered log square
does: Extract a strictly fourth-order penalty for damping a three-state likelihood even at linear criticality.
use_when: Symmetrized entropy adds under branching but misses a strict contraction at the second-moment threshold.
kind: decay-and-gaps
field: Information theory
status: proved
checked: CHECKED by Codex for the Euler integration, cancellation of normalizers and branch cross terms. The complete polynomial expansions were not independently recomputed.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/The-exact-reconstruction-threshold-for-the-three-state-symmetric-channel-September-25-2026/paper.pdf §3 entropy identity and radial inequality appendix
found: 2026-12-22
---

## Statement

PROVED. Let $m_i>0$ for $1\le i\le3$ with coordinate average $\langle m\rangle=1$. Put $v=m-1$, $x=\langle v^2\rangle/2$, $u=\log m-\langle\log m\rangle$, $I=\langle m\log m\rangle$, $J=\langle v\log m\rangle/2$, $B=\langle m u^2\rangle/2$. For $F=3I-2J+4B/5$ and $0<\lambda<1$,
$$F(m)-\lambda^{-2}F(1+\lambda v)\ge(1-\lambda^2)x^2/2.$$
In the uniform three-state model take symmetric likelihoods $m=3p$ at a fixed point for conditionally independent identically distributed branches with edge likelihoods $m_e=1+\lambda v$, and observed independent regular or Poisson count $D$ with mean $d=\lambda^{-2}$. Set $\alpha=E[D(D-1)]/d^2$. With $H$ the count-averaged divergence of joint branch observations from the product of their marginals given the count, one obtains
$$ (1-\lambda^2)E x^2/2+3H\le (8/5)\alpha(EJ)^2.$$

## Why it works

CHECKED. Centered logs add. Conditional on input $i$, the first two moments of the $i$th centered edge log are $2EJ_e,2EB_e$ by posterior tilt and symmetry. Thus $EJ=dEJ_e$, $EB=dEB_e+2\alpha(EJ)^2$. The normalizer costs $H$ in $EI=dEI_e-H$. Combine and use the radial bound.

PROVED radial method. Along $1+tv$ let $D_t=t\,d/dt$ and $f(t)=F(1+tv)$. The appendix proves $D_t(D_t-1)(D_t-2)f\ge12t^4x^2$. It rewrites centered logs by integrating the centered $v_i/(1+sv_i)$, clears the three-coordinate product at $t$, and obtains an affine numerator in $s$ over a positive product $P_s$. Check numerator endpoints before replacing $1/P_s$ by $2-P_s$. Reduce the remaining signs by the cubic equation of the three centered entries. CHECKED. For the integration, $Y=(D_t-2)f-t^4x^2$ vanishes to order at least three. First $(D_t-1)Y$ increases from zero, then $Y/t$ does. Hence $(f-t^4x^2/2)/t^2$ increases.

## Limits

The radial estimate is pointwise for positive three-coordinate messages only. The fixed-point inequality needs a separate lower bound on $H$ and upper bound on $EJ$ to contradict persistence. It is not a bound for arbitrary channel matrices.

## Tried on

- Yang–Mills (2026-12-22) · ARGUED · Open. Use the three slab matchings as a permutation-symmetric observation. First test if a physical blocking step acts radially on all posterior directions. A single noncollinear output disqualifies direct application. An artificial redraw channel supplies no physical contraction.
