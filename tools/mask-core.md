---
name: Gauge leaf pruning at fixed observation density
does: Replace smoothing by sparse exact reveals and remove forest observations without loss.
use_when: The conditional law is invariant under independent endpoint gauges on the observed time slice.
kind: multiscale
field: Gauge probability
status: proved
checked: 2511 W2–W5 checked truncation and examples
source: [Methods L91–119](https://github.com/jonathonreilly/qubit-lattice-axiom-framework/blob/claude/ym4d-hard-route/.claude/science/physics-loops/ym4d-hard-route-20261030/library/prior/openai-dec-methods-astra63.md#L91-L119), [check C77–82](https://github.com/jonathonreilly/qubit-lattice-axiom-framework/blob/claude/ym4d-hard-route/.claude/science/physics-loops/ym4d-hard-route-20261030/library/prior/openai-dec-methods-astra63-check.md#L77-L82)
found: 2026-12-19
---

## Statement

Let a finite graph have compact-group edge values $Y$ and remote data $X$ fixed by vertex gauges preserving their joint law. Add independent link noise of Haar density $h\ge1-p$, $0<p<1$, yielding $Z$. For an independent Bernoulli-$p$ edge mask $S$, $I(X;Z)\le E_S I(X;Y_{S^\circ})$, where $S^\circ$ is obtained by repeatedly removing degree-one vertices. On $n^3$ sites of degree at most six, masks containing a simple $k$-path cost at most $6n^3p(5p)^{k-1}I(X;Y)$.

## Why it works

Reveal selected links, use residual density $(h-1+p)/p$ there and fresh Haar elsewhere. Leaf gauge averaging makes each removed link independent Haar. Count nonbacktracking starts.

## Limits

Bridges joining cycles can survive. The bound truncates information, not the unlogged diagonal trace.

## Tried on

- Yang–Mills mass gap (2026-12-19): Worked for long paths. With $5p\le1/2$, $k=\lceil10\log_2 n\rceil$ and row information $O(|\beta|n^3)$ the loss is $O(|\beta|n^{-4})$. Failed for sparsity alone. A cell with $k'$ disjoint informative squares reveals a label with probability $1-(1-p^4)^{k'}$ approaching one.
