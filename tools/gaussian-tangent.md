---
name: Representing all quadratic derivatives by positive local noise
does: Replace nonlinear jumps at a fixed even Gaussian state without enlarging their fermion patches.
use_when: The target has pairing or lacks translation invariance, so occupation currents alone do not suffice.
kind: comparison
field: Fermionic open systems
status: proved
checked: CHECKED by Codex on the graded product expansion, Wick signs and single linear jump normalization. Gaussian invariance used as cited.
source: https://hexagonmath.org/2612.07505v1 — Positive same-patch realization proposition and quadratic derivatives appendix · [TeX 11](../work/11.txt) lines 338, 463
found: 2026-12-27
---

## Statement

PROVED. For finitely many Majoranas \(\{\gamma_r,\gamma_s\}=2\delta_{rs}\) in an even Gaussian state, each Lindblad jump \(L\) in the algebra of a patch of \(k\) fermion modes can be replaced by linear jumps and a quadratic Hamiltonian on that patch with identical derivatives for all \(\gamma_r\gamma_s\) at this state. At most \(2k\) jumps per parity component suffice. Every Hermitian control likewise has a quadratic representative. For a faithful target and unrestricted control, existence of stationary noise with at least one nonscalar jump on allowed patches is therefore equivalent to existence with linear jumps and quadratic control.

## Why it works

Split parity since cross terms are odd. For parity \(\pi=\pm1\) put
\[
 F_r=\gamma_r L-\pi L\gamma_r,\quad A_r=\pi L^*\gamma_rL-\{L^*L,\gamma_r\}/2,\quad
 M_{rs}=\langle F_r^*F_s\rangle,\quad X_{ra}=\langle\{\gamma_a,A_r\}\rangle/2 .
\]
CHECKED. The adjoint dissipator on \(\gamma_r\gamma_s\) is \(A_r\gamma_s+\gamma_r A_s+F_r^*F_s\). Pair the external Majorana with position \(j\) in an odd monomial. The sign is \((-1)^{j-1}\) from either end, giving \(\dot G=XG+GX^T+M\) for \(G_{rs}=\langle\gamma_r\gamma_s\rangle\). CAR gives \(X+X^T=-\Re M\). All arrays vanish off the patch.

Factor \(M_{rs}=4\sum_\alpha\bar\ell_{\alpha r}\ell_{\alpha s}\). Use \(\sum_r\ell_{\alpha r}\gamma_r\) and \(i\gamma^T(X-X^T)\gamma/8\). The linear graded derivative is \(2\ell_{\alpha r}\). For controls use \(i[K_{\rm even},\gamma_r]\) instead of \(A_r\). Faithfulness makes vanishing \(M\) force every graded derivative zero, hence only a scalar remains. CITED preservation of even Gaussian states by the replacement promotes zero covariance derivative to full stationarity.

## Limits

The original nonlinear dynamics need not preserve Gaussianity. For nonfaithful states a nonzero derivative operator can have zero mean square. Unlike [graded flux](graded-flux.md), this does not require product occupations in a Fourier basis.

## Tried on

- Yang–Mills (2026-12-27) · ARGUED. No direct use. Nonzero connected fourth cumulants already invalidate Wick projection for general cubic test words.
