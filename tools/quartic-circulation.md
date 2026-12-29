---
name: Quartic circulation certificate for fractional triangles
does: Turn a lower bound on triangle multiplicities into an exact nonnegative edge cover by triangles.
use_when: Dual costs are nonpositive on directed triangles and the all-ones edge vector is balanced.
kind: local-to-global
field: Fractional graph decompositions
status: proved
checked: Codex checked the tangent direction and both scalar inequalities by hand, and separated the digraph extension.
source: https://doi.org/10.5281/zenodo.25654564 pp. 1–4, scalar lemma, optimizing circulation and degree estimate
found: 2026-12-26
---

## Statement

PROVED. In a simple tripartite graph with $n\ge1$ vertices in each part, assume every vertex $v$ has the same degree $D_v$ into both other parts and $D_v\ge3n/4$. There are nonnegative triangle weights summing to one on each edge.

CHECKED by hand as an extension. It suffices to have a finite simple loopless digraph with equal in/out degrees $D_v$ and a family of distinct directed triangles such that each arc $uv$ lies in at least $\tfrac23\max(D_u,D_v)$ of them. Orient the tripartite case cyclically and use $k_{uv}\ge D_u+D_v-n$.

## Why it works

By finite cone duality it suffices that $\sum c_e\le0$ whenever $\sum_{e\in T}c_e\le0$ for all triangles. Maximize $c\cdot x-\sum_v d_v^4/4$ over nonnegative circulations, where $d_v$ is the outgoing flow. Coercivity follows since some $d_v$ dominates the average. Set
$$w_T=\frac{3\sum_{uv\in T}x_{uv}(d_u^2+d_v^2)}{2\sum_{v\in T}d_v^3},\quad L_e=\sum_{T\ni e}w_T,\quad K_v=\sum_{T\ni v}w_T,$$
taking $0/0=0$. The direction $2-L$ is balanced.

CHECKED. At $x_{uv}=0$, set $a=d_v,b=d_u$. If both vanish $L_{uv}=0$. Otherwise take $\alpha^3+3a^2\alpha=2(a^3+b^3)$ with $\alpha>0$, and similarly $\beta$ for $b$. At $t=d_z$ the difference $2(a^3+b^3+t^3)-3\alpha(a^2+t^2)=(t-\alpha)^2(2t+\alpha)$ bounds $w_{uvz}\le x_{vz}/\alpha+x_{zu}/\beta$. For increasing $A(p)=2p^3/(1+3p^2)$, $p=a/\alpha,q=b/\beta$ satisfy $A(p)+A(q)=1$. Since $p<2$ and $A(p)+A(2-p)-1$ has numerator $3(p-1)^4$ over the common denominator, $p+q\le2$. Thus $L_{uv}\le2$ and the direction is feasible for small positive steps.

Now $\sum d_v^3K_v=\tfrac32\sum k_{uv}x_{uv}(d_u^2+d_v^2)\ge2\sum D_v d_v^3$ by both flow balances. The denominator has cancelled precisely against the derivative. The directional derivative is at least $2\sum c_e$ and at most zero.

## Limits

The constructed $w_T$ certify a direction, not the desired decomposition. For $n=4q$, complete opposite halves and $(q-1)$-regular corresponding halves give degrees $3q-1$. Each triangle needs a corresponding-half edge, but fewer than a third of edges qualify. The integral transfer with slack is CITED.

## Tried on

- Daykin–Häggkvist Latin square completion (2026-12-26) — PROVED fractional endpoint after deleting prescribed triangles. Integral rounding at equality remains a separate obstacle.
- Yang–Mills (2026-12-26) — ARGUED, low priority. Try the tangent construction on a nonnegative flux incidence problem only after checking local balance and triangle multiplicity. A bare hypercubic lattice is bipartite and fails immediately. Even balanced scalar loads do not control signed recoupling amplitudes.
