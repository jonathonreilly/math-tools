---
name: Skew insertions in a positive transfer kernel
does: Bounds arbitrary signed sums of antisymmetric observables and removes their conditional means on the tail.
use_when: The layer transfer matrix factors through a tensor product and surface relative entropy is small.
kind: concentration
field: Statistical mechanics
status: proved
checked: CHECKED by Codex via Schatten Hölder and entropy with exterior-dependent signs.
source: https://hexagonmath.org/2612.07648v1 §§2–3.1, equations (5)–(9), Lemmas 3.1–3.2, pp. 3–4
found: 2026-12-28
---

## Statement

**PROVED.** On an even \(L^d\) torus of nearest-neighbor unit \(O(N)\) spins (\(N\ge2,d\ge1,\ L\ge4,\beta>0\)), let \(P_L\) be the zero-field law with positive exponential dot-product bonds. Across each successive pair of layers choose disjoint translates of a fixed finite transverse patch \(D\), independently of the choices at other steps. Write
\[
k_D(s,t)=\prod_{x\in D}e^{\beta s_x\cdot t_x}
=\langle\phi_D(s),\phi_D(t)\rangle,\quad
F=\langle\phi_D(s),A\phi_D(t)\rangle/k_D(s,t)
\]
with the tensor product of features \(\bigoplus_{j\ge0}\sqrt{\beta^j/j!}\,s^{\otimes j}\) and any bounded real skew-adjoint \(A\). For arbitrary fixed coefficients \(|a_z|\le1\),
\(\log E_{P_L}\exp(\epsilon\sum_z a_z F_z)\le C\epsilon^2 L^d\)
for small real \(\epsilon\), uniformly in choices and \(L\). For an infinite Gibbs state invariant by even translations, its conditional law given the exterior tail is almost surely symmetric on every pair of adjacent layers under exchange.

## Why it works

**CHECKED.** Replace each kernel by the one with \(e^{\epsilon a_z A}\) inserted in the inner product. The minimum of the original is positive and the log ratio is \(\epsilon a_z F_z+O(\epsilon^2)\) uniformly. Disjointness combines these into a single orthogonal \(U_j\) per step. With \(B\) integrating the layer features times the square root of its intralayer weight, Schatten Hölder gives
\[
|\operatorname{Tr}\prod_{j=1}^L B^*U_j B|
\le\prod_j\|B^*U_j B\|_L\le\|B\|_{2L}^{2L}.
\]
The last expression is the unmodified partition function.

For any fixed exterior the cube conditional law has entropy \(O(L^{d-1})\) relative to the torus by the boundary energy difference. Take each sign from its own conditional expectation. The entropy inequality bounds the sum of absolute expectations by \(O(L^{d-1}/\epsilon+\epsilon L^d)\). Average and condition down to the tail. A positive-density disjoint grid per parity makes each averaged absolute tail mean zero by sending \(L\) to infinity then \(\epsilon\) to zero. Antisymmetrized polynomial tensors divided by \(k_D\) are dense in continuous antisymmetric tests, giving the symmetry.

## Limits

**CHECKED.** Constants depend on \(D,\beta,A\), through both the feature norm and the kernel minimum. This controls exchange-odd tests. It does not control even fluctuations or the rate of decay of the two-layer correlations.

## Tried on

- **Yang–Mills (2026-12-28), CHECKED in two examples.** [Two based plaquettes](skew-plaquettes.md) survive gauge projection with a uniform variance bound, but miss pairs of opposite center charges. [A winding rotation](winding-feature.md) changes charge and has exponentially small antipodal response. **ARGUED, open.** Test a larger family first for coverage of the charge sectors and then for loss of signal under normalization. The trace comparison itself works for Abelian groups.
