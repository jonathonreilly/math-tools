---
name: Paying for transport scales with dual slack
does: Replace two transport potentials by one function with a gradient controlled by its local negative penalty.
use_when: Dyadic estimates at a critical exponent accumulate a logarithm after discarding the dual deficit.
kind: multiscale
field: Optimal transport
status: proved
checked: CHECKED by Codex for the envelope gradients, penalty sign and scale absorption
source: https://hexagonmath.org/2612.08347v1 · §§2–3, two-potential construction and critical estimates
found: 2026-12-26
---

## Statement

PROVED. Let α,β be finite equal-mass nonnegative measures on a compact $S\subset\mathbb R^d$, $p>1$, with transport cost T for $|x-y|^p$. Use continuous optimal dual potentials with $\phi(x)-\psi(y)\le|x-y|^p$ and objective $\alpha\phi-\beta\psi$. Fix $B>2^{p-1}$. Define
$$L(z)=\sup_{x\in S}(\phi(x)-B|x-z|^p),\quad U(z)=\inf_{y\in S}(\psi(y)+B|y-z|^p).$$
Then $h=(U-L)^{1/p}$ is Lipschitz, $f=(U+L)/2$ is locally Lipschitz, $|\nabla f|\le C h^{p-1}$ almost everywhere, with constants depending only on p,B, and
$$T\le\int f\,d(\alpha-\beta)-\tfrac12\int h^p\,d(\alpha+\beta).$$

## Why it works

CHECKED. Each candidate gap is at least $(B-2^{p-1})(|x-z|^p+|y-z|^p)$. Its pth root has uniformly bounded slope, including across zeros by continuity. Taking the infimum preserves it. Optimizers are within $Ch$ of z, giving the gradient bound. On S use $\phi\le L$ and $U\le\psi$ separately.

For a bounded unit-ball kernel rescaled by $R^{-d}$, increments bounded by $CR h^{p-1}$ times the kernel average of $\alpha+\beta$ at $R\le c h(z)$ sum in integral to at most $C'c\int h^p\,d(\alpha+\beta)$. Exchange integrals, compare h on each ball and sum the geometric series before absorbing.

## Limits

Do not independently estimate each scale of the signed term. B at equality loses coercivity. I did not check the universal matching constants or the full limit in law.

## Tried on

- Yang–Mills (2026-12-26) · ARGUED. Worth testing on two adjacent coarse boundary laws after gauge quotient. The required output is a coupling estimate for the gluing observable with its dual penalty retained. Kill if the cost comparison to that observable grows with the number of links or also closes for free photons. Untested.
