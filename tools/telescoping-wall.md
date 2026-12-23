---
name: Recurrent walls of zero frequency
does: Turns independent endpoint noise into recurrent finite-volume defects invisible to the empirical limit.
use_when: One wants to separate almost-sure convergence, convergence on sparse sizes and uniqueness under stationary sampling.
kind: counterexample
field: Disordered Ising models
status: proved
checked: CHECKED by hand for the zero-drift specialization, including the run cost and independence across sizes.
source: https://hexagonmath.org/2612.05735v1 §2, straight wall and recurrence arguments
found: 2026-12-22
---

## Statement

PROVED mechanism, CHECKED specialization. On $\mathbb Z^2$ take independent uniforms $U_{xy}$ on $[0,1]$, horizontal bonds $-[1+\delta(U_{x,y+1}-U_{xy})]$ and vertical bonds $+1$, with $0<\delta<1/3$. Minimize $-\sum J_{ij}s_i s_j$ for Ising signs on centered odd tori of side $L=2n+1$, using the original outgoing bond at each site even across the seam. Identify global reversals. Almost surely there is one minimizing pair per size. Its empirical distribution converges locally to a point mass at $s_{xy}=(-1)^x$, the unique pair under stationary joint ground laws. Yet every fixed column supports a single wall infinitely often almost surely. On any one prescribed subsequence with $\sum 1/L<\infty$ the pairs converge locally to the striped pair.

## Why it works

CHECKED. Count unsatisfied magnitudes, half the excess energy over the ideal. Every row needs a defect. With $r$ vertical defects there are at most $r+1$ runs of identical rows, each with a common defective column. Telescoping there costs at least the run length minus $\delta$. Thus $L+r-(r+1)\delta>L+\delta$ for $r\ge1$, excluding bends. A single straight wall is feasible. Its winning column minimizes $U_{x,n+1}-U_{x,-n}$, uniform in location with no ties. The endpoint rows for different radii are disjoint. Apply both Borel–Cantelli lemmas and the independent strong law for the indicators (variance sum weighted by $n^{-2}$ finite). A fixed window sees finitely many columns. In the plane replacing a square by stripes repairs its interior at perimeter cost, forcing zero expected defect density under stationarity.

## Limits

ARGUED. This strips out the paper's machine-dependent pulses. It does not establish the undecidability claim or cover independent bonds. Periodizing the noise before differencing destroys the tie breaker.

## Tried on

- Yang–Mills (2026-12-22). CHECKED as a warning against upgrading frequency to eventual success. The sparse failures do not defeat an infinite-subsequence criterion. No direct Wilson estimate.
- Edwards–Anderson ground-state multiplicity (2026-12-22). ARGUED, open. Test whether an analogous wall stays straight with iid Gaussian magnitudes. The bounded run discrepancy already fails for independent nondegenerate increments.
