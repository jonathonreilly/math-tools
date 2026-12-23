---
name: Entropy control of capped survival weights
does: Prevent adaptive deletion from concentrating all surviving weight by bounding joint hazards on interacting pairs.
use_when: Sampling without replacement must favor underrepresented points while each choice deletes a neighborhood.
kind: concentration
field: Probabilistic combinatorics
status: proved
checked: Codex derived the abstract inequalities and checked the stopping and threshold conventions. No algorithmic applications assessed.
source: https://github.com/anthropics/crypto-notes/blob/a9d52cd52f439085d5bcb306a8c318cd258878e9/notes/000102-functions-harder-than-permutations/functions-harder-than-permutations.pdf §6.1–6.2, Lemmas 6.2–6.3, pp. 10–11
found: 2026-12-22
---

## Statement

**PROVED** (one-trial identities in Lemma 6.3). **CHECKED** in the following general form. On a finite set $W$ start $w_v=1$. At each of finitely many steps, let a random subset be covered with conditional probabilities $h_v\le1/2$ and pair probabilities $h_{uv}$, given the history. Fix $P>1$. Freeze weights strictly above $P$. For every other vertex set its weight to zero on coverage and divide by $1-h_v$ otherwise. Then all weights are martingales and at the end
$$
 \mathbb E w_u w_v\le1+4P^2\sum_t\mathbb E h_{uv,t},\qquad
 \mathbb E\sum_{v:w_v>P}w_v
 \le\frac{|W|/e+2\sum_{t,v}\mathbb E[w_{v,t-1}h_{v,t}1_{\{w_{v,t-1}\le P\}}]}{\log P}.
$$
Here $t$ numbers trials and $w_{v,t-1}$ denotes the pretrial weight. A frozen weight is accounting mass, ineligible for selection even if covered later.

## Why it works

**CHECKED**. When both weights are active, their product multiplier in conditional mean is
$(1-h_u-h_v+h_{uv})/((1-h_u)(1-h_v))\le1+4h_{uv}$.
With a frozen factor its mean is unchanged. The conditional increment of $w\log w$ is $-w\log(1-h)\le2wh$ while active, zero otherwise. Sum using $0\log0=0$ and $w\log w\ge-1/e$. The paper makes the second estimate useful by expressing $h_v$ linearly in candidate weights, so the first estimate pays for the second.

**PROVED** (§6.1). To cap the needed overlap sums, suppose at most $L/\eta$ sets of size at most $L$ contain a point, $0<\eta\le1$. Stop a growing prefix at the first step when at least $r$ of these sets meet it in at least $r$ points, adding at most $r$ new points per step. If this happens, the sum of intersection sizes is at most $rL+2rL/\eta$. Fewer than $r$ sets had reached the threshold at the preceding step.

## Limits

The cap is applied before updating. The pointwise second-moment estimate is poor for pairs jointly removed often. A naive estimate $h_v\le1/2$ throughout loses the entropy saving over many steps.

## Tried on

- Yang–Mills (2026-12-22) — **ARGUED**, untested for choosing disjoint annuli with approximately preserved coverage weights. Test two concentric candidate annuli. If a common obstruction deletes both at most scales, the accumulated pair term defeats the argument. This is a selection tool, with no estimate on the fields inside an annulus.
- Triangle-free graph coloring (2026-12-22) — **CITED**, the note adapts Johansson's random coloring idea. The pair budget tests whether a proposed extension to sparse neighborhoods keeps usable weight.
