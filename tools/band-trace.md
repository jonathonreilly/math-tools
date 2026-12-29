---
name: Localizing a spectral band without paying layer dimension
does: Converts resolvent propagation distance into weighted trace decay with the total band trace as prefactor.
use_when: A small band moves through very large layers and a perturbation has bounded propagation.
kind: bound
field: Spectral theory and reduced group algebras
status: proved
checked: CHECKED by Codex for contour cancellation, the trace multiplier and weight summation. The moving model and its nilpotent realization were not verified.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/A-Torsion-Free-Counterexample-to-the-Kadison-Kaplansky-Projection-Conjecture-September-23-2026/paper.pdf §§8–10, weighted size and localization of identity trace
found: 2026-12-28
---

## Statement

PROVED in the paper for a moving band. In the argument let \(\sum_{i\in\mathbb Z}P_i=I\) be orthogonal layers, \(A=A^*,\ V=V^*\) bounded, \(A=P_J A P_J\) for \(P_J=\sum_{j\in J}P_j,\ 1\le |J|<\infty\). Assume \(P_iVP_j=0\) when \(|i-j|>1\). A circle of radius \(r\) excluding zero from its closed disk bounds \(\|(z-A)^{-1}\|\le C\) on its circumference. Let \(\theta=C\|V\|<1\). Let \(E\) project onto the spectrum of \(A+V\) inside, and let \(\tau\) be a normal semifinite trace in a common von Neumann algebra, \(\tau(E)<\infty\). For \(w_i>0,\ w_i\le w_j B^{|i-j|}\) with \(B\theta^2<1,\ B\ge1\),
\[
 \sum_i w_i\tau(P_iEP_i)\le
 \left(\frac{rC}{1-\theta}\right)^2
 \frac{1+B\theta^2}{1-B\theta^2}\,
 \tau(E)\sum_{j\in J}w_j .
\]

## Why it works

At distance \(k\) from \(J\), the first \(k\) resolvent series terms after left multiplication by \(P_i\) reduce to \(z^{-n-1}P_iV^n\), \(0\le n<k\). Their contour integrals vanish because zero is outside. The remaining norm is at most \(rC\theta^k/(1-\theta)\). Use
\(\tau(P_iEP_i)=\tau(EP_iE)\le\|P_iE\|^2\tau(E)\).
The trace of \(P_i\) may be infinite. CHECKED. Assign each layer to a nearest active index. At most two per positive distance are charged to each. If the prefactor before squaring is at most 4, \(|J|\le2\) and \(B\theta^2\le1/2\), the cost is at most \(96\tau(E)\max_J w_j\).

In the source a finite magnetic representation shifts a second twist by \(-\delta\). This gives a product trace bounded by a constant times \(N[t(\delta-t)]^n\) on \(0<t<\delta\), suppressing both ends as the active layers escape. The finite multiplicity \(N\) must be paid once.

## Limits

A global contour gap and a bound on total band trace are inputs. Uniformity fails at \(B\theta^2=1\) for this summation. Width beyond one requires a corresponding change of distance.

## Tried on

- SU(2) Yang–Mills (2026-12-28) — ARGUED, open. Test a character truncation of one fixed physical slab. The Wilson weight has unbounded representation support. For a weighted resolvent expansion first bound the discarded jumps in a weighted norm with constants independent of mesh. Reject if that norm diverges or if the starting band trace already costs the desired estimate.
- Yang-Mills mass gap (2026-12-29), row 2746, gpt-6.3-astra max, three sessions, author only, not checked. A cutoff in space controls the regularized response with no factor of the area. Without the regularization the inverse moment of the source is unbounded. [Write-up](https://github.com/jonathonreilly/qubit-lattice-axiom-framework/blob/claude/ym4d-hard-route/.claude/science/physics-loops/ym4d-hard-route-20261030/library/astra63-gln-method.md).
