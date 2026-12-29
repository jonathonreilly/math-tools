---
name: A forced repeated query before adaptive stopping
does: Price an early exit on a rank-one response family by an extra measurement on every full-rank instance.
use_when: A hidden query mode changes the dimension of the response and interventions last one read.
kind: bound
field: Adaptive linear identification
status: proved
checked: Codex reconstructed the two indistinguishability arguments and the probe separation by hand. No module replay.
source: https://doi.org/10.5281/zenodo.25655038 §3.2 pp. 9–10 and Appendix A pp. 28–30, M11–M12 and M15
found: 2026-12-26
---

## Statement

PROVED. Let $N\ge3$, unknown $v\in\mathbb R^N$ unrestricted, hidden $i\in\{0,\ldots,N-1\}$, $r=e^i$, $Z=\sum_{j=0}^{N-1}r^j$ and $y_t(v)=\sum_j r^j v_{j-t\bmod N}/Z$. Each query chooses a phase $t$ and temporary $p\in\mathbb R^N$, returning $y_t(v)+y_0(p)$. A deterministic policy must output the entire unperturbed period exactly on every halting run. If it halts within two queries on every $i=0$ input, every halting $i>0$ run takes at least $N+1$. Costs $(2,N+1)$ are attainable.

## Why it works

CHECKED. At $i=0$ the period is constant. For $i>0$ the difference
$$Z(y_{t+1}-r y_t)=(1-r^N)v_{-t-1\bmod N}$$
makes the period map bijective. Any first reply has a constant-mode explanation. Stopping there or reading a different second phase allows a positive-mode input to match the constant-mode transcript while varying a missing phase. So every run repeats its first phase. At fixed positive mode any unobserved phase is still arbitrary, forcing $N$ distinct phases as well.

Read phase zero twice with interventions $0$ and $e_{N-1}-e_0$ (standard basis). The difference is zero or $(r^{N-1}-1)/Z\ge(r-1)/(r+1)>1/3$. Only in the latter case read the other phases. A differential error at most $1/12$ still permits this branch decision with threshold $1/6$ if the unperturbed reads remain exact.

## Limits

No lower bound here for randomized approximate reconstruction, bounded $v$ or cumulative interventions. For prior probability $p_0$ of the constant case the achieved expected cost beats $N$ exactly when $p_0>1/(N-1)$.

## Tried on

- Yang–Mills (2026-12-26) — ARGUED, no direct use. A transfer moment sequence has positivity and spectral constraints. The proof breaks if a missing moment cannot be independently changed.
