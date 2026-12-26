---
name: Harris conditioning for a random forbidden set
does: Transfer fixed-set success bounds to the actual set of low-degree vertices without paying for the number of possible sets.
use_when: An increasing construction avoids exceptional vertices chosen using the same random edges.
kind: comparison
field: Bootstrap percolation
status: proved
checked: CHECKED by Codex by conditioning on disjoint events and retaining the probability of inadmissible exceptional sets.
source: https://arxiv.org/pdf/2612.40963v1 §5.4 proof of Proposition 5.2, p. 11, with §3 p. 6 and Theorems 1.1, 1.3 p. 3
found: 2026-12-26
---

## Statement

PROVED mechanism, CHECKED with an explicit exceptional-event term. In a finite graph with independent Bernoulli edges, let $L=\{v:\deg(v)\le d_v\}$ for fixed thresholds. For each deterministic $S$ in a class $\mathcal A$ suppose $B_S$ is increasing and uses only edges with both ends outside $S$. Then
\[
 \Pr(L\in\mathcal A,\ B_L)
 \ \ge\ \sum_{S\in\mathcal A}\Pr(L=S)\Pr(B_S).
\]
In particular, uniform fixed-set failure at most $\epsilon$ costs at most $\epsilon+\Pr(L\notin\mathcal A)$ in total, counting inadmissibility as failure.

## Why it works

CHECKED. Fix $S$, expose precisely the edges incident to $S$, and condition on their full pattern. If all degrees on $S$ are low, the remaining condition $L=S$ requires each outside degree to exceed its threshold, an increasing event in still independent edges. Otherwise that pattern contributes zero. CITED Harris inequality gives the product lower bound conditional on the pattern. The conditional probability of $B_S$ is unchanged. Sum over patterns, then over the disjoint choices of $S$. The paper needs this because an inductive activation sequence touching a low-degree vertex cannot necessarily be lifted across the matching to the next cube.

## Limits

One must include failure of scatteredness if the fixed-set estimate only holds for scattered sets. The calculation on p. 11 needs this qualification when the sum is restricted to such sets. Ties in the degree test are harmless. A decreasing test can fail, e.g. in a single random edge graph with threshold zero, conditioning on $L=\varnothing$ forces the edge present. I did not audit the whole multiscale induction.

CHECKED separate indexing issue. For minimum pattern degree $\ell\ge2$, the hitting time in Theorem 1.3 is that for minimum degree $\ell-1$. Using Theorem 1.1 as cited gives the window $p=1/2+((\ell-2)\log n+c)/(2n)$ and limit $\exp(-e^{-c}/(\ell-2)!)$, not the display after Theorem 1.3. At the displayed larger $p$ the expected number of vertices of degree at most $\ell-2$ is $O(1/n)$ from $2^n\Pr(\mathrm{Bin}(n,p)\le\ell-2)$. The stated hitting-time result would then give limit one.

## Tried on

- Yang–Mills (2026-12-26). ARGUED, conditional use only. It could remove a union bound over random bad blocks if an independent auxiliary field produces a monotone success event on the untouched blocks. Try conditioning on a single incident block. Any negative conditional covariance or dependence on the exposed variables invalidates the proof. No such representation for the SU(2) Wilson law was established.
