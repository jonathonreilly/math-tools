---
name: Exit laws retaining the passive matrix
does: Recover an exact block-diagonal exit with one matrix unchanged from approximate terminal control at unbounded depths.
use_when: An off-block product is small at the leaves but the individual factors are known to be invertible only before exit.
kind: rigidity
field: Matrix martingales
status: proved
checked: CHECKED by Codex by rederiving the stopped variance and product bound.
source: https://github.com/diegoxfx/quantum-spin-preprints/blob/aa09278d736df9a3bc8766fed7d20906d8c2c20f/papers/locc-turns/locc-turns.pdf §2.3, Lemma 2.3, pp. 5–6
found: 2026-12-28
---

## Statement

PROVED. Split $\mathbb C^4$ into two planes. In pairs of trace-one positive semidefinite matrices consider finite martingale trees that at each step choose a side and preserve its conditional mean while leaving the other side fixed. Write $Z$ for pairs with $XY=0$ or $X=Y=(P\oplus Q)/2$ for rank-one projections on the planes. Let $A$ be all limits of roots with expected Frobenius distance of the leaves to $Z$ tending to zero. Let $K\subset A$ require both matrices block diagonal. If $U$ is relatively open in $K$ with both matrices positive definite throughout $\overline U$, each $z\in U$ admits a probability on $K\setminus U$ dominating evaluation at $z$ for continuous separately convex tests. Each support point shares one matrix with a point of $\overline U$.

## Why it works

Stop the approximants on leaving an ambient open extension of $U$ meeting $K$ in $U$, with closure meeting $K$ in $\overline U$ and both matrices $\ge\delta I$ there. Use the distance comparison to $U$ and $K\setminus U$, cut down near $\overline U$. The conditional expected terminal error controls distance to $A$ uniformly by the maximal inequality and compactness. Put $Q=\mathrm{off}(XY)$ and $B=(\mathrm{off}X,\mathrm{off}Y)$. Both are martingales. Terminal control gives $E\sum\|\Delta Q\|^2=o(1)$.
 
CHECKED for an $X$ move, solve $\Delta Q=\mathrm{off}(\Delta X)\mathrm{diagbl}(Y)+\mathrm{diagbl}(\Delta X)\mathrm{off}(Y)$ for the first off-block factor. Thus $E_k\|B_{k+1}\|^2\le(1+2v_k/\delta^2)\|B_k\|^2+2E_k\|\Delta Q\|^2/\delta^2$ with $v_k$ conditional mean squared total increment. Divide by the predictable product of these factors. Its expected log is at most $4/\delta^2$ by orthogonality and trace one. Tightness of the product suffices for convergence in probability, then boundedness gives mean square convergence. A maximal inequality controls the parents too. Take the joint parent and child limit. Sharing a factor is closed.

## Limits

The extension misses the target so survival to the horizon has vanishing probability. Singular parents would destroy the inverse bound. I did not check all later translated exits.

## Tried on

- Yang–Mills (2026-12-28) — ARGUED test a sequential revelation of a collar. If both boundary responses move at once, the product has an extra increment and the proof fails. Even a valid model needs a cutoff-independent lower eigenvalue before exit. Untested.
