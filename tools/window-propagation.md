---
name: Restarting weighted propagation on physical time windows
does: Converts random one-window bounds into exponential spatial decay at a cost exponential only in the number of windows.
use_when: Long-time exponential weights deteriorate and a maximum over spatial blocks grows with the volume.
kind: decay-and-gaps
field: Stochastic quantization
status: proved
checked: CHECKED by the reader for the path sum and a conditional-expectation version.
source: https://arxiv.org/pdf/2612.37339 §4.4 Lemma 4.11 pp. 36–37 and Appendix A.2 (A.15)–(A.17), Proposition A.7(ii) pp. 43–44
found: 2026-12-26
---

## Statement

PROVED (independent-window version). Let $B$ be a finite metric space of blocks, $\phi_z$ nonnegative multiplication contractions on an $L^2$ space with $\sum_z\phi_z^2=1$. For random linear propagators $J_j$, $1\le j\le q$, assume pathwise for all inputs
\[
\|\phi_z J_j(\phi_w f)\|\le K_j(z)e^{-\gamma d(w,z)}\|\phi_w f\|,
\]
with $\gamma>0$, nonnegative vectors $K_j$ independent between windows and $\mathbb E K_j(z)\le M$. For possibly random $G$ with deterministic bounds $\|\phi_w G\|\le c_w$, set $\Sigma=\sup_z\sum_w e^{-\gamma d(w,z)/2}$. Then
\[
\mathbb E\|\phi_zJ_q\cdots J_1G\|
 \le M^q\Sigma^{q-1}\sum_w c_w e^{-\gamma d(w,z)/2}.
\]

## Why it works

CHECKED. Insert the square partition, bounding $\|\phi_w^2 f\|$ by $\|\phi_w f\|$. Each path visits one output block per window. Take expectations before summing. Independence can be weakened to $\mathbb E[K_j(z)\mid K_1,\ldots,K_{j-1}]\le M$ by peeling the last factor. Reserve half of each distance exponent for endpoint separation, sum the rest one vertex at a time. The source resets weights around every output block and dominates each cost by a constant raised to a local restart count depending only on that window's noise.

## Limits

Uniform marginal first moments alone fail (repeat one heavy-tailed multiplier). A supremum over all spatial blocks before averaging can cost the volume. I did not verify the singular scalar equation estimates that produce the restart counts or the CITED log-Sobolev input.

## Tried on

- Yang–Mills (2026-12-26) — ARGUED. Open, worth trying together with local-tilt-cone. Follow the response to a bounded local gauge-invariant tilt. Use blocks of fixed physical diameter and time windows of fixed physical duration. Test the conditional estimate for one window on transverse perturbations, including fields near flat connections. If $M\Sigma$ diverges while the physical relaxation rate stays fixed, the resulting cone gives no uniform exponent. The relaxation input must distinguish weak U(1).
- Dynamic critical behavior of spin systems (2026-12-26) — ARGUED, untested. First check for conditional tails under a bad incoming state.
