---
name: Two dominating sets from a directed signal table
does: Lift local worst-neighbor budgets to paired dominating sets on every partner graph with a retained column.
use_when: Rows receive overlapping supplies and summing over neighbors would overcharge them.
kind: local-to-global
field: Graph domination
status: proved
checked: Codex checked the dummy neighbor, both domination cases and a uniform pin budget
source: https://hexagonmath.org/2612.05891v1 §2, paired signals, extraction and singleton clipping
found: 2026-12-22
---

## Statement

PROVED. Let $H$ be a finite nonempty simple graph on $Y$ with domination number $h$. Suppose a rational law on pairs $(P,F)$ has $P$ uniform on $Y$, $F:2^Y\times2^Y\to\{0,1,2\}$ and $F(T,S)=2$ whenever $P\in T$. For every $T$ and supplier family $\mathcal J$ whose union covers $Y\setminus N_H[T]$ require
\[
 E\max\{\max_{S\in\mathcal J} F(T,S),\ 2-\max_{S\in\mathcal J} F(S,T)\}
 \le 2|T|/h
\]
with empty maxima zero. On any finite simple $G$, choose labels $T_x\subset Y$ and targets $R$ with $Y\setminus N_H[T_x]\subset\bigcup_{z\sim x}T_z$ for $x\in R$. There are two random sets dominating $R$, both containing $\{x:P\in T_x\}$, with expected combined load at $x$ at most $2|T_x|/h$. In particular a dominating placement on $G\square H$ costs at least $h\gamma(G)$.

## Why it works

CHECKED. The empty-center test with suppliers $S,Y$ forces $F(\varnothing,S)=0$ almost surely. Append a dummy empty neighbor. Charge targets the displayed maximum $c_x$, others just the outgoing maximum (add $Y$ only to bound its expectation). Pins therefore cost two. Let $X=\{c=2\},Z=\{c\ge1\}$. A zero target sees $X$ and a one target sees $Z$ by a real incoming signal. Choose a maximal independent set $I$ of the targets outside $N_G[X]$. It lies in $Z\setminus X$. Then $X\cup I$ dominates by maximality and $Z\setminus I$ dominates since each removed member sees a remaining member. Their loads add to $c_x$. Clearing law denominators gives a finite list valid with one common multiplicity for all partners.

## Limits

A law must be built for $H$. The paper clips outgoing signals to singleton destinations to meet tight budgets. I did not replay its finite graph certificates. Local feasibility is sufficient.

## Tried on

- Yang–Mills (2026-12-22). ARGUED · No natural map from domination to the signed Wilson partition defect.
- Vizing’s conjecture (2026-12-22). ARGUED · Open beyond the certified families. Failure of a pinned linear program excludes that sufficient law only.
