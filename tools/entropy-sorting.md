---
name: Sorting two fields at no entropy cost
does: Convert relative entropy to a bound on discordant coordinates under a strictly attractive projected density.
use_when: Two laws are cheap relative to the same interacting measure but neither is known to dominate.
kind: comparison
field: Statistical mechanics
status: proved
checked: Conditional sorting, four-corner integral and a Wilson obstruction (Codex, by hand)
source: https://hexagonmath.org/2612.08243v1 §3 Lemmas 3.2–3.3 and Proposition 3.1 pp. 4–7
found: 2026-12-26
---

## Statement

PROVED. Let $B=\rho^{\otimes m}$ on $[0,1]^m$ with a continuous strictly increasing marginal distribution function, and $P,Q$ have densities bounded above and away from zero relative to $B$. For bounded measurable $H$, put $F=e^HB/B(e^H)$. There is a coupling $(R,T)$ with
$$\mathbb E[H(R\vee T)+H(R\wedge T)-H(R)-H(T)]\le D(P\|F)+D(Q\|F).$$
The sorting itself decreases the sum of the two marginal relative entropies against $B$. If $H$ is $C^2$ in the open cube with $\partial_{ij}H\ge c_{ij}\ge0$ for $i\ne j$, the left side dominates $\sum_{i\ne j} c_{ij}\mathbb E[(R_i-T_i)_+(T_j-R_j)_+]$.

## Why it works

CHECKED. Uniformize coordinates and use one fresh common uniform at each step to sample each conditional quantile given its own past. Given both pasts the min and max distribution functions are the larger and smaller conditional distribution functions. Their derivatives just permute the two densities almost everywhere, including almost everywhere on the coincidence set. Forgetting down to the sorted histories can only lower the integrated $f\log f$ by convexity. Sum by the chain rule, change reference to $F$ and discard the two nonnegative sorted entropies against $F$. Integrate the mixed derivative over the rectangle based at $R\wedge T$ in the disjoint directions $(R-T)_+,(T-R)_+$. Local lower bounds also work on events where the whole rectangle respects the bounds.

In the paper the entropy budget is surface order. Signs and perpendicular spins yield two attractive partition functions. A prescribed overlap on a finite cycle gives strictness for each fixed separation. Translation averaging then removes discordances.

## Limits

The inequality with $H$ of indefinite mixed sign gives no order. Constants from the two arcs of a long cycle need not be uniform in distance. I did not check the limiting current or sampling arguments.

## Tried on

- Yang–Mills (2026-12-26) — ARGUED. Failed for a factorwise absolute-trace test. CHECKED. Fix the other links in a single Wilson plaquette so its word is $UWV$ with $W$ a pure unit quaternion. Average $e^{\beta\operatorname{Re}(UWV)}$ over independent Haar links conditional on $x=|\operatorname{Re}U|,y=|\operatorname{Re}V|$. Use continuous endpoint values. The kernel has $K(1,1)=1$ and $K(1,0)=K(0,1)=s=\sinh(\beta)/\beta$ by uniform projection on a two-sphere. At $(0,0)$ fix the first imaginary direction $u$. The second sees a vector of length $|u\times W|\le1$, so $K(0,0)\le s<s^2$ for every $\beta>0$. This violates log-supermodularity even by nearby interior tests. It leaves a different gauge-invariant block projection open.
