---
name: Bounding a localized differential by a connective norm lift
does: Force a unit to be hit on a finite page from a fixed-point zero and an underlying unit.
use_when: An infinite localized spectral sequence has dubious convergence but one class can be tested before completion.
kind: bound
field: Equivariant stable homotopy
status: proved
checked: Codex checked the connectivity inequality, exact-couple indexing and exponent arithmetic. Genuine norm and fixed-point inputs were not reproved.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/The-Kervaire-Invariant-Problem-at-the-Prime-Three-September-24-2026/paper.pdf §2.6, null lift and finite Euler bound, applied in §§4.3 and 5.9
found: 2026-12-22
---

## Statement

**PROVED** in the following setting. Let \(K\) be a cyclic group of order \(3\) or \(9\), \(H\le K\) of order three, \(\lambda\) a faithful complex line viewed as a real plane and \(a_\lambda\) its sphere Euler map of degree \(-\lambda\). Let \(R\) be a genuine \(K\)-spectrum with connective underlying spectrum, \(z\in\pi_V^K R\) for a real representation \(V\) of dimension \(m\). Suppose its geometric \(H\)-fixed image is zero **as a genuine \(K/H\)-class**. Given a genuine map \(R\to E\) into a cofree ring spectrum such that multiplication by the image of \(z\) is an underlying equivalence, \(a_\lambda^d=0\) in \(E\) whenever \(2d>m\).

In a multiplicative skeletal tower suppose the actual Euler map lifts in filtration two, has symbol \(a\) there, and powers lift multiplicatively. If \(a^d\) is nonzero at \(E_2\) and the localized \(E_2\) unit is nonzero, the unit after inverting \(a\) is hit by length at most \(2d\), improved to \(2d-1\) if even lengths vanish. This conclusion concerns finite pages only.

## Why it works

**CITED** isotropy separation and geometric fixed-point equivalence. Every nontrivial subgroup contains \(H\), so vanishing there lifts \(z\) through \(EK_+\wedge R\). On a free cell of dimension \(q\ge0\), the group after multiplication is the underlying group of \(R\) in degree \(m-2d-q<0\). Induct on cells and use compactness of the representation sphere. This proves \(a_\lambda^dz=0\). Map forward and cancel since an underlying equivalence of cofree spectra is genuine.

**CHECKED.** In a decreasing tower \(F^s\), with symbol map \(j_s\), cumulative boundaries at page \(r\le s+1\) are \(j_s\ker(\pi_*F^s\to\pi_*F^{s-r+1})\) by deriving the exact couple \(r-1\) times. A lifted symbol has no outgoing differential while present. A null image at zero thus forces an incoming by length \(s\). Apply at \(s=2d\), then localize. If localization already killed the unit, the bound was met earlier.

**PROVED** way to obtain \(z\). In the norm \(N_e^K MU\), take the degree-52 coefficient of \(x^{27}\) in the strict orientation change between the identity label and a generator of \(H\). Norm that coefficient and apply the counit, giving \(V=52\rho_K\) for the real regular representation. On geometric fixed points the counit first folds labels in each \(H\)-coset. The change is then the identity before taking the residual norm. In the height-six target that coefficient has unit residue by the valuation computation in §2.1, so the product of its conjugates is a unit. This gives \(d=79,235\) and lengths at most \(157,469\), respectively. I did not independently verify the formal group action or norm comparison.

## Limits

A zero after forgetting the residual action is insufficient. For groups with other minimal subgroups the lift can involve nonfree isotropy. A zero localized page alone cannot exclude a detector coming from an actual class. Use [directed matching](forced-arrows.md) to distinguish the direction of death.

## Tried on

- **ARGUED — Yang–Mills (2026-12-22), no use identified.** The argument needs an actual annihilating power and an exact filtration. A small correlation or a transfer contraction does not supply such a power.
- **PROVED — height-six prime-three detection (2026-12-22), worked in §§4–5.** Once degree and character restrictions leave one possible hit within the bound, its coefficient is forced nonzero. The respective final unit hits are at 105 and 313.
