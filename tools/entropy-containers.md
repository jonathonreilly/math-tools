---
name: Entropy fingerprints with a terminal flow cut
does: Encode independent sets of pairs by a short record and cover the remainder by exceptional vertices and pairs.
use_when: Supersaturation holds for diffuse laws with marginal caps but can fail for uniform counting on a residual set.
kind: counting
field: Extremal graph theory
status: proved
checked: Codex derived the finite abstract version, including the support condition, replay and the strict cut bound.
source: https://github.com/openai/math/blob/main/preprints/A-counterexample-to-Hadwigers-conjecture-September-23-2026/build/sections/03-distributions.tex entropy minimizers, terminal cuts and containers via https://arxiv.org/html/2610.17090v1 §8.3.3
found: 2026-12-22
---

## Statement

**PROVED** with particular parameters. **CHECKED** general form. Let $\mu>0$ be a probability on finite $\Omega$, $U\subset\Omega^2$ carry a simple undirected conflict graph, and $M,B\ge1$, $0<\varepsilon<1$. Assume every probability $\rho$ on $U$ with $\rho_1,\rho_2\le M\mu$ and $\rho\le B\mu^2$ gives conflict probability at least $\varepsilon$ for two independent draws. Endpoints within a draw may be dependent.

Every independent set $I$ has a record $F\subset I$ of size at most
$L=1+\lceil\log B/[-\log(1-\varepsilon)]\rceil$
determining $S\subset\Omega,E\subset\Omega^2$ with
\[
 M\mu(S)+B\mu^2(E)<1,\qquad
 I\subset (S\times\Omega)\cup(\Omega\times S)\cup E .
\]
There are at most $(|U|+1)^L$ possible outputs.

## Why it works

Start at $R=U$. While feasible choose the minimizer $\rho$ of relative entropy to $\mu^2$ on the capped laws supported in $R$. For fixed tie-breaking choose a vertex maximizing $\rho(N_R(v))$, hence with mass at least $\varepsilon$ in its neighborhood. If $v\in I$ record it and delete its neighbors, otherwise delete it. The recorded vertex stays isolated and cannot be selected again. Thus replay uses just the record.

The minimizer sees every feasible point since moving toward a law charging a missing point gives derivative $-\infty$. Differentiating toward any other feasible $\nu$ gives
$D(\nu\|\mu^2)-D(\rho\|\mu^2)\ge D(\nu\|\rho)$.
If $\nu$ survives the recording, conditioning $\rho$ on the residual gives $D(\nu\|\rho)\ge-\log(1-\varepsilon)$. Other deletions cannot lower the minimum, which is always between 0 and $\log B$. Allow a final recording.

At infeasibility put arcs from source to left vertices and right vertices to sink of capacities $M\mu(x)$, and across $R$ of capacities $B\mu(x)\mu(y)$. A unit flow is exactly a feasible law. Take a cut below one. Union the left vertices on the sink side and right vertices on the source side into $S$. Crossing pair arcs give $E$. Their total cost with the endpoint union is at most the cut capacity.

## Limits

A bound for one reference law is insufficient. The hypothesis must survive the entropy tilt. The record cost can be exponential in a scale if the conflict probability is too small. The source's geometric proof of supersaturation was not checked.

## Tried on

- Yang–Mills (2026-12-22) — **ARGUED, open.** On a finite coarse partition of bridge endpoints, make two pairs conflict if they allow an alternative order of transport with uniform variance gain. Test for a capped law supported entirely on mutually compatible, almost commuting pairs. Its existence defeats the required supersaturation. To pass to functions, control concentration of the squared test increment on the exceptional set separately.
- Graph minor problems (2026-12-22) — **ARGUED, untested.** For candidate branch sets of size two check supersaturation under both endpoint and pair caps before sampling. Larger branch sets require a replacement for the integral two-layer cut.
