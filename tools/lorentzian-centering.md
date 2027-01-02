---
name: Barycentric centering of a Lorentzian stress
does: Use boundary degree to remove the one positive direction of an indefinite stress and force rigidity.
use_when: The stress varies with a center and its row sums reproduce that center by convex weights.
kind: rigidity
field: Convex geometry
status: proved
checked: Codex checked the boundary degree and zero-energy implication under the stated stress assumptions.
source: https://arxiv.org/pdf/2612.37511v1 pp. 3–6, (M1)–(M7), §§2.3–2.4
found: 2026-12-31
---

## Statement

PROVED argument abstracted from the paper. Let full-dimensional combinatorially matched $d$-polytopes ($d\ge2$) have corresponding vertices $p_i,q_i$ in $\mathbb R^d$, with zero inside both. Put $y_i=a_iq_i$, $a_i>0$. Use row matrices $P,Y$. For every interior $t$ of the first polytope assume a real symmetric $M(t)$ with one positive eigenvalue, kernel the column space of $P-\mathbf1 t^\top$, and $\alpha=M\mathbf1$ extending continuously to nonnegative weights of sum one and barycenter $t$. Then some interior $t$ satisfies $\alpha^\top Y=0$. If also $\mathrm{tr}(P^\top MP)\le\mathrm{tr}(Y^\top MY)$ throughout the interior, that center is zero and $Y=PA$ for a matrix $A$.

## Why it works

CHECKED. On any boundary face, a supporting functional forces all active weights onto that face. The map $\sum\alpha_i q_i$ respects faces and is homotopic there to the homeomorphism matching barycentric subdivisions. Rescaling to $y_i$ keeps it in the positive half-space of each corresponding supporting normal, so degree stays $\pm1$. This gives the zero. Since $\mathbf1^\top M\mathbf1=1$, its $M$-orthogonal complement is negative semidefinite with radical $\ker M$. Thus $\|t\|^2=E(P)\le E(Y)\le0$ for $E(X)=\mathrm{tr}(X^\top MX)$. Each column of $Y$ lies in the radical.

## Limits

CITED input in the application includes the Izmestiev signature and kernel. I did not check that construction. Equal vertex norms and increased adjacent inner products suffice for the energy comparison when off-diagonal entries are positive on edges and zero elsewhere. Orthogonality of the resulting map needs additional spanning information.

## Tried on

- Yang–Mills (2026-12-31). ARGUED, no current use. A stress with multiple positive directions already defeats the argument. No such one-direction stress for Wilson data is supplied.
