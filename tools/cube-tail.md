---
name: Changing subdivision grids for dimension-free John–Nirenberg
does: Controls exponential moments on cubes with a dimension-independent constant from mean oscillation on all subcubes.
use_when: The random variable lives on a uniform cube and its local mean oscillation remains small as the dimension grows.
kind: concentration
field: Harmonic analysis
status: proved
checked: CHECKED the density-to-tail mechanism and the centered exponential-moment estimate by hand. The endpoint-count proof was not replayed.
source: https://arxiv.org/abs/2612.49131 · X. Xie, Theorems 1–2 and §4.1. Earlier circulation in December.
found: 2027-01-01
---

## Statement

**PROVED.** On any finite-dimensional cube with uniform probability, if $B=\sup_{W}\fint_W |f-f_W|$ is finite and positive, over all parallel subcubes of positive volume, then
$$
 \Pr(|f-f_Q|>t)\le 2e^{-ct/B}\quad(t>0),\qquad c=2^{-759}/(43e).
$$
For a measurable partition into $E,F,G$, $|E|,|F|>0$, $|G|\le M\min(|E|,|F|)$, $M>0$, a parallel subcube contains densities of both $E,F$ at least $\sigma=2^{-759}(1+M)^{-43}$.

## Why it works

**PROVED.** Stop on density of $E\cup G$. A jump past the desired mixed state is retested from its parent on grids omitting the original subdivision prime. Coprimality keeps internal old boundaries away from new endpoints. Averaging the choice of refinement, an orthogonal square estimate and a two-point density estimate force termination. Apply the partition statement at two levels of $|f-f_Q|$ separated by $B/\sigma$. Too slow a tail decrease forces a mixed cube with oscillation greater than $B$.

**CHECKED.** For $a=c/B>1$, $X=f-f_Q$, integrate the two tails of $e^X-1-X$ against weights $e^t-1$ and $1-e^{-t}$. Both are bounded by the first weight. Thus $E e^X\le1+2/[a(a-1)]$.

## Limits

**ARGUED.** The theorem uses Lebesgue cubes. A gauge field or random letter need not carry this geometry. One global moment or a dyadic-only seminorm does not verify the hypothesis. The explicit constant is very small.

## Tried on

- Yang–Mills mass gap (2027-01-01) · **CHECKED · Conditional only.** Represent the log likelihood of the joint record law against independent marginals on a uniform cube. If its full cube seminorm is at most $c/9$, the affinity bound gives swap purity at least $(36/37)^2$ before decoding error. A balanced subcube with two log values separated by more than $2c/9$ defeats that particular sufficient condition.
