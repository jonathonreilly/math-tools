---
name: From modular inclusion to exact spectral support
does: Transfers every upper spectral cutoff through a contraction and forces commutation in linearly ordered profile families.
use_when: Boosts rescale two positive generators and a map respects one translated standard real subspace.
kind: comparison
field: Modular theory and quantum field theory
status: proved
checked: CHECKED by Codex for the strip sign, exponential comparison on spectral cores and spectral-bracket argument. Physical wedge identifications and Ward identities not audited.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Scale-and-conformal-symmetry-in-four-dimensional-operational-quantum-field-theory-September-26-2026/main.pdf §2, strip comparison and §3, commuting measure
found: 2026-12-28
---

## Statement

PROVED. Let \(X_i\) be closed real subspaces of complex Hilbert spaces with \(X_i\cap iX_i=0\) and \(X_i+iX_i\) dense. Write \(J_i\Delta_i^{1/2}\) for the closed involution \(x+iy\mapsto x-iy\) on this sum and \(B_i=-(2\pi)^{-1}\log\Delta_i\). Let \(K_i\ge0\) be self-adjoint with \(e^{itB_i}K_ie^{-itB_i}=e^tK_i\) for real \(t\). If a complex linear contraction \(j\) intertwines the two boost groups and \(j e^{iK_1}X_1\subset e^{iK_2}X_2\), then
\[
 \|e^{rK_2}je^{-rK_1}\|\le1\quad(r>0),\qquad
 1_{(R,\infty)}(K_2)j1_{[0,R]}(K_1)=0\quad(R\ge0).
\]
The product in the first formula is everywhere defined. For \(s>0\), \(j\) maps \(\operatorname{Dom}K_1^s\) into \(\operatorname{Dom}K_2^s\) with \(\|K_2^s j\xi\|\le\|K_1^s\xi\|\).

## Why it works

Put \(A=e^{-iK_2}je^{iK_1}\). Real inclusion intertwines the two involutions on the full first domain. Thus \(\Delta_2^{1/2}A\Delta_1^{-1/2}\) extends to \(J_2AJ_1\). Interpolate \(\Delta_2^{iz}A\Delta_1^{-iz}\) on \(-1/2\le\operatorname{Im}z\le0\) by three lines on bounded modular bands. Both boundaries contract. CHECKED. The change \(\zeta=e^{-2\pi z}\) lands in the upper half-plane. For bounded \(K_i\)-band test vectors, boundary uniqueness continues the real expression \(e^{-i\zeta K_2}je^{i\zeta K_1}\) in matrix elements. At \(ir\), use the adjoint domain criterion on the target spectral core and closedness on source truncations. Leakage from \([0,R]\) to \([R+\epsilon,\infty)\) costs at most \(e^{-r\epsilon}\) for every \(r\). Integrate the resulting squared tail inequality with weight \(2sR^{2s-1}\).

A useful consequence in §3 is that a real linear unital map \(g\mapsto h_g\) from a space of bounded real functions containing constants to bounded self-adjoints has commuting range if \(f\le g\) implies \(1_{(a,\infty)}(h_f)1_{(-\infty,a]}(h_g)=0\) for all \(a\). Bracket \(h_g+t h_f\) spectrally by \(h_g\pm |t|\|f\|_\infty I\). Two separated \(h_g\) bands map into disjoint bands of the perturbed operator for small nonzero \(t\). Its cross matrix vanishes, hence so does that of \(h_f\). Let the separation decrease to zero.

## Limits

Quadratic form order does not imply the required order of spectral projections. The upper cutoff alone neither preserves the image of \(j\) nor supplies a positive lower edge.

## Tried on

- Yang–Mills (2026-12-28) — CHECKED obstruction. A nonzero positive \(K\) rescaled by a unitary group through every \(e^t\) has spectrum accumulating at zero. Setting it equal to the proposed gapped Hamiltonian fails. ARGUED. Null generators may still support locality comparisons if the actual boost and inclusion hypotheses can be established.
