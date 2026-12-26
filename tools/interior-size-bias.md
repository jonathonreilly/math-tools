---
name: Size-biased completion from the open simplex
does: Recover the whole ranked mass partition from interior factorial measures without estimates at the faces.
use_when: Distinct marked components can be counted only when they leave a positive fraction of mass unused.
kind: local-to-global
field: Probability and analytic number theory
status: proved
checked: CHECKED by Codex by normalizing the triangular density and deriving an L1 truncation bound. The prime asymptotics are not checked.
source: From interior statistics to the full law https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/The-Poisson-Dirichlet-Law-for-Prime-Predecessors-September-24-2026/build/sections/08-poisson-dirichlet.tex#L14-L227
found: 2026-12-26
---

## Statement

PROVED for the predecessor law. CHECKED abstract version. Let random finite lists of positive masses sum to one, padded by zeros when sorted. For every fixed \(d\), suppose that for every continuous compactly supported \(f\) on \(D_d=\{t_i>0,\sum t_i<1\}\), the expected sum of \(f\) over ordered distinct **indices** tends to
\[
 \int_{D_d} f(t)\frac{dt_1\cdots dt_d}{t_1\cdots t_d}.
\]
Extend tests by zero off the domain. Then the decreasing lists converge in law in \(\ell^1\) to the decreasing rearrangement of \(B_i=U_i\prod_{j<i}(1-U_j)\) for independent uniform \((0,1)\) variables. This is the Poisson–Dirichlet law of parameter one.

## Why it works

Draw without replacement proportional to remaining mass. The probability of a specific ordered sample is \(\prod_i t_i/(1-\sum_{j<i}t_j)\). On interior tests this cancels the singular numerator of the factorial density, leaving \(\prod_i(1-\sum_{j<i}t_j)^{-1}\). The map from the first \(d\) uniforms to \(B_i\) has triangular Jacobian equal to the reciprocal density. So the interior limit already has mass one. A compact cutoff of mass \(1-\epsilon\) excludes escaped mass, even samples exhausted before draw \(d\).

Expected undrawn mass tends to \(2^{-d}\). Sorting a sublist and padding it gives a coordinatewise lower bound on the sorted full list, hence the \(\ell^1\) error equals the undrawn mass. Apply this on both sides to any bounded 1-Lipschitz test, giving limiting truncation cost at most \(2^{1-d}\). The paper uses coordinate estimates. The norm version follows by this same ordering argument.

## Limits

Convergence at only one order cannot justify removing the tail. Lists totaling less than one need normalization or a dust analysis. A limiting draw density integrating to less than one leaves the boundary unresolved. Equal masses on different indices count separately.

## Tried on

- Yang–Mills (2026-12-26, ARGUED, no direct use). Normalized transfer weights do form partitions, but the prediction is diffuse and would conflict with the desired near-vacuum concentration. The first size-biased draw tests this immediately by its limiting mean \(1/2\), which is the expected sum of squares.
- Random spatial permutations (2026-12-26, ARGUED, untested). For the conjectured Poisson–Dirichlet statistics of long cycles, check the recovered fraction of mass before normalizing. Microscopic cycles can leave dust.
