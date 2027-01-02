---
name: Averaging twisted right inverses on a circle
does: Extract the fast-decaying subspace from a family of factorizations even if the rotating multipliers cannot be inverted.
use_when: An operator intertwines a one-sided semigroup with a scalar phase and a finite-dimensional cokernel obstructs a resolvent.
kind: decay-and-gaps
field: Operator theory
status: proved
checked: CHECKED by hand the commutations, Fourier averages and vanishing on fast vectors.
source: https://arxiv.org/pdf/2612.36771v1 §5 pp. 20–22 Theorem 5.3 equations (5.2)–(5.4)
found: 2026-12-29
---

## Statement

PROVED in a Hardy-space proof. CHECKED abstraction. Let $T$ be bounded on a complex Banach space, $V_t$ a strongly continuous semigroup of bounded operators, $TV_t=e^{it}V_tT$, $U=V_{2\pi}$. Suppose $0<|\lambda|=r<1$ and $\lambda-T$ is injective with closed finite-codimensional range. Choose a nonzero polynomial $Q$ annihilating $U$ on the cokernel. Write $B=UQ(U)$. There is a bounded $Z$ commuting with $T,U$ satisfying
$$ZX\subseteq D_r=\{x:r^{-n}\|T^nx\|\to0\},\qquad Z|_{D_r}=B|_{D_r}.$$
Moreover $B-Z$ factors through $T$, i.e. $B-Z=TA$ for a bounded $A$.

## Why it works

CHECKED. Since $Q(U)$ lands in the range, define $R=(\lambda-T)^{-1}Q(U)$ there. Injectivity gives commutation with $T,U$. For $\lambda_t=e^{it}\lambda$ put $S_t=e^{-it}V_t R V_{2\pi-t}$. Then $S_t$ commutes with $T,U$ and $(\lambda_t-T)S_t=B$. No inverse of $V_t$ occurs. Take strong circle averages $Z=\langle\lambda_t S_t\rangle$, $A=-\langle S_t\rangle$. Positive powers of $\lambda_t$ average to zero so $T^nZ=\langle\lambda_t^{n+1}S_t\rangle$. Riemann–Lebesgue on each vector gives the decay. Expanding the same identity backwards gives $\|(Z-B)x\|\le r\sup_t\|S_t\|\,r^{-n}\|T^n x\|$.

## Limits

ARGUED. $B$ may vanish and $Z$ need not be a projection. For $Tf=f\circ\phi$ on $H^2$, $V_t$ analytic multipliers and nonconstant nonautomorphic $\phi$, the paper uses a separate invariant-subspace argument to force a contradiction. I did not reprove that rigidity input.

## Tried on

- Yang–Mills (2026-12-29) — ARGUED failed with positive self-adjoint transfer. Between eigenvalues $a,b>0$ the relation forces $(a-e^{it}b)(V_t)_{ab}=0$, incompatible on the positive diagonal with strong continuity at zero.
