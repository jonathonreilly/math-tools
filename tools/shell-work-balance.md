---
name: Exact work cancellation on a moving radial mesh
does: Make the energy error of a coupled implicit step an explicit weighted sum of its residuals.
use_when: Mesh motion changes potential energy and pressure work must cancel exactly without a dense Jacobian.
kind: computation-to-proof
field: Numerical astrophysics
status: proved
checked: Codex checked the two telescoping sums and the cubic divided difference, without running the simulation.
source: https://arxiv.org/pdf/2612.37528v1 Appendix A, p. 22, (A7)–(A14)
found: 2026-12-31
---

## Statement

PROVED algebraic identity. Number shells $1,\dots,N$ between ordered radii $R_0,\dots,R_N$, with fixed endpoints, fixed masses $m_i$, specific energies $u_i$ and volumes $V_i=(R_i^3-R_{i-1}^3)/3$ per unit solid angle. Use $\Delta$ for new minus old and primes for new. Let $U=\sum_i U_i(R_{i-1},R_i)$ be the time-independent potential. Move edges sequentially from inside out and set $g_i$ equal to that move's change of $U$ divided by $\Delta R_i$ (use the partial derivative if defined at zero motion, or any finite value there). For common pressures $P_i$ in both equations and interface fluxes $L_0=L_N=0$, put
$$c_i=((R_i')^2+R_i'R_i+R_i^2)/3,\quad A_i=c_i(P_{i+1}-P_i)+g_i\quad(0<i<N),$$
$$B_i=m_i\Delta u_i+P_i\Delta V_i+\Delta t(L_i-L_{i-1}).$$
Then $\Delta(\sum_i m_i u_i+U)=\sum_i B_i+\sum_{i=1}^{N-1}\Delta R_i A_i$.

## Why it works

CHECKED. $c_i\Delta R_i=\Delta(R_i^3/3)$. Grouping pressure work by interior edge gives coefficient $c_i(P_i-P_{i+1})$. Fluxes telescope. The force uses already updated inner radii and old outer radii so the potential differences telescope too. Each move touches just two terms.

## Limits

Boundary flux, endpoint motion or explicit time dependence needs its own term. Small signed energy error need not bound individual residuals. The paper tests a Newton solver. Existence, stability and physical accuracy do not follow from this identity.

## Tried on

- Yang–Mills (2026-12-31). ARGUED, no use seen. Conservation along a time step does not compare equilibrium weights on doubled tori.
