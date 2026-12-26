---
name: Doubling a Wilson box with half shifts
does: A full log-purity defect below 21/200 bounds the doubled defect by 19/2 times its square.
use_when: All spatial directions must grow at once and half-shifted tori can be read along a second axis.
kind: decay-and-gaps
field: Lattice gauge theory
status: proved
checked: Codex inspected the declaration and checked a different Frobenius-normalized derivation by hand. The reported Lean check was not replayed.
source: https://raw.githubusercontent.com/edwinboston1-svg/Clay-Complete-Yang-Mills-III/ecfd02bb316d5c9abec0ad3da2c6ea2a5952bf52b9373dbe080f7411e0563957/The%20mass%20gap%20of%20four-dimensional%20Yang-Mills%20theory%20from%20the%20Wilson%20lattice%20-%20Edwin%20Boston%20III%20-%202026-12-12.md §§10.2–10.4 and https://raw.githubusercontent.com/edwinboston1-svg/Clay-Complete-Yang-Mills-III/ecfd02bb316d5c9abec0ad3da2c6ea2a5952bf52b9373dbe080f7411e0563957/Aperanton/FifteenDoublesOfABoxAndTheBarOneTenth4D.lean L2133–2156
found: 2026-12-25
---

## Statement

PROVED (Boston). Let $G$ be a compact Hausdorff topological group with normalized Haar measure and $\rho$ a continuous finite-dimensional unitary representation. On a periodic four-dimensional lattice use weight $\exp(\beta\sum_p\operatorname{ReTr}\rho(U_p))$ with $\beta\ge0$, one plaquette per site and unordered pair of directions. Define, for $N\ge1$,
\[
 h(N)=2\log Z(N,2N,2N,2N)-\log Z(2N,2N,2N,2N).
\]
Then $h(N)<21/200$ implies $h(2N)\le(19/2)h(N)^2$. For $h(N)\le1/10$, $(19/2)h(2^jN)\le((19/2)h(N))^{2^j}$ for all integers $j\ge0$.

## Why it works

PROVED. For $k=0,\ldots,3$ take the $N$th transfer power on a section with $k$ sides $4N$ and the rest $2N$. With consecutive powers $Y,X$, $\operatorname{Tr}X^2=\operatorname{Tr}Y^4$ by permutation and $\operatorname{Tr}X\le(\operatorname{Tr}Y)^2$ by positivity along the enlarged side. For each nonzero choice of long-side half shifts, exchanging time with a shifted side makes the shifted trace of $X$ a signed sum of eigenvalues of $Y^2$. Remove the invariant top. The sum of squares of the remaining levels is bounded by the average squared signed sum by character orthogonality. Only the identity shift has an error of first order. This divides the leading quadratic cost by $2^k$.

CHECKED. A scalar test for each step uses the previous ratios $R,Q$ of remaining sum and sum of squares to the corresponding top contribution. Normalize $X$ by its Hilbert–Schmidt norm and write its top as $1-y$. Then with $c=(1+R)^2-1$, $d=Q+Q^2/2$ and $Q\le1$,
\[
 y\le1-1/(1+c),\qquad 2y-y^2\le 2^{-k}[(c+y)^2+(2^k-1)(d+y)^2].
\]
The first inequality selects the small branch at the indicated seed. See the hand table in the 25 December scan §15.

PROVED (Boston §10.4). If $h_{\beta_j}(N_j)\le1/19$, $N_{j+1}=2N_j$, it suffices that $h_{\beta_{j+1}}(N_{j+1})-h_{\beta_j}(N_{j+1})\le1/38$ to keep the $1/19$ bound. The two terms are both evaluated on the enlarged box. Indeed $(19/2)(1/19)^2=1/38$.

## Limits

CHECKED. Neither an arbitrary family of positive operators nor centre-flux projections supply the exchanged traces. No bound on the first box follows. At a smaller threshold one can iterate with a fixed number of doublings even with the cutoff varying. No physical gap follows from box sizes unrestricted in physical units.

## Tried on

- Yang–Mills (2026-12-25) — CHECKED, worked for propagation. With the fundamental SU(2) representation substitute half the conventional Wilson coupling. Five doublings at fixed coupling carry $1/10$ below $1/46$ and six below $1/100$. ARGUED, try a step of $1/4$ in conventional coupling. Then $\log N_j/\beta_j$ tends to $4\log 2$ in those units. Control the signed integrated plaquette difference on the enlarged torus. The actual first-box estimate at large coupling is open. A decoupled neutral photon must remain in the trace.
