---
name: Strict Jensen on a predecessor of an orbit limit
does: Deduce weighted convergence of a nonlinear orbit from domination of one full-support Markov kernel.
use_when: Only one selected dynamics has an invariant probability and the nonlinear orbit is asymptotically compact.
kind: rigidity
field: Nonlinear semigroups
status: proved
checked: Codex checked the predecessor argument and isolated its discrete hypotheses.
source: https://arxiv.org/pdf/2612.36160v1 pp. 30–34, Lemma 4.8, Propositions 4.9–4.10 and Lemma 4.11
found: 2026-12-28
---

## Statement

PROVED in the continuous-time setting of the paper. CHECKED discrete version. On a metric space let $W\ge1$ be continuous, $C_W$ the continuous real functions with finite $\|g\|_W=\sup |g|/W$. Let $Q:C_W\to C_W$ be continuous in that norm. Suppose $Qg\ge Kg$ for all $g$, where $K$ is a Markov kernel with $KW$ finite, each row of full support, and an invariant full-support probability $\pi$ with $\pi W<\infty$. If $(Q^nf)_{n\ge0}$ is relatively compact in $C_W$, then
$$Q^nf\longrightarrow L\mathbf1,\qquad L=\sup_n \pi Q^nf.$$
The source uses $Qg=e^\lambda T_1(hg)/h$ with a positive eigenfunction $h$ and weighted compactness of time translates. It obtains a kernel by intersecting nested sets of optimizing laws and changing measure by the eigenfunction martingale.

## Why it works

CHECKED · Invariance makes the scalar means nondecreasing and compactness bounds them. The limit set is compact and maps onto itself by taking convergent subsequences one step earlier. Its members have common mean $L$. For $v=Qw$ there, $v\ge Kw$ with equal integral. Choose $v$ maximizing $\pi j(v-L)$ with $j(t)=\sqrt{1+t^2}-1$, a Lipschitz strictly convex function. Take its predecessor $w$. Then $\pi j(v-L)=\pi j(Kw-L)\le\pi j(w-L)\le\pi j(v-L)$. Equality in one full-support row forces continuous $w$ constant. Thus the maximum is zero and the whole orbit converges.

## Limits

A signed orbit needs domination on signed functions. For a linear $Q$ this forces $Q=K$ by negation. Full support gives no uniform rate. I did not verify the continuous-time Markov selection, viscosity comparison or aggregation appendices.

## Tried on

- ARGUED · Yang–Mills (2026-12-28) — Failed as a gap criterion alone. The two-state chain with off-diagonal probability $\varepsilon\in(0,1/2)$ meets every discrete assumption, yet its second eigenvalue $1-2\varepsilon$ tends to one. A quantitative Jensen deficit uniform in mesh would still be needed.
