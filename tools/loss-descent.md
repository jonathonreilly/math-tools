---
name: Energy descent by local particle loss
does: Convert unused positive blocks of a squared Hamiltonian into jumps with controlled energy drift and total particle loss.
use_when: A local row decomposition leaves nearby excitations after one removal and the distant part of the square is still available.
kind: decay-and-gaps
field: Quantum many-body theory
status: proved
checked: Codex checked the residual budget, channel normalization and drift by hand. The spin certificate was not replayed.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Uniform-Stability-of-the-Spherical-Laughlin-Gap-October-5-2026/uniform-stability-spherical-laughlin-gap.pdf §§7.1–7.4 and Appendix A, especially A.4
found: 2026-12-22
---

## Statement

**PROVED** in §7 in the following construction. **CHECKED** sufficient criterion, with sums also allowing integrals. In finite dimension write \(H=\sum_g B_g^\dagger B_g\), \(H^2\ge c_0 H+R\) with \(R\ge0\). Let channels with Kraus operators \(K_{g\alpha}\), \(\sum_\alpha K_{g\alpha}^\dagger K_{g\alpha}=I\), obey
\[
 \sum_\alpha K_{g\alpha}^\dagger H K_{g\alpha}\le F_g+\epsilon I,\qquad
 \sum_g B_g^\dagger F_g B_g\le R+\eta H,\qquad c=c_0-\epsilon-\eta>0.
\]
Then \(J_{g\alpha}=K_{g\alpha}B_g\) satisfy
\(\sum J^\dagger J=H,\ \sum J^\dagger HJ\le H^2-cH\).
For the generator \(\mathcal D(O)=\sum J^\dagger OJ-\{H,O\}/2\), the dual state flow satisfies \(E_t H\le e^{-ct}E_0H\). If \([\mathcal N,J]=-r_J J,\ 0\le r_J\le L\) for a self-adjoint number operator, \(0\le E_0\mathcal N-E_t\mathcal N\le (L/c)E_0H\).

## Why it works

**CHECKED.** Sandwich the channel inequality by the rows, sum and retain coefficient one on \(R\). Then \(\mathcal D(H)\le-cH\) and \(-\mathcal D(\mathcal N)=\sum r_J J^\dagger J\). Integrate.

**PROVED** recipe. On the exterior algebra of the spin-\(q/2\) space use pair removals for pair spin \(q-1\). Rotate the highest pair row with Haar measure weighted by \(2q-1\). Reserve the positive four-particle blocks of the square where the coupled pair spin falls at least 23 below its maximum. In the rotated orbital basis, with annihilator \(c_j\) and \(n_j=c_j^\dagger c_j\), compose the two-Kraus channels
\[
 I-n_j+t_j n_j,\qquad \sqrt{1-t_j^2}\,c_j,\qquad j<3M .
\]
Take \(t_j=T(j/M)\) with \(T\) smooth increasing from 0 at 1 to 1 at 3, constant outside, derivatives of positive order \(O_r(\sqrt{1-T})\). On even normally ordered products each occurrence is multiplied by \(t_j\). For \(i+j=b\) the weight \(T(x+z)T(x-z)\), \(x=b/(2M)\), has no linear error. Absorb the quadratic error with \(1-T(x)+M^{-8}\). For \(q\ge30M\) this leaves the original rows \(b>M\) with coefficient one and \(O(M^{-1/2})I\). Rotation sends these rows into the reserve plus finitely many low deficits \(\ell<23\). Their limiting fractions are \(1-\frac12\sum_{k=\ell}^{M-1}2^{-k}\binom{k}{\ell}\to0\). Fix \(M\) first, then take large flux. Each jump loses at most \(3M+2\) particles.

## Limits

**CHECKED.** The infinite binomial sum is 2 by differentiating the geometric series. The paper spends \(c_0=1/50\) down to \(c=1/100\). The reserve and fixed-deficit form bounds are essential. I did not reverify the full localization or the rational four-body comparisons. A factor \(1+\delta\) on an extensive \(R\) can exhaust the margin.

## Tried on

- **ARGUED · Yang–Mills (2026-12-22), failed as a gap shortcut.** For \(H=-\log(T/\lambda_0)\), positivity of the gain term already forces \(H^2\ge cH\). The needed drift in physical units contains the gap. For a trace test the reverse sum \(\sum JJ^\dagger\) can grow with the number of lattice sites on the vacuum. The thermal comparison and rank test gives a separate sufficient condition with \(W=T^D\), \(\sum K_j^*K_j\ge I-P_u\) and \(\sum K_j W K_j^*\le W/3001\). Reject a low-rank \(u\) first. Without a construction independent of the full spectrum this comparison is circular.
- **ARGUED · Stability of fractional quantum Hall phases (2026-12-22), open.** Look for a reserve when several pair channels must be removed at once.
