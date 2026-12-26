---
name: Packing a layered run into one bounded counter
does: Replace a layered integer counter automaton with guarded returns by a single bounded walk with no control states.
use_when: Only complete excursions between source visits matter and intermediate signed updates can be reordered.
kind: construction
field: Automata theory
status: proved
checked: Codex redid the decoding by coefficient bounds with a larger radix and a closed endpoint.
source: https://arxiv.org/pdf/2612.41091v1 §3, pp. 8–13, Lemmas 3.2, 3.5–3.6 and Appendix C
found: 2026-12-26
---

## Statement

PROVED (radix widened here). Number states $0,\ldots,n$, $n\ge1$, source $0$ on level 0, return state $n$ on level $L-1$, $L\ge2$. Each ordinary edge $(i,a,j)$ goes up exactly one level with arbitrary integer update $a$. At the source allow $[0,R]$, at the return state allow $y\le0$, elsewhere any integer. The only downward edges add $r$ from a finite nonempty set of nonnegative integers with maximum $R$, returning from $n$ to 0 if $y+r\ge0$. Fix $x,z\in[0,R]\cap\mathbb Z$.

CHECKED variant. Choose $A=\max(1,R,\max |a|)$ (ignore an empty edge set), $M=16(L+1)(A+1)$, $H=M^{n+1}$, $B=(4L+1)H$, $s_0=0$ and $s_i=M^i$ otherwise. Source-to-source reachability is equivalent to walking from $x$ to $z$ in $[0,B]$ using any sequence of the increments
\[
2H+s_j-s_i+a,\qquad (2L+3)H-s_n,\qquad -B+r
\]
over the corresponding edges and returns.

## Why it works

Forward, each ordinary step telescopes to the level and state encoding plus the signed value. The test reaches $B+y$ and the negative move lands at $y+r$.

CHECKED. Split an arbitrary walk after each negative move. It restarts in $[0,R]$. Each positive move exceeds $H$, so a completed block has at most $4L$ positives. If it has $k$ ordinary moves and $t$ tests, their sum is in $[B-2R,B]$. The discrepancy from $(2k+(2L+3)t)H$ is at most $4L(M^n+A)$, less than $H-2R$. Thus $2k+(2L+3)t=4L+1$, forcing $t=1,k=L-1$. The state sum minus $s_n$ is divisible by $M$ and has magnitude at most $2R+kA<M$, so vanishes. Each state coefficient has magnitude below $M$ and successive reduction gives unit flow to $n$. Acyclic layering makes it one path. Reorder it before the test. Positive partial sums cannot overshoot the original pre-return endpoint. No final positive suffix can end as low as $z$.

## Limits

The lower endpoint in the paper's (2) can be equality if both the starting value and the shortfall are $R$. The argument above uses a closed interval. Magnitudes are exponential in the state count, with polynomial bit length. Arbitrary tests along the reordered path would invalidate decoding. I did not reconstruct the entire game reduction.

## Tried on

- Yang–Mills mass gap (2026-12-26) — ARGUED, no direct use seen. The decoding depends on additive order-independence. Exchanging two noncommuting link factors can change a longer Wilson word.
