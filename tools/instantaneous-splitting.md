---
name: Two-hub obstruction to a Feller realization
does: Exclude every locally compact Feller embedding by forcing a point evaluation to split.
use_when: Fast states lose their starting location instantly but retain a random destination.
kind: counterexample
field: Markov processes
status: proved
checked: Codex checked the first-jump limit and the compactification argument by hand
source: https://arxiv.org/abs/2612.34790 §6.1 and Theorem 6.5, pp. 21–25
found: 2026-12-22
---

## Statement

PROVED. Use states \(a,b,\ell_n\) for \(n\ge1\), masses \(1/3,1/3,4^{-n}\) respectively and undirected conductances \(c_{ab}=1,\ c_{a\ell_n}=c_{b\ell_n}=2^{-n-1}\), zero otherwise. Jump rates are conductance divided by starting mass, up to any common positive time factor. There is no injective embedding into a locally compact Hausdorff space \(S\) with matching transition laws at all positive times and a Markov semigroup preserving \(C_0(S)\) and converging pointwise there to the identity as time decreases to zero.

## Why it works

CHECKED. Hubs have bounded exit rates, preventing explosion. In unscaled time a leaf waits an exponential time of rate \(2^n\), then chooses a fair hub. At fixed \(t>0\), conditioning on this wait gives \(P_t f(\ell_n)\to(P_t f(a)+P_t f(b))/2\) for bounded tests. Continuity in time at a hub follows by the small probability of a jump in a short initial interval. Take a convergent subnet of embedded leaves in the one-point compactification (or \(S\) if compact). Continuity of \(P_t f\), then the zero-time limit, would make evaluation at the limit equal the hub average on all \(C_0\) tests. At infinity evaluation is zero. At a finite point it is multiplicative, whereas the average fails on a function separating the hubs and its square.

## Limits

This excludes a particular continuity property. Bounded continuous tests on the discrete topology and ordinary positive-time transition laws still make sense. I did not check the paper's eigenfunction asymptotics.

## Tried on

- ARGUED — Yang–Mills (2026-12-22), no direct use. A warning for arguments that compactify boundary states and silently assume strong continuity at added points. Test a proposed limit on both a separating observable and its square.
