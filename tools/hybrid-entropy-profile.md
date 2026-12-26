---
name: A mean-dependent profile for binary noise
does: Obtain sharp soft binary information contraction by inducting on a maximum of two production bounds.
use_when: A sharp scalar rate fails to close a local inequality when child means differ.
kind: decay-and-gaps
field: Analysis of Boolean functions
status: proved
checked: CHECKED by Codex by hand for the split, pooling, integration and small-signal limit. Scalar curvature estimates not replayed.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Sharp-binary-information-contraction-on-the-discrete-cube-September-24-2026/main.pdf §§1, 4–8, especially §7 joining and §8 integration
found: 2026-12-22
---

## Statement

**PROVED.** On a finite uniform sign cube let $T_\rho$ average over independent flips of probability $(1-\rho)/2$, $|\rho|\le1$. Write $H(x)$ for sign entropy in nats, $L=\log2$, $\psi=L-H$, $I(g)=H(Eg)-E H(g)$. For $g$ valued in $[-1,1]$,
$$I(T_\rho g)\le\psi(|\rho|\psi^{-1}(I(g)))$$
using the nonnegative inverse. A scaled coordinate attains equality.

The reusable local inequality is stronger. Set $F(\psi(r))=r\,\operatorname{atanh}r$ for $0\le r<1$, $S(t)=F(t)-2t$ for $0\le t<L$ and zero for negative $t$. For $|m|<1$, $0\le I<H(m)$ put
$$B_m(I)=2I+(1-m^2)S\left(L-\frac{H(m)-I}{1-m^2}\right),\quad P_m(I)=\max\{F(I),B_m(I)\}.$$
For any coupled biases $A,B$ with positive expected entropies, put $a=EA,b=EB,m=(a+b)/2,e=E[H(A)+H(B)]/2$. With $c$ from [binary joining](entropy-joining.md),
$$P_m(H(m)-e)\le E c(A,B)+\tfrac12(P_a(I(A))+P_b(I(B))).$$

## Why it works

**PROVED.** Pool the nonlinear surplus by convex perspective. The average child variance coefficient is $1-m^2-(a-b)^2/4$. Minimize only the edge cost at the pooled entropy. On the interior point the one-bit bound is $c\ge(1-m^2) F(J/(1-m^2))$ with $J$ the entropy of the mean minus the mean entropy of the two points. For the $B$ branch the remaining demand shrinks at least proportionally on adding either equal corner. The derivative test uses $h^2 F''(L-h)\le 4L^2/3$ and $2-4L^2>0$. For the $F$ branch child convexity leaves $F(I)-F((I(A)+I(B))/2)$. This branch is needed only below $L/2$. Moving the reflected optimizer toward one common corner increases demand at fixed cost. On that boundary §6 proves the increment divided by retained mass increases with retention. Use the original child entropies throughout.

**CHECKED.** With $N=\sum_i(I-\mathrm{flip}_i)/2$ (here $I$ denotes the identity), $E[(\operatorname{atanh}g)Ng]$ splits into the two average face terms plus exactly $Ec$. Induct from constants. For $g_t=T_{\exp(-t)}g$ the negative time derivative of information equals this production, hence $r=\psi^{-1}(I(g_t))$ satisfies $r'\le-r$ where positive. Start at positive time and take the continuous boundary limit. Negating the input handles negative correlation.

## Limits

The product law supplies fair splitting at every dimension. CITED in §1, the scalar profile alone fails for general joins. The scalar thinning and curvature proofs have not been independently verified here.

## Tried on

- Yang–Mills (2026-12-22) · CHECKED, the immediate small-signal shortcut fails. For centered bounded $f$, $I(\epsilon f)=\epsilon^2 E f^2/2+O(\epsilon^4)$. The proposed analogue on a physical time step with $|\rho|<1$ would already require the desired $L^2$ contraction. Seek a genuinely local inequality before any global entropy claim.
- ARGUED (2026-12-22) · Untested. In the multi-output information problem try a covariance-dependent perspective. Test closure on a single split with unequal child means first.
