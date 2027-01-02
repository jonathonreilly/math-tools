---
name: Detecting all odd moments by local disorder changes
does: Upgrade vanishing magnetization at one vertex to flip symmetry throughout a state.
use_when: A phase is preserved up to symmetry by resampling finitely many random bonds.
kind: rigidity
field: Spin glasses
status: proved
checked: CHECKED by Codex by tensor interpolation for two-point and general nonconstant laws
source: https://hexagonmath.org/2612.07438v1 §4, implication from order to the boundary test, with §2 coupling changes
found: 2026-12-28
---

## Statement

PROVED in the half-plane. CHECKED in this conditional form on any countable connected graph. Let the bonds be independent with nonconstant real laws, $0<\beta<\infty$, and let $\alpha_J$ be a measurable spin law on $\{\pm1\}^V$. For every finite $S$, independently resample just these bonds to obtain $J'$. Assume almost surely $\alpha_{J'}$ is, up to global flip, the normalized tilt of $\alpha_J$ by $\exp(\beta\sum_{e=xy\in S}(J'_e-J_e)\sigma_x\sigma_y)$. If $\alpha_J(\sigma_o)=0$ almost surely at one fixed vertex, then $\alpha_J$ is almost surely flip invariant.

## Why it works

Cancel the cosh factors. With $t_e=\tanh(\beta(J'_e-J_e))$ obtain the zero polynomial identity
\[
 \sum_{B\subseteq S}\Big(\prod_{e\in B}t_e\Big)\alpha_J(\sigma_o\prod_{xy\in B}\sigma_x\sigma_y)=0
\]
almost surely under resampling. The paper deletes lower orders by induction. Independently, conditional on $J$, support contains a two-value grid in every coordinate. Continuity and interpolation kill each coefficient even for discrete disorder. For any odd vertex set $A$, pair the vertices of $A\triangle\{o\}$ and take paths modulo two. The resulting edge product times $\sigma_o$ equals $\sigma_A$. Countability and finite Fourier expansion conclude.

## Limits

The hypothesis on the transported state matters. In the application the symmetric mixture transports and uniqueness of pure decomposition identifies the orbit (CITED pure-state inputs). Constant bonds require a different argument. I did not check every planar surgery in the cluster uniqueness proof.

## Tried on

- Yang–Mills (2026-12-28) — CHECKED by hand, the direct Euclidean density test fails. On a four-dimensional periodic lattice of side at least 4, a local patch admits 80 free $SU(2)$ links with 240 real coordinates seen by at most 216 elementary plaquette traces. Four based loop traces per link detect all coordinates with two noncommuting reference loops. A divergence tangent to the plaquette fibers gives at least 24 independent polynomials invisible under every elementary plaquette tilt. Their reflected norms vanish on separated supports, so this test leaves physical density open. A finite graph repair uses traces of words of length at most three in tree generators. First test whether products of these probes have a total family of continuum states. See [the construction and its limits](../work/2026-12-25/b29/wilson-tests.md).
- Edwards–Anderson ordering in three dimensions (2026-12-28) — ARGUED, open. The interpolation detects order if a metastate can be transported with the required one-point vanishing. It supplies no such vanishing or uniqueness.
