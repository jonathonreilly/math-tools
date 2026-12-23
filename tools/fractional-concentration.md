---
name: Variance and tails from expected certificate weights
does: Bound product-law fluctuations using the mean cost of a coordinate even when the pointwise costs have rare spikes.
use_when: Each complete input supplies cheap weights controlling all changes, but the largest weight occurs at a different site each time.
kind: concentration
field: Product-space isoperimetry
status: proved
checked: CHECKED by Codex by the hybrid-cube argument, variance integration and a finite-partition extension for bounded local sums.
source: [140 · superlevel and variance estimates](https://github.com/anthropics/crypto-notes/blob/a9d52cd52f439085d5bcb306a8c318cd258878e9/notes/000140-aaronson-ambainis-proof/tex/variance.tex#L1-L57) [140 · tails and greedy reveal](https://github.com/anthropics/crypto-notes/blob/a9d52cd52f439085d5bcb306a8c318cd258878e9/notes/000140-aaronson-ambainis-proof/tex/simulation.tex#L17-L55)
found: 2026-12-22
---

## Statement

**PROVED.** Let $X$ have independent, full-support coordinates in a finite product. Let $X^{(i)}$ replace coordinate $i$ by an independent copy. Suppose $f$ is real and, for every $x,z$,
$$
|f(x)-f(z)|^b\le W(x;z):=\sum_{i:x_i\ne z_i}W_i(x),\qquad
W_i(x)\ge0,\qquad \sum_i W_i(x)\le L,\quad L>0.
$$
Write $\xi=\max_i \mathbb E W_i(X)$ and $\delta_i=\mathbb E|f(X)-f(X^{(i)})|$. For $b=1$,
$$
(\operatorname{Var}f)^{3/2}\le108L\sum_i\mathbb E W_i\,\delta_i
\le108 L^2\min(\xi,\max_i\delta_i).
$$
For either $b=1$ or $2$, a median $\mu$, integer $k\ge1$ and $\epsilon>0$,
$\Pr(|f-\mu|>\epsilon)\le2^{1-k}$ if $\xi\le\epsilon^{3b}/(2^{7+3b}k^2L^2)$.

## Why it works

**PROVED.** For $F=f$, $U=W$, $b=1$ put $p(t)=\Pr(F>t)$ and $B_i(t)=\Pr(F(X)>t\ge F(X^{(i)}))$. More generally only require a downward bound $F(x)-F(z)\le U(x;z)$ with $\sum U_i(x)\le L$, $U_i\ge0$, and $F(z)\le\mu+W(y;z)$ for every $y$ in a set of mass at least half. For $t\ge\mu$, $s>0$,
$$
(t-\mu)p(t+s)\le\frac{16L}{s}\sum_i\mathbb E W_i B_i(t).
$$
Use costs $a_i=4L\,\mathbb E W_i/s$. Draw two independent inputs. At the low input $y$ mark $Q=\{i:W_i(y)>a_i\}$. For each high input $x$, expected $U(x)$-mass on $Q$ is at most $s/4$ by Markov on each weight. With probability at least $1/4$ the low input is eligible and the marked mass is at most $s$. Starting at $F(x)>t+s$, all marked flips stay above $t$ and cheap unmarked flips from $y$ stay below it. Apply the [agreement determinant](agreement-determinant.md) on the cube of hybrids, using threshold $t-\mu$ at such good vertices and zero elsewhere. Each antipodal pair has the original independent joint law and an edge has the one-redraw law. This proves the display.

**CHECKED.** Integrate for both signs from their medians. Exchangeability makes the combined boundary integral $\delta_i/2$. Thus $\mathbb E(|f-\mu|-s)_+^2\le(16L/s)\sum_i\mathbb E W_i\,\delta_i$. Take $s=\operatorname{sd}(f)/3$ for positive variance, so the left side is at least $4\operatorname{Var}(f)/9$. For tails integrate instead over $[t,t+s]$, use $\sum_i\int_t^\infty B_i\le Lp(t)$, and take $s=\epsilon/(4k)$ from $t=\mu+\epsilon/2$ to halve the tail $k$ times. For $b=2$ replace $F$ by
$$
F(z)=\max_x\{\tfrac12(f(x)-\mu)_+^2-W(x;z)\}.
$$
The maximizing weights control downward changes. For $f(y)\le\mu$, the squared triangle bound gives $F(z)\le W(y;z)$. Use the one-sided result with reference zero and tolerance $\epsilon^2/2$, then negate $f$.

## Limits

The two hybrids must have the right **joint** law. A shared fair bit copied to every coordinate defeats any extension based on marginal costs for the average. The two factors in each variance summand are averaged separately. A slow mode of unbounded amplitude need not meet a uniform certificate budget.

## Tried on

- **CHECKED by hand · Yang–Mills (2026-12-22), worked conditionally.** Fix all links outside a set with no two on a common plaquette. The remaining Wilson law factors because every plaquette term depends on at most one free link. For $0\le f\le1$ a sum of terms involving at most $d\ge1$ free links apiece, [overlap selection](overlap-selector.md) gives $\max_i\delta_i\ge(\operatorname{Var} f)^{3/2}/(27\pi^4 d^4)$ in that conditional law. For compact links, approximate by conditional averages on refining finite coordinate partitions. Product averaging preserves degree and range, and $L^2$ convergence passes variance and each of the finitely many $L^1$ changes to the limit. No dependence on the tilt or number of free links enters the constant.
- **ARGUED · first veto.** The maximizing link may depend on the exterior. Integrating controls the expectation of the maximum. Moving the maximum outside that expectation would require another estimate. Test whether the prospective slow field has uniformly bounded degree and amplitude, and whether variance survives after freezing the other colors. A winding product of growing length fails the first test. This conditional statement also works for U(1).
