---
name: Universal moving mask by staircase translation
does: Reduce an infimum over arbitrary time-dependent masks to translations of one open set by prescribed paths.
use_when: A local admissibility rule is invariant under integer translations and trials can be localized after choosing the state.
kind: counterexample
field: Dispersive control
status: proved
checked: CHECKED by Codex on the disjoint word placement and both infimum inequalities.
source: https://github.com/long-mathematics/schrodinger-observability/blob/d218d65931150c960519dd1bea356ef6f2c433de/papers/moving-line.pdf §3, Theorem 3, pp. 4–5
found: 2026-12-28
---

## Statement

PROVED. For unit $f\in L^2(\mathbb R)$ write $O_T(f,A)=T^{-1}\int_0^T\int_{A_t}|e^{it\partial_x^2}f|^2$. Let $b(T,\eta)$ be the infimum over such states and measurable moving sets covering at least $\eta\in(0,1]$ of every integer unit cell at almost every time. There exists an open $E_\eta$ with this cell coverage, independent of $T$, such that
\[
 b(T,\eta)=\lim_{n\to\infty}\inf_{\|f\|_2=1}O_T(f,E_\eta+\beta_n(t)),\qquad T>0 .
\]
For $n\ge2$ on each $[j/n,(j+1)/n]$, $j\ge0$, hold $\beta_n=jn$ except in the last $n^{-2}$ time units, then interpolate linearly to $(j+1)n$.

## Why it works

Concatenate every finite word in the countable alphabet of finite unions of open rational intervals inside $(0,1)$ of measure at least $\eta$, including the open cell itself. Use the full open cells elsewhere. CHECKED on holds the translations are integral. Filling all ramps by the line changes observation by at most $(nT+1)/(n^2T)$, giving the lower limit.
 
Fix a trial first. Discard the outside of an integer window $[-L,L]$ of small integrated tail mass. Approximate each cell in measure by the alphabet, choosing the first adequate letter measurably. Truncate to finitely many letters and approximate their time sets by finite interval unions. Absolute continuity of the fixed intensity integral controls the cost. Round time boundaries to the mesh. The windows $[-L,L]-jn$ are disjoint for $n>2L$, so one finite word codes all holds with arbitrary filler. Translate the initial wave by the integer matching that occurrence. This gives the upper limit for every trial.

## Limits

Ramps need not have the same integer-cell coverage. Taking a limit for a single fixed state would change the claim. The reduction does not prove strict positivity, and I did not check the separate Gaussian refocusing argument.

## Tried on

- Yang–Mills (2026-12-28) — ARGUED no direct use. Freely programming the external pattern on independent translates is incompatible with a homogeneous periodic Wilson weight.
- Moving thick detectors on the line (2026-12-28) — PROVED reduction to testing the staircase limit for a common positive duration at each coverage.
