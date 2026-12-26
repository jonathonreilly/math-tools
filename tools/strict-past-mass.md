---
name: Strict-past tests for a mass-biased path
does: Bounds the expected mass of overloaded cells using only tests made before a marked path terminates.
use_when: The terminal mass makes a change of law singular but the expected mass still to arrive has a conditional density.
kind: comparison
field: Random measures and SLE
status: proved
checked: Codex derived the tail identity with finite first successes and checked the role of continuity and the factor two.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/An-exact-Hausdorff-gauge-for-SLE-September-25-2026/An-exact-Hausdorff-gauge-for-SLE-September-25-2026.pdf §4, conditional measure and first visits, §7, past mass and the bad-cell bound, §2, finite tilted law
found: 2026-12-22
---

## Statement

**PROVED** for the canonical SLE mass. **CITED** earlier natural-length decompositions by Field and Zhan. **CHECKED** the following abstraction. On a filtered path space take a nonnegative adapted continuous increasing process $M_t$, $M_0=0$, $M_\infty=\lim M_t$ integrable. Fix a finite marking measure $\lambda(dz)$. For each nonnegative rational $q$ and each event $A\in\mathcal F_q$, assume
\[
 E[1_A(M_\infty-M_q)]=\int P_z^*(A,\ q<T_z)\,\lambda(dz).
\]
Here the stopped laws for fixed $z$ must be consistent on the preterminal histories, use the same nonanticipating tests and give measurable probabilities in $z$. Then for $H>0$
\[
 E(M_\infty-H)_+
 =\int P_z^*(\exists q\in\mathbb Q_{\ge0},\ q<T_z,\ M_q>H)\,\lambda(dz).
\]
Consequently a uniform probability bound $\epsilon$ on the right gives $E[M_\infty\,1_{\{M_\infty>2H\}}]\le2\epsilon\lambda(\text{all marks})$.

## Why it works

**CHECKED.** Sort a finite list of rationals. Partition success by the first $q$ on the list with $M_q>H$. The corresponding event is known at $q$. Apply the premise on each event and sum. Under the stopped law an earlier success is observable whenever a later one is. Exhaust the rationals by nested finite lists. On the original space the first-success remaining amount, set to zero on failure, increases to $(M_\infty-H)_+$ by continuity. On the marked side the existence events increase even though their partitions change. The factor two follows pointwise.

**PROVED** application. For one interior square $Q$, $M_q=\mu_q(Q)$, and $\lambda$ is the initial Green density times area on $Q$. The paper uses the same deterministic convex combinations at all rational times and on a countable dense family of spatial tests. The past measure is supported on the past trace and the conditional future measure on the remaining domain. These disjoint supports give first-visit accounting even when the trace returns. A jump would be supported on the single current point and is ruled out by the nonatomic terminal measure. The remaining conditional Green integral followed by the finite-radius changes of law gives the premise. Thus only the preterminal disk mass has to satisfy a tail bound.

## Limits

Continuity matters. With a jump from zero to one at time one, take a single mark with termination at one. The premise holds with unit marking mass yet the right side is zero for $H=1/2$. An arbitrary version of a terminal functional need not be a valid preterminal test. I did not verify every measurable version used in the paper's restart construction.

## Tried on

- **ARGUED · Yang–Mills (2026-12-22) · no direct use.** A trace-weighted exceptional set by itself supplies neither a continuous increasing mass nor its conditional remaining density. Discrete jumps large relative to the threshold defeat the formula. The one-jump example already shows the loss.
- **ARGUED · Exact gauges for random curves (2026-12-22) · untested.** For a scaling limit of three-dimensional loop-erased random walk, test whether the conditional intensity of the remaining natural length generates consistent stopped laws biased toward a point. A one-point mean without the conditional identity is insufficient.
