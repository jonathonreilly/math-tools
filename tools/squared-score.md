---
name: Squaring a residual against an integration-by-parts score
does: Turn an approximate local score representation into a second-order error for a second moment.
use_when: A first-order norm bound is insufficient but two derivative expectations are much more accurate.
kind: bound
field: Lattice field theory
status: proved
checked: Codex checked the algebra and the projector contact term by hand. The nonlinear transport bounds on pp. 65–74 are not verified.
source: https://zenodo.org/records/25653821/files/03_Center_Flux_and_Peaked_Weights.pdf?download=1 (Paper III pp. 74–75, (P5) and the subsequent energy calculation)
found: 2026-12-26
---

## Statement

PROVED. Let \(D\) be a divergence-free smooth real vector field on a compact manifold without boundary for the reference volume. Tilt it by \(e^{-S}\) and normalize. For smooth real \(B,S\) set \(Y=DS\). If \(\|B-Y\|_2\le\eta,\ |\mathbb E DB-a|\le r,\ |\mathbb E DY-b|\le s\), then
\[
 -2r-s\le\mathbb E B^2-(2a-b)\le2r+s+\eta^2 .
\]

## Why it works

CHECKED. Integration by parts gives \(\mathbb E FY=\mathbb E DF\). Apply it to both terms in \(2BY-Y^2\), leaving the exact positive remainder \(\mathbb E(B-Y)^2\).

PROVED application. For a color at a face or bond \(p\), approximate its scaled imaginary component by a transported variation of the action. The linearized response is \(P(\mathbf1_p-J_p)\), with \(P=dd^*\Delta^{-1}\) the orthogonal projection onto exact forms at nonzero frequencies and \(J_p\) a smoothed unit mass on scale \(M\). The derivative contacts are its value at \(p\) and its squared norm. The diagonal symbol sums the directional squared differences for the selected indices divided by their total over all directions. Averaging by symmetry gives \(1/2\) both for an edge in two and a face in four dimensions. If the smoothing multiplier satisfies \(C_N(1+M|k|)^{-N}\) bounds, its contribution to either integral is \(O(M^{-D})\) in dimension \(D\). This matches a residual of size \(O(M^{-D/2})\) only after squaring.

## Limits

ARGUED. The source has to prove stationarity of the transported direction under its own variation. A configuration-dependent vector field can have nonzero divergence, changing the score. Small residual without accurate derivative contacts is insufficient.

## Tried on

- Yang–Mills (2026-12-26). ARGUED. Worth testing on the coupling derivative of the cubic defect. With six plaquettes per site and the normalized action, differentiating brings a factor \(96D^4\) multiplying the difference of mean losses. Test whether a common score makes the two residual squares and contact errors cancel to order \(D^{-4}\) or better after integration. A uniform fixed-order inverse-coupling error alone fails. The leading projection is abelian too. Open.
