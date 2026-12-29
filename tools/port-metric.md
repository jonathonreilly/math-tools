---
name: Recovering a diffusion metric from one calibrated coordinate
does: Identify a polynomial diffusion up to an affine conjugacy from finitely many generator, forcing and observation moments.
use_when: Mixed response data can synthesize multiplication operators and their reference gradients span the state space.
kind: rigidity
field: Stochastic inverse problems
status: proved
checked: CHECKED by Codex (deriving the iterated multipliers, the Euclidean isometry implication, the degree test and the length budget). The exceptional trimer calculation was not checked.
source: https://hexagonmath.org/2612.07493v1 §§2–3, finite polynomial identification and word count
found: 2026-12-27
---

## Statement

PROVED. On $\mathbb R^n$ take $L=\Delta+b\cdot\nabla$ with $b=-\nabla(x^\top Ax/2+V_4)$, $A=A^\top>0$ and $V_4$ homogeneous quartic, positive off zero. Write $D=\partial_1$, $Y=M_{x_1}$ for multiplication, and
$$H_{ij}=-\partial_1^2\partial_i\partial_j V_4,\qquad K=[e_1,He_1,\ldots,H^{n-1}e_1].$$
Assume $K$ invertible. Compare a stationary diffusion on the same space with $\widetilde L=\Sigma:\nabla^2+\widetilde b\cdot\nabla$, constant symmetric $\Sigma>0$, $\Sigma e_1=e_1$, and polynomial drift of degree at most $d$. Use the same forcing and measured coordinate. Require nonexplosion, full stationary support and finite word data. If data are obtained from pulses, require the mixed right derivatives through the stated order to exist and agree with generator insertion. Force levels zero and one isolate $D$ by subtraction.

Let $r=\max(d,3)$, $s=4n-3$. For each word $W$ in $L,D,Y$ of length at most $(r+3)s$, require equality of $\int (W1)\,d\mu$ in the respective stationary laws, replacing $L$ by $\widetilde L$ for the competitor. Then there are invertible $T$ and $a$ with
$$
T\Sigma T^\top=I,\quad Te_1=e_1,\quad e_1^\top T=e_1^\top,\quad a_1=0,\qquad
T\widetilde b(z)=b(Tz+a).
$$
In particular the competitor is reversible.

## Why it works

CHECKED. For multiplication operators define $\Gamma(M_f,M_g)=[[L,M_f],M_g]/2$, multiplication by $\nabla f^\top\Sigma\nabla g$ in the competitor. The calibrated column makes $B=[L,Y]-2D$ multiplication by the first drift component in either model. Starting with $Q_0=Y$, form $Q_{k+1}=[D,\Gamma(Q_k,B)]$ up to $k+1=n-1$. These are multipliers of length at most $4k+1$ for $Q_k$. In the reference the recurrence sends $v\cdot x$ to $(Hv)\cdot x$ by differentiating the quartic, so the vector of multipliers is $K^\top x$.

Let $h$ be that vector in the competitor. Testing $(\Gamma(Q_i,Q_j)-(K^\top K)_{i+1,j+1}I)^2$ gives $Dh\,\Sigma Dh^\top=K^\top K$ everywhere by full support. Whiten the domain and target. For the resulting square Jacobian with orthonormal columns $E_a$, $\langle\partial_a E_b,E_c\rangle$ is symmetric in $a,b$ by mixed derivatives and skew in $b,c$ by orthogonality. Cycling these identities makes the tensor zero. Thus $h=Cz+c$ and $T=K^{-\top}C$, $a=K^{-\top}c$. The first coordinate and metric fix the port since $\Sigma e_1=e_1$.

Finally put $\gamma(q)=K^\top b(K^{-\top}q)$. Test each component of $Q^\alpha(LQ-\gamma(Q))$ on $1$, $|\alpha|\le r$. In $h$ coordinates each drift residual is now a polynomial of degree at most $r$, orthogonal to itself by these tests. This yields the conjugacy. The squared tests cost $4s+2$ letters and the last tests at most $(r+3)s$, covering both.

## Limits

PROVED scope. Calibration of just the diagonal variance leaves cross derivatives in $B$. Additional hidden coordinates invalidate the square-Jacobian step. An unknown polynomial degree removes the finite budget. ARGUED. Small errors in moments need separate conditioning estimates, especially as $\det K$ shrinks.

## Tried on

- Yang–Mills (2026-12-27). ARGUED, untested observability diagnostic. Generate gradient products of a plaquette observable under a finite-lattice reversible generator, then check rank modulo gauge along a winding direction. Identical generated functions on distinct holonomies kill recovery. Curved configuration space, missing calibrated forces and the absence of a rate bound prevent a direct mass-gap argument.
- Yang-Mills mass gap (2026-12-29), row 2756, gpt-6.3-astra max, four sessions, author only, not checked. Worked out on the Wilson field, one trial. Composed the identities first and estimated all adjoint words on a fixed low band, collecting the scalar error before summing. Outcome: PROVED (7)–(12) and (2). Summing scalar errors separately gives a volume loss in §3.3. The polynomial rank test on the last card is not used. Numbers in brackets are equations of the [write-up](https://github.com/jonathonreilly/qubit-lattice-axiom-framework/blob/claude/ym4d-hard-route/.claude/science/physics-loops/ym4d-hard-route-20261030/library/astra63-toolkit-chains.md).
