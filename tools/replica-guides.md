---
name: Replicated guides for additive pair inequalities
does: Lift a variance estimate for sums of two one-slot functions to a spectral gap for a product chain.
use_when: A pair move controls one marginal uniformly against additive nuisance terms but misses joint interactions.
kind: decay-and-gaps
field: Markov chains and approximate counting
status: proved
checked: CHECKED by Codex by projecting product components and recomputing the absorption constants
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/A-Fully-Polynomial-Randomized-Approximation-Scheme-for-Perfect-Matchings-in-General-Graphs-September-23-2026/main.pdf §7, product chain and replica gap, using §6 pair energy
found: 2026-12-22
---

## Statement

PROVED · In the paper's ladder there are $q=32L$ slots at each of $T+1$ tiers, with independent finite laws $\pi_t$, and $L\ge1$ integral. Each upper slot $x$ can update with any slot $y$ one tier lower by a reversible kernel on just that pair. Assume for every such pair and all functions $a,b$
$$
 \operatorname{Var}_{\pi_t}(a)\le 2L\,\mathcal E_{xy}(a(x)+b(y)),
 \qquad\mathcal E_P(f)=\tfrac12\mathbb E(f(X')-f(X))^2
$$
in stationarity. Refresh base slots exactly. With probability half hold, otherwise pick one of the $M=Tq^2+q$ updates uniformly. The gap is at least $3/(8M)$. This abstract version uses only the stated assumptions. For the same symmetric Metropolis proposal an equal-tier estimate with $L$ suffices when $\pi_{t-1}\ge\pi_t/2$, by comparing both endpoint capacities.

## Why it works

CHECKED · Reveal high tiers first. For the predecessors $U$ of $x$, write $h_x=\mathbb E[f|U,x]-\mathbb E[f|U]$, define $k_y$ analogously with this same $U$, and subtract both plus the common mean from $\mathbb E[f|U,x,y]$ to get $r_{xy}$. Jensen for the pair energy and $\mathcal E_P(r)\le2\|r\|_2^2$ give
$$
 \|h_x\|^2\le4L\,\mathcal E_{xy}(f)+8L\|r_{xy}\|^2.
$$
Expand into orthogonal product terms centered separately in every active coordinate. Exactly the terms with **last two active slots** $x,y$ survive in $r_{xy}$. Thus $\sum_{xy}\|r_{xy}\|^2\le\operatorname{Var}f$. Average over $q$ guides, sum the martingale variances and absorb $8L/q=1/4$. Base differences cost at most their refresh energies. This leaves $1/6$ on the pair sum and $4/3$ on the base sum before scan normalization.

## Limits

CHECKED · For a pure swap of identically distributed nonconstant slots, $a=b$ makes the energy zero. The hypothesis really needs **all** nuisance functions. Independence and the fixed order matter. The price is quadratic replication in the update count. I did not check all matching-specific congestion estimates.

## Tried on

- Yang–Mills (2026-12-22), ARGUED · Open for an auxiliary comparison. Use independent slabs as guides and test a proposed two-slab repair on identical additive observables. A pure swap fails immediately. A successful proof would still need a uniform comparison to the physical transfer form. An algorithmic mixing bound has no such implication by itself.
- Rapid mixing of parallel tempering, ARGUED · Test local-plus-swap proposals on the sum of two phase indicators before attempting full product control.
