---
name: Encoding actions without revealing the private state order
does: Describe a legal action vector by its tilted likelihood cost plus logarithmic overhead even with prescribed joint counts.
use_when: Only the encoder knows which tasks still need work and hard budgets constrain how many may continue.
kind: construction
field: Zero-error coding
status: proved
checked: CHECKED the list size, prefix parsing and one-sided rounding probability by hand.
source: https://doi.org/10.5281/zenodo.25651056 pp. 13–15, Lemmas 9–10, and pp. 23–25, Theorem 15
found: 2026-12-26
---

## Statement

PROVED. Fix finite nonempty alphabets of states and actions of sizes \(s,j\), public probability \(P\) on actions and nonnegative weights \(w_u(a)\). Write \(b_u=\sum_a P(a)w_u(a)\). For \(n\ge1\) private states \(u_i\) with positive \(b_{u_i}\), a prefix-free description in nats can specify actions \(a_i\) with \(P(a_i)w_{u_i}(a_i)>0\), at cost at most
\[
 \sum_i\log(w_{u_i}(a_i)/b_{u_i})+
 [3sj+3+\log_2(1+\ln s)]\ln(n+1).
\]
One may prescribe joint state-action counts with probability \(p>0\) under independent tilted actions \(P(a)w_u(a)/b_u\) at additional cost \(-\ln p\).

## Why it works

CHECKED. The displayed log sum \(D\) is constant on a count table. Under \(P^n\) that table has mass \(p e^{-D}\) for every compatible ordering. A public list of \(\lceil(n\ln s+1)e^D/p\rceil\) independent samples covers all such orderings with positive probability by a union bound. Transmit counts in fixed-width fields then a list index whose width follows from those counts. With free counts take a modal table of mass at least \((n+1)^{-sj}\).

PROVED use. If \(m>0\) unhit rows continue with tilted probability \(q\in(0,1)\), require the continuation count \(X\le mq\). The event has probability at least \(q(1-q)/(n+1)\) since the expectation of \((mq-X)\) times the first row's stop indicator equals \(q(1-q)\). Choose the likeliest admissible table. With a fixed finite set of such \(q\)'s this still costs logarithmic overhead. Choose advance weights bounded by the next guarantee times the probe discount. The log ratios then telescope even for privately inactive rows.

## Limits

Alphabet sizes must be controlled for logarithmic overhead. Public lists are existential and may be huge. A vanishing probability of the prescribed counts costs extra bits. Adaptive stages need a publicly reconstructible action history.

## Tried on

- Yang–Mills (2026-12-26). ARGUED. No direct use seen. A loss logarithmic in volume is already too large for the unnormalized box defect.
