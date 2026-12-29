---
name: Record scales turn averages into pointwise bounds
does: From a weak power bound, a product identity and cancellation on average, to the sharp power bound at every point.
use_when: A nonnegative quantity on a logarithmic scale is controlled only on average, and one wants it at every scale, or wants to argue at a scale where it is largest.
kind: multiscale
field: Number theory, continuous geometry
status: proved
checked: source: Lean proof with the three standard axioms, statements read here, not compiled here; independent checks listed at https://math.mit.edu/~drew/gln/ (4 of 8 passed, none failed, on 2026-12-29). The continuous version of the record lemma was proved by hand here.
source: https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/GaussianModel/Foundations/SlidingFunctions/Purity/Rankin.lean (exists_record, rankin)
found: 2026-12-29
---

## Statement

**Record lemma.** Let $b\ge0$ on $[0,\infty)$ be upper semicontinuous with $b(\xi)\le Ce^{\beta\xi}$, $\beta\ge0$. For each $x$ with $b(x)>0$ there is $\xi_*$ with $b(\xi_*)\ge b(x)$ and $b(\xi)\le b(\xi_*)\,e^{(\beta+1)|\xi-\xi_*|}$ for all $\xi$.

**Bootstrap (source, for functions on primes, $\xi=\log p$).** Let $|a|\le Ce^{\beta\xi}$ and $a^2=b+O(e^{2\gamma\xi})$. Suppose that $b$ averages to zero on windows of fixed length after every normalization that keeps it bounded, and that large values of $a$ are not isolated: near each $\xi$ a fixed share of the window has $|a|\ge\delta|a(\xi)|$. Then $|a|\le C'e^{\gamma\xi}$.

## Why it works

Record lemma: maximize $b(\xi)e^{-(\beta+1)|\xi-x|}$ and use the triangle inequality. Bootstrap: if the bound fails, normalize at records of $a^2e^{-2\gamma\xi}$. There the window is bounded by the record, the average of $b$ tends to zero, and the average of $a^2$ stays above $\delta^3$.

## Limits

The cancellation must hold for every normalization that keeps the window bounded, not only for the original one. Without the no-isolated-spikes condition the conclusion fails.

## Tried on

- Yang-Mills mass gap (2026-12-29): for $Z(R)=R^8S(2R)$ with $S$ decreasing, $Z\ge2^{-8}Z(R)$ on $[R/2,R]$, so spikes are never isolated. So window averages that tend to zero give $Z\to0$ at every scale. A record scale of $Z$ is a natural place to run the two starts of the lane's plan 2740, because all other scales are bounded there by the record. Outcome: untested.
- Yang-Mills mass gap (2026-12-29, after the entry above), row 2746, gpt-6.3-astra max, three sessions, author only, not checked. Not used by this run. [Write-up](https://github.com/jonathonreilly/qubit-lattice-axiom-framework/blob/claude/ym4d-hard-route/.claude/science/physics-loops/ym4d-hard-route-20261030/library/astra63-gln-method.md).
