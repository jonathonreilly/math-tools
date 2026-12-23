---
name: Capped label score with integrated tail price
does: Replace an infinite signed score by finitely many marginal tail probabilities.
use_when: The marked-edge normalization has both a positive series and a bounded Laplace representation.
kind: bound
field: Harmonic analysis
status: proved
checked: Scan author checked both truncations and the generating-function alternative
source: [C164 §§3, 5](https://github.com/nihilist-narwhal/yang-mills/blob/2d9152849d423b6e8b1a22110fe5345db424dfd5/codex/research/164-electric.md#L203-L222) [2026-12-20 L149–183](https://github.com/jonathonreilly/qubit-lattice-axiom-framework/blob/claude/ym4d-hard-route/.claude/science/physics-loops/ym4d-hard-route-20261030/library/prior/arxiv-scan-2026-12-20-astra63.md#L149-L183)
found: 2026-12-20
---

## Statement

Fix $\beta,M>0$. For each of two laws assume $F(c)=\sum w_j\kappa_j(c)=\int e^{cx}d\eta(x)$ for $c>0$, $\eta$ a finite nonzero positive measure on $[-1,1]$, $j\ge1$ integral, $w_j\ge0$, $\kappa_j=2I_j(c)/c$, $p_b(j)=w_j\kappa_j(b)/F(b)$. Hold other marks fixed when changing $c$. With [Bessel scores](bessel-score.md) $g_j(b)=\partial_b\log(I_j(b)/I_1(b))$ for modified Bessel functions of the first kind, capping at $g_J$ or dropping $j>J$ changes $2M\int_0^\beta (E_p-E_{\hat p})g\,db$ by at most $2M\,2^{1-J}(e^\beta-1)$ for integer $J\ge1$.

## Why it works

Derivative terms above $J$ have powers at least $J-1$, so the omitted expectation lies in $[0,2^{1-J}F'(2b)/F(b)]\subset[0,2^{1-J}e^b]$. Subtract intervals. If $w_j\le j^2 w_1$ the alternative integrated bound is $2M\sum_{j>J}j^2 I_j(\beta)/I_1(\beta)$ by integrating the ratio derivative.

## Limits

Capping gives $\sum_{j<J}(g_{j+1}-g_j)[p(>j)-\hat p(>j)]$. Dropping replaces the upper tail by zero and may reverse the sign.

## Tried on

- Yang–Mills mass gap (2026-12-20): Open. A marked-edge cutoff of order $1+\beta+\log D$ pays $1/200$ error. The remaining signed area must be at most $1/(400M)$ per edge. A lower enclosure above $0.01$ for $h$ excludes a box.
