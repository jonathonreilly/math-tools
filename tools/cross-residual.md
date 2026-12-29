---
name: Two-state residual control without a spectral gap
does: Convert the symmetric variational energy defect into two squared dual norms, even at degeneracy.
use_when: Two operators have a common form domain and cross-testing their minimizers cancels an unknown energy offset.
kind: comparison
field: Variational spectral theory
status: proved
checked: CHECKED by Codex by deriving the bilinear identity directly on a common form domain.
source: https://doi.org/10.5281/zenodo.25652402 Theorem 6A, parts (1)–(2)
found: 2026-12-26
---

## Statement

**PROVED** for a pair of many-electron Hamiltonians. **CHECKED** abstract version. Let $H_i$ be semibounded self-adjoint with common Hilbert form domain $V$, normalized ground vectors $\psi_i$ and lowest energies $E_i$. Let $a_i$ denote the form of $H_i-E_i$, with $a_i[v]\le M_i\|v\|_V^2$. Put $B=(H_1-H_2)-(E_1-E_2)I$ as a map $V\to V^*$ and
$D=\langle\psi_2,(H_1-H_2)\psi_2\rangle-\langle\psi_1,(H_1-H_2)\psi_1\rangle$.
Then
\[
D=a_1[\psi_2]+a_2[\psi_1]\ge0,\quad
\|B\psi_2\|_{V^*}^2\le M_1a_1[\psi_2],\quad
\|B\psi_1\|_{V^*}^2\le M_2a_2[\psi_1].
\]

## Why it works

**CHECKED.** The ground equations cancel both energy offsets in the sum. Testing $B\psi_2$ against $v$ leaves $a_1(v,\psi_2)$, bounded by $\sqrt{M_1}\|v\|_V\sqrt{a_1[\psi_2]}$. Interchange the roles. For a one-body potential change the measured defect is $-\int(v_1-v_2)(\rho_1-\rho_2)$ even if either minimizing state is not unique.

## Limits

No estimate in the reverse direction or bound on the distance between eigenvectors follows. In particular a perturbation invisible to both vectors has zero defect. I did not check the subsequent quantitative unique-continuation constants.

## Tried on

- Yang–Mills (2026-12-26) · ARGUED. Untested. Compare glued and unglued transfer generators on the same space. Check whether $D$ measures a seam cost of order $D_{\rm box}^3$ even when the change in the winding contribution is small. If so this loses the required uniformity before any coercivity argument.
