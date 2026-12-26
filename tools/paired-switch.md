---
name: Inverting a Laplacian on the endpoints of switches
does: Prove variance-sensitive concentration for signed statistics of uncovered pairs without a mixing estimate for the full configuration chain.
use_when: A long involution changes only two paired endpoints and preserves the unweighted law.
kind: concentration
field: Random partial designs
status: proved
checked: Codex by hand, endpoint double count, tilted comparison and exponential-moment estimate
source: https://hexagonmath.org/2612.08151v1 §2 switch involution, two-endpoint lemma and concentration proposition
found: 2026-12-26
---

## Statement

PROVED. Choose uniformly a collection of $i$ triples on $[N]$, $N\ge4$, with no repeated pair, assuming this level nonempty. Let $A_e=1$ for uncovered pairs, $p=1-3i/\binom N2$, $Y=\sum c_e A_e$, $a=\max|c_e|>0$. For $p>0$ and $r>0$,
$$
 \Pr(|Y-EY|>r)\le 2\exp\{-c\min(r^2/(p\|c\|_2^2),r/a)\}
$$
with an absolute positive constant $c$ in the exponent (independent of the coefficient vector). At $p=0$ the statistic vanishes.

## Why it works

CITED Bryant–Horsley switch. For anchors $y,z$ superpose their two link matchings after omitting triples containing both. Mark $w\ne y,z$ and swap colours along the path if $w$ is an endpoint, doing nothing otherwise. Only the two pairs of bits at the path ends interchange.

CHECKED. On the line graph of $K_N$ solve $Lg=c-\bar c\mathbf1$ with the unnormalized Laplacian. Write $F=g\cdot A$, $D_s F=F-F\circ s$. Marking both possible starts counts each adjacent difference twice, giving
$$
 \sum_s D_sF=2(Y-EY),\qquad
 \sum_s (D_sF)^2\le4\sum_{e\sim f}(g_e-g_f)^2(A_e+A_f)
$$
for unordered adjacent pairs. Under the tilt $e^{\theta Y}$, $\theta\ge0$, comparing incident bits costs at most $e^{4a\theta}$. Diameter two and the fixed sum give $E_\theta A_e\le p e^{8a\theta}$. Pair the two orientations of each switch, bound the exponential difference by the average exponential times the difference of exponents, then use Cauchy–Schwarz on the two square bounds. The nonzero eigenvalues $N,2N-2$ give $|E_\theta Y-EY|\le4\sqrt2\theta p e^{8a\theta}\|c\|_2^2$. Integrate for $\theta\le1/(8a)$, apply Chernoff and repeat with $-c$.

## Limits

The observable Laplacian is much smaller than the configuration chain. A nonuniform base law needs its own detailed balance identity. I did not verify the full spectral and path-count estimates.

## Tried on

- Yang–Mills (2026-12-26) · ARGUED. Open for gauge-integrated exchanges only. Try to express the trace pairing difference as a sum over two ends of a path, with a controlled square function. Test first for an exact conditional swap, then for a uniform sign of ordered two-by-two minors. Both naive forms fail in the class-kernel test in the batch coverage. No estimate for the four-dimensional trace follows.
