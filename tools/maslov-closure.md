---
name: Excluding conjugate points by a positive Maslov closure
does: Use one crossing count and ordered end graphs to prove pairwise transversality along a Lagrangian path.
use_when: A family rotates monotonically and its limiting graph slopes can be compared.
kind: rigidity
field: Symplectic geometry and Teichmüller theory
status: proved
checked: Codex checked the closure sign, perturbation and multiplicity count
source: https://hexagonmath.org/2612.08026v1 §7 Spaces of twist vectors along an earthquake, especially §§7.3–7.4
found: 2026-12-26
---

## Statement

**PROVED** (argument abstracted from twist spaces). On \(\mathbb R^{2m}\) in coordinates \((x,p)\) take \(\omega=\sum dp_i\wedge dx_i,\ Z=\{x=0\}\). Let \(V_s\) be a \(C^1\) Lagrangian path for all real \(s\), with positive definite crossing form \(v\mapsto\omega(v,\dot v)\) on \(V_s\) (extend \(v\) along the path). Suppose \(\sum_s\dim(V_s\cap Z)=m\), and for all sufficiently large \(T\), \(V_{\pm T}\) are graphs \(p=K_{\pm T}x\) with \(K_T-K_{-T}\) positive definite. Then \(V_s\cap V_t=0\) for \(s\ne t\).

## Why it works

**CHECKED** Close the path by the straight graph segment from \(K_T\) to \(K_{-T}\). On graphs the form is \(-x^t\dot K x\), so the added arc contributes only positive crossings and misses \(Z\). **CITED** The Maslov index of a loop is independent of reference, and regular crossings contribute their signatures. Against \(Z\) it is \(m\). Against \(V_s\) the crossing at \(s\) alone contributes \(m\). Another crossing would exceed the total. Choose the endpoints away from crossings with \(V_s\), possible by isolation. Equivalently perturb \(s\) off the vertical crossings, since a second positive crossing persists locally.

**PROVED** The paper obtains the count by degenerating a pants decomposition until the test matrix, after multiplication by an inverse intersection matrix, approaches a diagonal of shifted hyperbolic tangents with distinct simple crossing times in uniform \(C^1\).

## Limits

Without strict endpoint order the connector may spend negative index. Mixed crossing signs invalidate the count. I did not rederive the geometric concavity and compactness estimates, or the global uniqueness theorems.

## Tried on

- **ARGUED** Yang–Mills (2026-12-26). A linearized boundary-value family could be tested for conjugate modes only after gauge reduction. A residual gauge zero invalidates strict positivity. No direct pressure application.
