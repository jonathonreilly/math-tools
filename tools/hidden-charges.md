---
name: Invisible boundary perturbations from balanced charges
does: Turn equal harmonic averages on a branching family into different scalar coefficients with identical boundary response.
use_when: Exact fluxes factor through common interface averages and cells shrink more slowly than the split charges.
kind: counterexample
field: Inverse conductivity
status: proved
checked: CHECKED by Codex for scaling, product-test cancellation, nonzero source and flux identity. The existence proof for the full geometric block was not replayed.
source: https://github.com/openai/math/blob/25d68c071b/preprints/Nonuniqueness-for-Bounded-Measurable-Scalar-Conductivities-in-Three-Dimensions-September-23-2026/paper.pdf §4, branching block and §5.2–5.4, sources and boundary transformation
found: 2026-12-22
---

## Statement

**PROVED · Reduction isolated from the construction.** In the ball $\Omega=B(0,3)\subset\mathbb R^3$ let $0<c\le\gamma\le C$ be a real measurable scalar conductivity. Assume a binary tree of interior cells with compact root closure, separated sibling closures, children inside their parents and diameters bounded by $D s^j$ at depth $j$, $1/2<s<1$. Each closed cell supports a probability trace measure $\mu_\nu$ with continuous $H^1$ averaging $m_\nu$ preserving essential bounds (bounded densities on Lipschitz surfaces suffice). Assume for every $p_0+p_-+p_+=0$ a bounded $H^1_0$ potential supported in the closed cell with
\[
 \int\gamma\nabla W_{\nu,p}\cdot\nabla\psi
 =p_0m_\nu(\psi)+p_-m_{\nu-}(\psi)+p_+m_{\nu+}(\psi)
 \quad(\psi\in H^1),
\quad \|W_{\nu,p}\|_\infty\le K s^{-j}|p|,\quad
 \|\nabla W_{\nu,p}\|_2^2\le K s^{-j}|p|^2.
\]
Then there is nonzero bounded $w\in H^1_0$ supported in the root such that $(1+\delta w)^2\gamma$ has exactly the same weak Dirichlet-to-Neumann map whenever $0<|\delta|\,\|w\|_\infty<1/2$.

## Why it works

**PROVED** The paper constructs a block with three torus boundaries and constant flux densities for componentwise constant voltages. Constants give one null direction, leaving two independent responses. It uses [mode termination](mode-termination.md) and [scalarization](scalar-cauchy.md), then repeats the block at $s=0.57$. Normalizing the parent voltage to zero and extending by constants into children gives the source test. In three dimensions energy scales as length for fixed voltage, so multiplying voltage by $s^{-j}$ preserves flux and gives the stated costs.

**CHECKED** Every harmonic $u$ has common average $u_*$ since the three averages annihilate every zero-sum vector. Start with root charges $(0,1,-1)$, then split each incoming $q$ with $(-q,q/2,q/2)$. Sum the potentials. At depth $j\ge1$ there are $2^j$ disjoint cells and $|q|=2^{1-j}$, so both the sup norm and squared gradient norm of each level sum are $O((2s)^{-j})$. Both series of norms converge. In the partial sum only terminal charges remain. Testing with a smooth function one on the first left cell and zero on the right gives one, hence the limit $w$ is nonzero.

For bounded harmonic $u$ test the terminal charges on $(u-u_*)\phi$. Subtract a separate constant from $\phi$ in each average. Total absolute charge two leaves error at most $4\|u\|_\infty D s^j\|\nabla\phi\|_\infty$. Thus for $\rho=1+\delta w$, $\int\gamma\nabla\rho\cdot\nabla((u-u_*)\phi)=0$. Set $\tilde u=u_*+(u-u_*)/\rho$. Its flux
$\rho\gamma\nabla u-(u-u_*)\gamma\nabla\rho$ is divergence-free by subtracting that identity from the equation tested on $\rho\phi$. Near the outer boundary the fluxes coincide. Use collar-supported extensions of the second boundary datum, then density from smooth first data.

## Limits

At $2s\le1$ the displayed summability proof fails. Approximate averages leave an error that need not vanish. The source need not have a classical trace on the limiting set. The hard hypothesis is a common coefficient for every cell and every zero-sum charge.

## Tried on

- **ARGUED · Yang–Mills (2026-12-22).** No direct gap bound. As a falsifier for a proposed boundary reconstruction, try to find an omitted mode with equal conditional averages on every retained mark but nonzero weight in the doubled trace. A proven separating family on the relevant sector would kill this analogy.
- **ARGUED · Calderón uniqueness at intermediate regularity (2026-12-22), open.** Test whether the replicated block has the required Sobolev or continuity norm. The source only supplies measurable ellipticity.
