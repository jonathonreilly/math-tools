---
name: Recovering a separator from its active sources
does: Replace a large unknown low-potential set by a bounded subset whose optimal flows recover a separator for all starts.
use_when: A dual potential has a gap across two sets and a small total positive excess over lengths.
kind: local-to-global
field: Network optimization
status: proved
checked: Codex checked the value bound, preservation of every optimum and residual clipping.
source: https://arxiv.org/pdf/2612.36151v1 p. 12, Lemma 4
found: 2026-12-28
---

## Statement

PROVED with $K=10J$ and CHECKED for real $K\ge0$. On a finite directed graph with nonnegative arc lengths $\ell$, define $F(y)=\sum_{uv}(y(v)-y(u)-\ell_{uv})_+$. For disjoint vertex sets $L,R$, $R\ne\varnothing$, suppose $y<1$ on $L$, $y\ge3$ on $R$, $F(y)\le K$. Some $L'\subseteq L$ with $|L'|\le\lfloor K\rfloor$ suffices. For **every** integral unit-capacity flow $f$ from $L'$ to $R$ minimizing $\ell(f)-\mathrm{val}(f)$ with free flow value, put
$$z(v)=\min(1,(1-\mathrm{dist}_f(v,R))_+).$$
Use forward length $\ell$ on unused arcs and reverse length $-\ell$ on used ones, with $z=0$ if unreachable. Then $z=0$ on all of $L$, $z=1$ on $R$, $F(z)\le K$. Flows have nonnegative supply at starts, nonnegative demand at targets and balance elsewhere.

## Why it works

CHECKED · Solve first with all starts. For value $a$, comparison to zero and conservation give $2a\le\sum f_{uv}(y_v-y_u)\le\ell(f)+K\le a+K$. Keep the starts of strictly positive supply. Integrality bounds their count and the old optimum remains feasible, so any new optimum is also an old optimum. Improvement forbids negative residual cycles and residual start-to-target paths shorter than one. Clipping thus fixes both sides. On unused arcs $z_v-z_u\le\ell_{uv}$. On used arcs the reverse length is nonpositive, so $z_v\ge z_u$. Hence $F(z)\le\sum f_{uv}(z_v-z_u)=a$.

## Limits

Integrality is essential to the source count. The proof gives existence, so an algorithm without $L$ may have to enumerate subsets. I did not verify the full balanced separator construction.

## Tried on

- ARGUED · Yang–Mills (2026-12-28) — No direct use. This sparsifies starts of a flow after an excess bound has been provided. It supplies no transfer estimate.
