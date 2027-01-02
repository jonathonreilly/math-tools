---
name: Temporal holonomies and the gauge projection
does: Bounds the relative trace error from omitting the gauge projection by a sum over one-line harmonics.
use_when: At fixed coupling the time period grows faster than the logarithm of the spatial volume.
kind: comparison
field: Lattice gauge theory
status: proved
checked: Codex checked the Fourier and conditioning steps and derived a slope error for Wilson boxes.
source: https://doi.org/10.5281/zenodo.25552348 §§3–5 Theorem 4, Theorem 6 and Corollary 7
found: 2027-01-01
---

## Statement

PROVED. Use a finite loopless graph, $N$ vertices, maximum degree $\Delta>0$, time circle $L\ge1$, strictly positive continuous gauge-invariant spatial weight at each slice (same on every slice), SU(2) Wilson time faces with $\beta>0$. Given the spatial links and any fixed subset of time links leaving at least $n\ge1$ free on each line, the density of the line products relative to product Haar lies in
\[
 [(1-\epsilon_n)_+^N,(1+\epsilon_n)^N],\quad
 \epsilon_n=\sum_{j\ge2}j^2 (I_j(\Delta\beta)/I_1(\Delta\beta))^n .
\]
For any gauge-invariant function $F$ of the given variables, fixing all time links arbitrarily changes its mean by at most $\eta_n E|F|$, where $\eta_n=((1+\epsilon_n)/(1-\epsilon_n))^N-1$ for $\epsilon_n<1$. If $T$ is the unprojected symmetric transfer and $P$ the gauge projection, $1\le\operatorname{Tr}(T^L)/\operatorname{Tr}(PT^L)\le(1+\epsilon_L)^N$.

## Why it works

CHECKED. Condition also on all other lines. Each free link has a unit quaternion tilt of strength at most $\Delta\beta$, independently along this line. Its dimension-$j$ transform is unitary times $I_j/I_1$ at this strength, bounded using monotonicity of successive ratios. Multiply transforms, invert using the character expansion, then average back. Reveal line products in order to multiply the density bounds. Gauge transformations place the products on the unspecified seams, so conditioning on them suffices for the gauge-invariant expectation. Take the ratio of conditional and unconditional product densities. At the identity the unconditional density is the trace ratio, bounded below by one by positive spectral decomposition.

## Limits

A function using an entire time line can detect the intervention. The cost grows exponentially in $N$ unless $N\epsilon_n$ is small. Projection removes static charge sectors and leaves the neutral spectrum to be estimated.

## Tried on

- Wilson box test (2027-01-01), CHECKED. For widths $2s$, $N=(2s)^3$, $\Delta=6$, let $\tilde p$ use unprojected traces. Then $-N\log(1+\epsilon_{2s})\le\tilde p-p\le2N\log(1+\epsilon_s)$. Each differentiated log trace divided by its volume is a sum of six mean half traces. Apply the expectation estimate separately to each face, leaving at least $L-1$ free links on each line. Thus $|\tilde p'-p'|/(2sN)\le6(\eta_{s-1}+\eta_{2s-1})$. On every compact coupling interval this tends to zero exponentially, by $\epsilon_n\le\epsilon_1 (I_2/I_1)^{n-1}$ evaluated at the upper endpoint times six. Works with circle Fourier characters as well. The remaining time-gauged chain may still be slow.
