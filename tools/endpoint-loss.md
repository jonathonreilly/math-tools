---
name: Recovering a concentrated endpoint loss by logarithmic telescoping
does: Identifies the linear mass hidden at zero scale from the surviving fraction of a family of nonlinear recursions.
use_when: Individual decrements vanish but a macroscopic fraction disappears in a shrinking interval of ranks.
kind: multiscale
field: Critical branching processes
status: proved
checked: Codex derived the two-sided squeeze and tested a constant relative decrement by hand.
source: https://doi.org/10.5281/zenodo.25647342 §29.4, equations (179)–(184), pp. 99–100.
found: 2026-12-26
---

## Statement

PROVED (sufficient-input form). Let \(L_{nj}(z)\ge0\) with \(L_{nj}(z)/z\) nondecreasing for \(z>0\). For every \(\lambda>0\) suppose decreasing positive arrays start at \(B_{n1}\to\lambda\) and satisfy
\[
 B_{nj}-B_{n,j+1}=L_{nj}(B_{nj})+e_{nj},\qquad
 \max_j(B_{nj}-B_{n,j+1})+\sum_j|e_{nj}|\to0 .
\]
The arrays and errors can depend on \(\lambda\), the functions cannot. For common cuts \(k_n(s)\) assume
\(\lim_{s\downarrow0}\lim_{n\to\infty} B_{n,k_n(s)}=m\lambda\) with the same \(0<m\le1\). Then for each \(z>0\) the sums \(\sum_{j<k_n(s)} L_{nj}(z)\) have both iterated upper and lower limits equal to \(-z\log m\) in that order.

## Why it works

CHECKED. Prefixes on the indicated segment stay above \(m\lambda/2\) for small fixed \(s\) and large \(n\). Taylor expansion of each log ratio with error bounded by a constant times the squared decrement gives
\(\sum L_{nj}(B_{nj})/B_{nj}=\log(B_{n1}/B_{n,k_n(s)})+o(1)\).
For \(m\lambda>z\) this bounds the normalized sum at \(z\) from above. Taking \(\lambda<z\) bounds it from below. Both converge to \(-\log m\). For \(N\) equal fractional losses \(a/N\) the multiplier tends to \(e^{-a}\), which checks the sign and normalization.

## Limits

A positive surviving fraction and common loss functions are crucial. The paper obtains these recursions by subtracting same-child contributions in Green-function shells. I did not verify all heat kernel bounds, marked-tree tightness or minimax claims.

## Tried on

- Yang–Mills (2026-12-26) — ARGUED, open as a test. Vary a positive probe strength and follow its response through the ultraviolet scales. A scale-independent attenuation would yield an additive log loss. Test monotonicity of relative loss and independence from the initial amplitude first. Bulk counterterms and signed differences do not automatically pass. A linear Gaussian model passes too, so a separate nonabelian gain is required.
