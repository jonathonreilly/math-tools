---
name: Spectral recovery at two depths
does: Recover band dimension and generators from exact matrix samples without choosing a logarithm branch.
use_when: Unknown higher modes contaminate every sample, leading modes can be defective and integer shifts alias frequencies.
kind: algebraic
field: Conformal field theory and inverse problems
status: proved
checked: CHECKED by Codex — checked the singular threshold, shift error and the two depth scales.
source: https://hexagonmath.org/2612.05733v1 — §14, Recovery from ordinary point values, uniform remainder and generator lemma
found: 2026-12-22
---

## Statement

PROVED (generator step in matrix form). Suppose a countable probe array at integer depths $a\ge1$ has entries
$$M_{ij}(a)=x_i^{\mathsf T}B e^{-aH}x_j+E_{ij}(a),\quad
\sup_{ij}|E_{ij}(a)|\le C e^{-(K+\eta)a}.$$
Here $K\ge0$ is fixed, $\eta>0$, $x_j$ span an unknown finite complex space of dimension $R$, $B$ is invertible and $\max\Re\operatorname{spec}H\le K$. Suppose additional column shifts by $e^{-hH}$ or $e^{ihS}$ are available at the same uniform error for small positive $h$, with $S$ another fixed matrix. No diagonalizability is needed. From exact samples the following counts eventually equal $R$, the chosen basis stabilizes and the generators in that basis have error $O(e^{-bn^3})$ for some $b>0$.

## Why it works

At stage $n$ take $a=n^5$ and count singular values of the first $n$ square above $e^{-Ka-n^3}$. Take the first principal square of that size passing the same least-singular-value test, ordered by largest index then lexicographically. For zero rank stop this stage. On that square set $h=2^{-n^3}$ and use $(I-M^{-1}M_T)/h$ and $(M^{-1}M_\theta-I)/(ih)$.

CHECKED. The full error norm is at most $Cn e^{-(K+\eta)a}$. A fixed spanning basis square has inverse norm at most $\operatorname{poly}(a)e^{Ka}$ by Jordan form. Its smallest singular value dominates threshold, while dependent squares fail. The quotient error is $O(h+\operatorname{poly}(a)e^{-\eta a}/h)$. For fitting coefficients return to $a=n^2$, so a fixed exponential undoing cost $e^{O(n^2)}$ still leaves the generator error negligible. Distinct polynomial exponentials admit an invertible finite evaluation grid by linear independence.

## Limits

No stopping certificate. Fixed measurement noise overwhelms the threshold. A uniform error over the growing probe set and spanning on the relevant quotient are real inputs. I did not verify full Virasoro or three-point reconstruction.

## Tried on

- Yang–Mills (2026-12-22) · ARGUED. Untested as a diagnostic for a finite-volume spectral band. An exact probe that misses a symmetry sector makes its eigenvalue invisible. The hypotheses already require a controlled tail. The method does not certify a continuum gap.
