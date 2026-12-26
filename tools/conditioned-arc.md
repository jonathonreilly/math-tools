---
name: Common separator law after conditioning on a rare connection
does: Contract ratios of two arm probabilities uniformly in exterior data by exposing a shared outermost arc.
use_when: Absolute mixing errors dwarf a small denominator and an interface separates the two ends.
kind: decay-and-gaps
field: Planar percolation
status: proved
checked: Codex checked the conditioning weights and the oscillation estimate
source: https://hexagonmath.org/2612.08036v1 §5, Changing the inner end, Ratio mixing
found: 2026-12-26
---

## Statement

**PROVED** On the nearest-neighbor right half of the square lattice let \(\Lambda_n=[0,n]\times[-n,n]\) in lattice sites. Fix integer \(u\ge1\) and nonempty \(A,B\subset\Lambda_u\). A datum \(\Theta\) fixes all edges other than those internal to \(\Lambda_n\) and any nonempty target \(T\) outside that box. Internal edges are independent fair bonds. Let \(I_n\) be the closed interval hull over data with positive denominator of
\[
 r_\Theta=P_\Theta(A\leftrightarrow T)/P_\Theta(B\leftrightarrow T).
\]
For \(n=8^{j+1}u,\ j\ge0\), \(\min I_n>0\) and \(\max I_n\le(1+C(u/n)^c)\min I_n\) for universal positive \(C,c\).

## Why it works

**PROVED** In the half-annulus from \(m\) to \(2m\), expose the outermost open arc from upper to lower boundary on the vertical axis, and the annulus edges on its exterior. Call this record \(w\) and the arc \(\gamma\). The interior remains fresh. Let \(b_\gamma\) be the interior chance of \(B\) hitting the arc, \(k_w\) the exterior chance given the record of reaching the boundary of \(\Lambda_{8m}\) from the arc, and \(p\) the chance of \(B\) reaching the boundary of \(\Lambda_m\) internally. The conditional law of the record given \(B\leftrightarrow T\) at scale \(8m\) dominates
\(c_1 P(w)b_\gamma k_w/p\), independent of the target data. A common outer connection factor cancels. **CITED** RSW and positive association give this lower bound and a positive lower bound on its total mass.

**CHECKED** Reveal from outside. Ratios average under the denominator-conditioned law. On the shared record they equal the ratio of the two interior hitting probabilities. Residual ratios, including the no-arc case, belong to \(I_m\). Removing common mass \(\alpha\) reduces the width by a factor at most \(1-\alpha\). The initial crossing comparison bounds \(\max I_{8u}/\min I_{8u}\) uniformly. Iterating gives the result.

## Limits

The separator must be discoverable without sampling its interior. An unconditional chance of separation alone is insufficient. I did not check the paper's conformal outer-boundary comparison.

## Tried on

- **ARGUED** Yang–Mills (2026-12-26). Try a common distribution for coarse boundary records under two positive seam partition functions after weighting by the denominator. First test overlap on gauge-invariant records, including electric flux. Disjoint sectors or overlap tending to zero kill uniform contraction. Even constant overlap needs a bound on the initial ratio and a nonabelian input. Open.
