---
name: Weighted pruning for a sum of inverse hinge functions
does: Compute the Euclidean projection onto a sum-of-row-maxima ball in deterministic linear arithmetic time.
use_when: A common multiplier controls many unsorted piecewise-linear inverse problems.
kind: computation-to-proof
field: Convex optimization
status: proved
checked: CHECKED by Codex for ties, the virtual breakpoint and the quarter-discard argument
source: https://arxiv.org/pdf/2612.41356 · §§3–5 Algorithm 1, Lemmas 2–5 and Theorem 1, pp. 4–12
found: 2026-12-26
---

## Statement

**PROVED.** For real $n\times m$ input $Y$, positive integers $n,m$, and $s\ge0$, the nearest matrix in Frobenius norm with $\sum_i\max_j|X_{ij}|\le s$ takes $O(nm)$ exact real operations and comparisons with linear selection. Return zero at $s=0$ and return feasible input unchanged. Otherwise take $y=|Y|$ and append one virtual zero per row. Invert
$\phi_i(v)=\sum_{j=0}^m(y_{ij}-v)_+$ on $v\le\max_j y_{ij}$, denoting the inverse by $\nu_i$. Solve $\Phi(\lambda)=\sum_i(\nu_i(\lambda))_+=s$. Clip each original magnitude at that row's positive-part level and restore signs.

## Why it works

**CITED** projection rule, also proved in Proposition 1. The nonzero row caps equalize the total clipped excess by stationarity. $\Phi$ decreases strictly until it reaches zero.

**PROVED** algorithm. Mark all maxima active, leaving the rest as candidates. Maintain the active count $k_i$, sum $\sigma_i$, and candidates $C_i$. Permanently low entries can be forgotten. On the surviving bracket use
$$\psi_i(v)=\sigma_i-k_iv+\sum_{j\in C_i}(y_{ij}-v)_+.$$
Map each row's candidate median $p_i$ to $\psi_i(p_i)$. Take their median weighted by $|C_i|$, say $t$. Solve $\psi_i(v_i)=t$ by ordinary median elimination (above-root entries go into the linear term, below-root entries drop out, equality returns the root). Include finished rows in $\Phi(t)$ via an accumulated affine function. If $\Phi(t)\ge s$, activate candidates $\ge v_i$ and raise the lower bracket to $t$. Otherwise discard those $\le v_i$ and lower the upper bracket. A finished row contributes zero if its virtual zero is active and $(\sigma_i-\lambda)/k_i$ otherwise. At the end solve the single affine equation.

## Limits

**CHECKED.** The virtual zero keeps inversion strict through row extinction. At a breakpoint either adjacent affine formula agrees. At least half the total candidate weight has a pivot on the discarded side, and at least half each such row goes, including ties. Thus the work sums geometrically only if finished rows are aggregated. Zero rows are finished immediately. No bit complexity or floating-point accuracy guarantee. I did not run implementation benchmarks.

## Tried on

- **ARGUED · Yang–Mills (2026-12-26).** No estimate from this optimizer alone. It would only accelerate an auxiliary finite certificate search if the feasible region actually had this mixed norm.
