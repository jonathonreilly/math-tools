---
name: Integrated killing probabilities as a critical occupation potential
does: Remove a borderline logarithmic loss by summing the kill probabilities for all shorter test lists before estimating time spent alive.
use_when: The exponent from independent pivotal tests is exactly twice the lifetime exponent and ordinary updates commute with auxiliary tests.
kind: concentration
field: Random constraint satisfaction
status: proved
checked: CHECKED by Codex by deriving the random-intersection version and the cap constants. No formal replay of the variance theorem.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Linear-Variance-of-the-Random-3-SAT-Hitting-Time-October-5-2026/linear-variance-of-the-random-3-sat-hitting-time.pdf §2 potential drift and §4 conditional occupation and squared delay | https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Variance-of-the-Random-k-SAT-Hitting-Time-September-27-2026/article.pdf §4 earlier layer integral
found: 2026-12-22
---

## Statement

PROVED for proper two- and three-clauses. For $u\ge3$ and $S\subseteq\{0,1\}^u$, let $q_j(S)$ be the chance that $j$ independent random proper two-clauses leave no member of $S$, with $q_0=1_{S=\varnothing}$. Each clause uses distinct uniform variables and independent fair signs. For integer $d\ge1$ put $P_d=\sum_{j<d}q_j$. For an independent proper three-clause with satisfying set $C$,
$$1_{S\ne\varnothing}q_d(S)^{3/2}
\le\sqrt d\left(3E[P_d(S\cap C)-P_d(S)]+du^{-3}\right).$$

CHECKED extension. On any finite state space take iid test subsets, independent of a fresh ordinary subset $C$. Define $q_j$ by intersection as above. If for all nonempty $Y$ the one-test and ordinary elimination probabilities obey $h_t(Y)^\beta\le a h_o(Y)+e$ with $\beta\ge1$, $a,e\ge0$, then for a decreasing adapted process $S_s$, $0\le s\le L$, with at most $b$ exceptional updates and otherwise intersection with a conditionally fresh ordinary subset,
$$E\left[\sum_{s=m}^{L-1}1_{S_s\ne\varnothing}q_d(S_s)^\beta\mid\mathcal F_m\right]\le (a+Le)d^\beta+b=:K.$$
Here update type is predictable and $b,d,L$ are fixed or initially known.

## Why it works

Let $Y$ survive $j$ tests on $S$. The increment $q_{j+1}-q_j$ is the expected test hazard on nonempty $Y$. Since intersections commute, $E_C[q_j(S\cap C)-q_j(S)]$ uses the ordinary hazard on that same $Y$. Apply Jensen, then the power-sum inequality over $j<d$. $P_d$ lies in $[0,d]$ and only increases, even on exceptional steps. The ordinary drifts therefore telescope.

PROVED instance. With $f$ frozen variables, $h_j=(f)_j/[2^j(u)_j]$ for arity $j$. For $f\ge3$, $\sqrt{h_2}\le f/(2u)\le3h_3/h_2$. Exactly two frozen variables cost at most $u^{-3}$ after taking the power. With $L=10n,\ u=n-3,\ n\ge6,\ b\le d$, $K\le7d^{3/2}$. In [root-tests](root-tests.md) the remaining duration costs $K/q_d^\beta$ when $q_d>0$ while pivotality costs $q_d^{2\beta}$. Apply this occupation bound again to get $2K^2$ without a level integral. A zero hazard gives zero pivotality.

## Limits

The one-step inequality must survive all residual restrictions. An exceptional update that replenishes states may spend the entire potential anew. A bound only on expected lifetime leaves the critical integral divergent.

## Tried on

- Yang–Mills (2026-12-22) · ARGUED · Untested. One could thin a positive finite family of boundary witnesses by independent restrictions and count persistent distinguishing events. First check if the admissible set really decreases and if auxiliary probes commute with actual updates. Reweighting without elimination fails both the intended interpretation and any nontrivial hazard estimate.
