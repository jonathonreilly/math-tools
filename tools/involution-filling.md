---
name: Small fillings through a cellular involution
does: Transfers a filling threshold to the orbit complex in characteristic two with dimension-dependent loss.
use_when: Averaging over the symmetry is impossible and fixed cells have separate fillings.
kind: local-to-global
field: Homological coding theory
status: proved
checked: CHECKED by hand here, both exact sequences and an explicit loss recurrence
source: https://arxiv.org/pdf/2612.41411v1 §VI, Theorem 9, p. 46
found: 2026-12-26
---

## Statement

PROVED. Let \(C\) be a based chain complex in degrees \(0,\ldots,m\) over a field of characteristic two, with boundary columns of weight at most \(d\), and \(\tau\) a chain involution permuting each basis. Set \(u=1+\tau,\ I=uC,\ Y=C/I,\ S=\ker u/I\). Count support in the original, paired-sum, orbit and fixed-cell bases respectively. For \(0\le i\le m\), suppose every cycle of weight at most \(w\) fills with weight at most \(L\) times its weight in \(C\) in degrees \(\ge i\) and in \(S\) in degrees \(>i\). In degree \(i\) assume only existence of fillings in \(S\) up to \(w\). Then degree-\(i\) cycles in \(Y\) fill up to weight \(w/D_i\).

CHECKED sufficient constants for \(L,d\ge1\). Start \(D_{m+1}=B_{m+1}=1\). Descend to \(i\) using
\[
 A_j=2L(1+dB_{j+1}),\quad D_j=\max(2LD_{j+1},1+dA_j),\quad B_j=A_j+L(1+dA_j).
\]
Only \(D_i\) is claimed in the last degree.

## Why it works

Use \(0\to I\to C\to Y\to0\) and \(0\to S\to Y\to I\to0\). For an \(I\)-cycle of weight \(h\le w/D_j\), fill in \(C\) at cost \(2Lh\). Its projected filling is a cycle one degree higher in \(Y\). Fill that with cost \(2LB_{j+1}h\), lift cellwise, subtract its boundary. The result lies in \(I\) at cost \(\le A_jh\). For a \(Y\)-cycle map into \(I\), fill as just shown, lift to \(Y\), then fill the remaining fixed-cell cycle of weight \(\le(1+dA_j)h\) in \(S\). This gives the recurrence.

## Limits

Fixed cells have the induced differential modulo pairs. The loss can grow rapidly with dimension. This check covers neither the long expansion argument supplying input fillings nor arbitrary group quotients.

## Tried on

- Yang–Mills (2026-12-26) — ARGUED, no direct use. A mod-two filling of a centre-flux chain supplies no Wilson activity bound.
- Quantum locally testable codes (2026-12-26) — ARGUED, untested. Check the smallest fixed-cell cycle first. The lemma supplies small-cycle filling, only one of the needed estimates.
