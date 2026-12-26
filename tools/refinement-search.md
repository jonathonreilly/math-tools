---
name: Two orders of refinement for moving costs
does: Finds a passing index at small total cost when successful decreases and skipped intervals telescope in opposite orders.
use_when: Two endpoints decrease during a search but the width between them can increase.
kind: multiscale
field: Combinatorial optimization in harmonic analysis
status: proved
checked: Codex checked the clipping, endpoint telescopes and exponential cost factors by hand. The abstract hypothesis isolates the offers.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Almost-everywhere-Fourier-convergence-in-L-log-L-September-23-2026/paper.pdf §4.2, finite refinement search
found: 2026-12-26
---

## Statement

**CHECKED** abstract form of a **PROVED** search. There are $M$ ordered indices, $M$ sufficiently large. In every state $0\le a_1\le\cdots\le a_M\le1$, and $1\ge H_1\ge L_1\ge H_2\ge L_2\ge\cdots\ge H_M\ge L_M\ge0$. Under every update **all** coordinates are nonincreasing in time. At index $j$ either a test passes now, or an offer $d_j\ge\eta>0$ permits, for any $0<x\le d_j$, decreasing $a_j$ by at least $x$ at nonnegative cost $\le2(H_j-L_j)x$. The lower bound $\eta$ is uniform within the instance. One can reach a pass in finitely many steps at total cost at most $4\alpha_1$, where
\[
 N=\lfloor M^{1/10}\rfloor,\quad n=\lfloor\sqrt M\rfloor,\quad u=(\log N)^{-2},
\quad\alpha_1=10^5/(\log n\log N).
\]

## Why it works

Use the first $N\lceil2/u\rceil n$ indices, in $N$ consecutive groups of $\lceil2/u\rceil$ subgroups of size $n$. Visit groups forward, subgroups backward, indices forward. End a subgroup on achieving drop $u$ at one index since its entry. Clip each request to the remaining drop. All unclipped requests can take $x=d_j$.

Set $\alpha_0=100u/\log n$. At an index with cost so far $c$, skip if $p=H_j(\text{entry})-L_j(\text{now})>c/\alpha_0+n^{-1/2}$. Otherwise $c+\alpha_0 n^{-1/2}$ grows by a factor $\le1+2x/\alpha_0$, so $c\le\alpha_0 n^{-12/25}$. In a subgroup skipped widths sum to at most $P$, the first $H$ of the whole group at group entry minus its last $L$ now. Hence fewer than $\sqrt n$ skips and subgroup cost $\le\alpha_0(P+n^{-2/5})$.

At subgroup boundaries skip the rest of the group if $P>C/\alpha_1+N^{-1/2}$ for group cost $C$. Completed drops telescope in reverse index order to at most one. Thus $\le1/u$ completions are possible. On a continuing subgroup
\[
 C_{\rm new}-C_{\rm old}\le\alpha_0(C_{\rm new}/\alpha_1+N^{-1/2}+n^{-2/5}).
\]
Since $\alpha_0/\alpha_1=1/(1000\log N)$, amplification is at most $N^{1/500}$, giving $C\le\alpha_1$ before one final subgroup costing $\le2\alpha_0$. Skipped groups telescope forward, costing at most $\alpha_1$ altogether, fewer than $\sqrt N$ groups. Some test must pass.

## Limits

The result gives no efficient runtime. Costs must be controllable down to arbitrarily small requests. The Fourier construction gets these by a common Bernoulli mark in a coupling. I have not checked the full analytic application.

## Tried on

- Yang–Mills (2026-12-26) — **ARGUED, open.** For one fixed physical torus try nested observations of the boundary at decreasing spatial resolutions, with $a_j$ normalized residual information for increasing time-block counts. First exhibit the ordered disjoint intervals and a Wilson-specific update whenever a trace test fails. An abelian slow mode surviving every reveal without a strict offer kills a group-blind version. Even finding one good index is useless if the permitted physical radius diverges with $M$.

