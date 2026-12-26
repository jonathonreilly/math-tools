---
name: Two transverse cuts for a smoothed insertion
does: Control an operator on all states by four local insertions on a square and an explicit vacuum factor.
use_when: Transfer powers are long, the transverse size is larger, and reflection turns a strip into its adjoint.
kind: decay-and-gaps
field: Six-vertex model and quantum spin chains
status: proved
checked: Codex checked both cuts, the root limit, all powers and the bulk cancellation
source: https://hexagonmath.org/2612.08033v1 §4 One spin between rows, equations under Columns, Rows and The limit
found: 2026-12-26
---

## Statement

**PROVED** (finite part, stated by its contraction hypotheses). For each even width \(w\) take a nonzero real symmetric finite row matrix \(T_w\), \(L_w=\|T_w\|\), and \(Z_{w,h}=\mathrm{Tr}(T_w^h)\). Let \(s\ge1,\ \ell=2s,\ N\ge2\ell\) even. Insert a real one-site matrix \(A\) at a column, and its transpose alternately every \(\ell\) rows. Assume the following tensor contractions for all \(n\ge1\).

- The marked trace \(\mathrm{Tr}[(A^t T_N^\ell A T_N^\ell)^n]\) is \(\mathrm{Tr}(X_n X'_n)\) by a vertical cut isolating the marked column at position \(j=\lceil\ell/4\rceil\) in a strip of width \(\ell\).
- Reflecting each strip computes its squared Hilbert–Schmidt norm. For the blank strip this gives \(Z_{2(N-\ell),2\ell n}\). For the marked strip it gives \(\mathrm{Tr}[(W^tW)^n]\), with \(W=T_{2\ell}^s A' T_{2\ell}^s\) and \(A'\) the simultaneous pair at \(j,2\ell+1-j\) related by reflection. Put \(Z_4=\mathrm{Tr}(W^tW)\).

Then for \(U=T_N/L_N\),
\[
 \|U^sAU^s\|^2\le Z_4^{1/2} L_{2(N-\ell)}^\ell L_N^{-2\ell}.
\]
The source uses six-vertex weights \(a=b=1,\ c=2\cos(\lambda/2),\ 0\le\lambda\le\pi/3\), and spin raising or lowering. Reflection reverses arrows. Evenly many sign changes cancel for the diagonal spin.

## Why it works

**CHECKED** Bound the \(2n\)-th norm power by the trace of the \(n\)-th Gram power. Cyclicity leaves precisely the marked trace times \(L_N^{-2\ell n}\). Apply Hilbert–Schmidt Cauchy–Schwarz at the vertical cuts, then \(\mathrm{Tr}[(W^tW)^n]\le Z_4^n\) in the row direction. Take \(n\)-th roots at fixed widths. The blank root gives \(L_{2(N-\ell)}^\ell\), with no dimension factor left.

Write \(d_w=\log L_w-fw,\ b_w=\log Z_{w,w}-fw^2\). For \(\zeta=Z_4/Z_{2\ell,2\ell}\) the bound becomes
\[
 \sqrt\zeta\exp\{b_{2\ell}/2+\ell d_{2(N-\ell)}-2\ell d_N\}.
\]
The coefficient of \(f\) vanishes exactly. **CITED** The paper uses prior torus asymptotics giving bounded \(b_w\) and \(0\le d_w\le C/w\), and split-edge estimates for \(\zeta\). I did not check those preprints.

## Limits

An extensive pressure limit alone allows growing \(b_w\). A small four-point function on one set of observables need not control the full orthogonal complement of the vacuum. Taking a thermodynamic limit before the root can restore a dimension loss.

## Tried on

- **ARGUED** Yang–Mills (2026-12-26). First try \(N=2\ell\) with the other two spatial periods fixed while cutting. The entire prefactor then reduces to the square root of the normalized unmarked trace. Test if a coarse gauge-invariant insertion makes the marked trace small even after this factor. Reject if the factor diverges, if reflection leaves unmatched gauge indices, or if only a scalar sector is controlled. This bound also permits a photon. No Wilson decay proved.
- **ARGUED** Critical quantum spin chains. It can turn torus correlator estimates into all-state bounds even without termwise information on form factors.
