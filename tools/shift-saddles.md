---
name: Lifting a saddle to branches of a finite-difference equation
does: Locate nearby multiplicative shift solutions and distinguish their first corrections from the stationary point.
use_when: A meromorphic weight has exact shift ratios and a smooth expansion inside chambers.
kind: local-to-global
field: Supersymmetric indices
status: conditional
checked: Codex checked the sign and shift term on quadratics and the local contraction bound. No large-rank or entropy claim replayed.
source: https://arxiv.org/pdf/2612.35637v1 §§2.3–2.6 (2.9)–(2.26), Appendix B.1.3–5 (B.28)–(B.35)
found: 2026-12-26
---

## Statement

PROVED local mechanism under the following sufficient regularity. In coordinates for the shift basis let $Z=\exp S$ in a fixed pole-free neighborhood, $S=\omega^{-2}A+\omega^{-1}B+C_\omega$ with $A,B$ holomorphic and $C_\omega$ uniformly holomorphic and bounded there as $\omega\to0$ on the chosen ray. Let $\nabla A(u_0)=0$ and $H=A''(u_0)$ be invertible. Fix integers $w_i$. The branch
$$S(u)-S(u-\omega e_i)=2\pi i w_i$$
has a locally unique solution near $u_0$ for small nonzero $\omega$, with
$$u=u_0+\omega H^{-1}(2\pi i w-\nabla B(u_0)+\tfrac12\operatorname{diag}H)+O(\omega^2).$$
The stationary branch $\nabla S=0$ omits both $w$ and the diagonal correction. The two leading singular powers of the action agree on both branches.

## Why it works

CHECKED. Multiply the residual by $\omega$. It becomes $\nabla A+\omega(\nabla B-\operatorname{diag} A''/2-2\pi i w)+O(\omega^2)$ in $C^1$ on a smaller ball. For this residual $F$, choose the ball so $\|I-H^{-1}F'\|\le1/2$ and $\|H^{-1}F(u_0)\|$ at most half its radius. Iterate $u-H^{-1}F(u)$. The displacement contributes only $O(1)$ to $S$ by stationarity of $A$. For $A=hu^2/2$ the difference quotient gives $h(u-\omega/2)$ exactly.

PROVED source specialization. Within chambers the anomaly cancellation removes the quadratic part of the log shift, leaving affine equations plus exponentially small terms. Precondition by the affine Jacobian. Count the weights meeting each coordinate divided by that node's dual Coxeter number, as in (B.34), to avoid paying the entire rank.

## Limits

ARGUED. The local version assumes more smoothness than a pointwise asymptotic series. Fixed branches only. On a pole wall the normal equation can instead set an exponentially small distance to the wall. Null Hessian directions can be selected entirely by remainders. The local argument proves neither dominance nor absence of cancellation in a sum.

## Tried on

- Yang–Mills mass gap (2026-12-26). ARGUED, no direct use. First exhibit a closed shift equation on a Wilson family and test its Hessian on commuting flat holonomies after gauge reduction. No such nondegenerate chamber or rank-uniform remainder is supplied for this target.
