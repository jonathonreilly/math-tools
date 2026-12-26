---
name: Selecting compatible translates from constant-size pools
does: Pack bounded configurations avoiding specified directions using only a constant number of independent trials per configuration.
use_when: Selection creates dependence but properties proved simultaneously on a larger pool survive restriction to the chosen candidates.
kind: construction
field: Finite geometry
status: proved
checked: Codex verified the slice variance identity, the dependence of the density on pool size and the deterministic transfer after selection.
source: https://github.com/openai/math/blob/25d68c071b/preprints/A-Counterexample-to-Rysers-Covering-Conjecture-September-23-2026/paper.pdf §4, compatible translates, and §6, transfer from candidate pools | https://github.com/openai/math/blob/25d68c071b/preprints/Balanced-Counterexamples-to-Rysers-Conjecture-at-Prime-Orders-September-27-2026/paper.pdf Appendix A, affine second moment
found: 2026-12-26
---

## Statement

PROVED. Fix an integer $D\ge1$. Uniformly for prime powers $q\to\infty$, take $n\le Dq$ sets $W_i\subset\mathbb F_q^2$ and sets $D_i$ of one-dimensional subspaces, each of both types of size at most $D$. Each direction may belong to at most $D$ of the $D_i$. Draw $K=K(D)$ independent uniform shifts in the plane per index, all draws independent. With probability $1-o(1)$ one can select a shift $b_i$ from each pool such that
$$
 (b_i+u)-(b_j+v)\notin d
$$
for every $i\ne j,\ u\in W_i,\ v\in W_j,\ d\in D_i\cup D_j$. Zero differences are excluded whenever the union of directions is nonempty.

## Why it works

PROVED. Make the conflicts a graph. A Haxell domination argument, proved in §4, shows that failure entails a family of $m$ pools with at most $2m$ candidates dominating every other candidate in their union. Fix their indices before sampling. Each such candidate rules out at most $C=2D^3$ affine lines per target. For $m\le q/(4C)$ the conditional probability all unused candidates fail is at most $(2Cm/q)^{(K-2)m}$, against at most $(O_D(K^2)q/m)^m$ choices.

For larger $m$, expose the dominating candidates in chunks of at most $\lfloor q/(2C)\rfloor$, freezing feasible shift sets $U_i$ at each chunk start. For one exposure, count all removed shifts with multiplicity. Its expectation is at most $CM/q$, $M=\sum_i |U_i|$. For target directions, distinct projections of one fresh shift are pairwise independent and reuse is bounded. For source directions use
$$
 V_{i,d}=q^{-1}\sum_{\ell\parallel d}(|U_i\cap\ell|-|U_i|/q)^2,\qquad
 \sum_d V_{i,d}=|U_i|-|U_i|^2/q^2 .
$$
CHECKED. Each ordered pair of distinct points contributes once to the square count, each diagonal pair $q+1$ times. Summing the energy over exposed source direction lists costs at most $KDmq^2$. Thus at most $KD\sqrt q$ exposures have energy above $mq^{3/2}$.

PROVED. For all others the variance is $O_D(mq^2+m^2q^{3/2})$. Exceeding the mean bound by $\gamma mq$ costs $O_{D,\gamma}(q^{-1/2})$. Independence inside the frozen chunk gives probability $e^{-\Omega(q\log q)}$ for $\gamma q$ excesses. Hence $M'\ge M/2-O_D(\gamma)mq^2$ at each of $O_D(1)$ chunks. Choose $\gamma$ small to retain $\delta mq^2$ feasible shifts, with $\delta>0$ independent of $K$. The unused draws then cost at most $e^{-(K\delta-2)m}$ for domination, beating the $O_D(K^2)^m$ choices for large fixed $K$.

## Limits

CHECKED. To transfer a survival lower bound through adaptive selection, first delete **all** pool shapes. For each line also test the version ignoring all occurrences of that exact line. If selection omits the line, the selected deletion union is contained in the corresponding modified union. Thus survivors can only increase. A nonmonotone statistic needs another argument. No algorithmic running time or growing-$D$ guarantee follows. I have not checked the entire domination proof.

## Tried on

- Yang–Mills (2026-12-26) · ARGUED. No direct use seen. Positive partition sums need quantitative weights after selecting configurations. Existence of one conflict-free set gives no such comparison.
