---
name: Static envelope for a driven cycle
does: Bound a common time-averaged flux by the steady flux at independently favorable edge rates.
use_when: A circulation has periodic occupations but no tractable time-dependent invariant law.
kind: comparison
field: Nonequilibrium kinetics
status: proved
checked: CHECKED by hand via a telescoping weighted sum independent of sign propagation.
source: https://doi.org/10.5281/zenodo.25652166 §8.1–8.2, p. 25, II.L and II.U
found: 2026-12-26
---

## Statement

PROVED. Index a cycle modulo \(m\ge1\). Take \(a_i,b_i>0\), a probability vector \(\mu\), and a real \(J\) satisfying \(J\le a_i\mu_i-b_i\mu_{i+1}\) on every edge. Put \(r_i=b_i/a_i\), \(R=\prod r_i\) and
\[
w_i=\sum_{k=0}^{m-1}\frac{\prod_{h=0}^{k-1}r_{i+h}}{a_{i+k}}.
\]
Then \(J\le(1-R)/\sum_i w_i\), attained by \(\mu_i=w_i/\sum w\).

For integrable edge currents \(j_i=k_i^+p_i-k_i^-p_{i+1}\) with \(0\le k_i^+\le a_i,\ k_i^-\ge b_i\) and an absolutely continuous probability path satisfying \(p'_i=j_{i-1}-j_i,\ p(T)=p(0),\ T>0\), the time averages give precisely these hypotheses. All mean currents coincide.

## Why it works

PROVED. Subtract the steady occupations. Excess flow would make a nonpositive occupation difference propagate strictly negative around the cycle, impossible at zero total difference.

CHECKED. Iterate \(\mu_i\ge J/a_i+r_i\mu_{i+1}\) once around. Sum \((1-R)\mu_i\ge Jw_i\) over \(i\). Also \(w_i-r_iw_{i+1}=(1-R)/a_i\). This avoids division by a possibly negative or zero affinity.

## Limits

There need be no physical drive realizing all rate extrema together. Branching spoils equality of edge averages. Existence of an orbit and the paper's formalization were not checked.

## Tried on

- Yang–Mills (2026-12-26). ARGUED. No direct use seen. A periodic transfer trace is a sum over states without a single conserved oriented current. Test any reduction at a vertex with two return channels before using the bound.
