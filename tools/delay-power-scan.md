---
name: Excess matched-filter power over delay windows
does: Aggregate a broad response to an imperfect chirp template with an explicit covariance correction.
use_when: A local track crossing persists under time shifts and no single lag gives a reliable match.
kind: other
field: Signal detection
status: tested-only
checked: Codex derived the finite-window variance and checked independent and identical limits
source: https://arxiv.org/pdf/2612.40252v1 §II equation (5) pp. 7–9, Appendix B pp. 26–28, tests pp. 15–20
found: 2026-12-26
---

## Statement

PROVED · For a fixed bank of unit-norm delay templates \(h_j\), assume noise responses \(\rho_j\) form a centered proper complex Gaussian vector with \(\mathbb E\rho_i\bar\rho_j=2G_{ij}\), \(G\) their Hermitian Gram matrix. For any fixed contiguous window \(W\) of length \(N\),
\[
 Y_W=\sum_{j\in W}(|\rho_j|^2-2),\quad
 \mathbb E Y_W=0,\quad
 \operatorname{Var}Y_W=4\sum_{i,j\in W}|G_{ij}|^2.
\]
ARGUED · Scan positions and widths for the largest standardized \(Y_W\). Equation (5) uses \(2\sqrt{N/Q_{\rm id}}\) in the denominator with a common large-window approximation. For exact individual normalization set \(Q_W=N/\sum_{i,j\in W}|G_{ij}|^2\). The search advantage is tested only.

## Why it works

Nearby delays can move the crossing along the chirp while retaining appreciable local power. Sum powers after removing the noise floor. Prefix sums make each window cheap after filtering. CHECKED · Gaussian pairing cancels the product of the means and leaves \(4|G_{ij}|^2\). For stationary overlaps \(G_{ij}=g_{i-j}\) the Gram sum is \(N+2\sum_{k=1}^{N-1}(N-k)|g_k|^2\). Thus the effective count \(NQ_W\) is \(N\) for orthogonal templates and one for identical templates.

## Limits

Unit variance per window does not calibrate the maximum, establish detection or validate a recovered full track. Correlated trials require a search-level null calibration. I did not rerun the injections or test non-Gaussian backgrounds.

## Tried on

- Yang–Mills (2026-12-26) · ARGUED · Could flag a broad tail in a numerical diagnostic only. Reject a claimed bound immediately if it needs Gaussian Wilson observables or interprets an optimizer maximum as a confidence limit. No proof use seen.
