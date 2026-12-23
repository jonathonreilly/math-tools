---
name: One bridging piece tests the content of a gas representation
does: Constructs a gas realizing any three prescribed moments with a small connected difference.
use_when: A theorem promises local factors for each observable pair separately and only matches normalized expectations.
kind: counterexample
field: Constructive field theory and formal theorem design
status: proved
checked: Codex enumerated the eight configurations and verified the uniform price choice against the Lean source. No kernel replay.
source: https://github.com/marikgoldstein/qed3-mass-gap/blob/ae798153b56caf21b5efdfac843fa8aeece07744/lean/Paper/PaperRgas.lean#L230-L240, gas_of_rate lines 365–413 and theoremA_iff_rate lines 476 ff. https://github.com/marikgoldstein/qed3-mass-gap/blob/ae798153b56caf21b5efdfac843fa8aeece07744/paper/mass_gap_abelian_higgs_3d.pdf §2.3 p. 8.
found: 2026-12-22
---

## Statement

**PROVED** Use the gas conventions below. Fix $\mu,\nu,\kappa,\eta,\epsilon>0$ with $\mu\le1$, $K\ge1$, integers $0\le D<d$, $R\ge2d+1$. Given complex $\alpha,\beta,\gamma$ and nonnegative $c_a,c_b$ with
\[
 |\alpha|\le c_a,\quad |\beta|\le c_b,\quad
 |\gamma-\alpha\beta|\le c_ac_b\,\epsilon e^{-\kappa(2+d)},
\]
there is a gas on the cubic three-torus of side $R$ with four labels per site, precision $I$ (hence floor $\mu$, ceiling 1 and inverse bounded by $Ke^{-\nu d_1}$), no pins and partition sums
$(Z_\varnothing,Z_a,Z_b,Z_{ab})=(1,\alpha,\beta,\gamma)$.

Take singleton marks at $0,de_3$ and one ordinary piece $p$ supported on both sites, of connecting length $d$ and price $w=\epsilon e^{-\kappa(2+d)}$. Given the marks, sum over presence or absence of $p$. Join chosen objects when supports are at $\ell^1$ distance at most $D$. Multiply one factor per connected component and integrate over the normalized Gaussian. Assign singleton mark factors $\alpha,\beta$, the three-object factor $\gamma-\alpha\beta$, and zero to every other component.

## Why it works

**CHECKED** Without $p$ the four values are $1,\alpha,\beta,\alpha\beta$. With $p$ only the last survives. Constants have the same absolute integral for every covariance inflation in $[1,1+\eta]$. Each integral is at most the product of prices. The per-site ordinary price weighted by $\exp(\kappa(|{\rm support}|+{\rm length}))$ equals $\epsilon$ at either endpoint.

**PROVED** If the means are bounded by $B$ and the difference by $L e^{-m(d-1)}$ for all $d>D$, take $0<\kappa\le m$ and both prices $\max(1,B,Le^{m+2\kappa}/\epsilon)$. Thus an existential representation with separation-dependent gas follows from the very decay it is meant to explain.

## Limits

**CHECKED** The gas is manufactured from the answers. This tests the logical strength of a specification. It leaves a constructive proof from the action fully intact. No unnormalized partition sum or consistency across insertions or periods follows. I checked the construction, not the entire converse via the cluster library.

## Tried on

- **CHECKED · Four-dimensional Yang–Mills (2026-12-22), worked as a rejection test.** Multiply each original torus partition function by a field-independent $e^{h(D)}$. All three normalized data persist while the pressure defect moves by $16h(D)-h(2D)$. Reject any deduction of that defect from those data alone. The rescaled example tests missing normalization information, not the fixed Wilson action.
- **ARGUED · Constructive QFT (2026-12-22), untested beyond this example.** For proposed local representations of confinement, demand a common source-independent expansion with absolute normalization and compatible period changes. I see no second specific open problem requiring this example.
