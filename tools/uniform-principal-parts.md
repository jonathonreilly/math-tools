---
name: Uniform Laurent estimate by a residue obstruction
does: Control constant Laurent coefficients independently of pole order and flat character.
use_when: A formal normal form produces compatible meromorphic jets and flat characters approach the identity.
kind: bound
field: Complex geometry
status: proved
checked: Codex checked the normalized Stokes contradiction given the forms and their convergence
source: https://arxiv.org/abs/2612.34962 §2.3, Proposition 4.1 and §4.2, pp. 5–7 and 15–25
found: 2026-12-22
---

## Statement

PROVED. Let \(Y\) be a connected smooth closed positive-dimensional hypersurface in a connected compact Kähler \(X\). Its normal line \(N\) is unitary flat. No \(N^m,\ m>0\), is the restriction of any unitary flat line on \(X\). Use a finite tubular coordinate cover \((z_j,w_j)\) with \(Y=\{w_j=0\}\), base balls \(U_j\), common normal disc radius, charts extending past the closures, and \(dw_j|_Y\) parallel unit conormals. Use an inner cover \(U_k^*\Subset U_k\) so above \(U_j\cap U_k^*\) fixed small normal discs in chart \(j\) lie in both charts with \(|w_k|\ge c|w_j|\), \(c>0\).

There exist \(C,\rho>0\) depending only on these fixed data. Extend any nontrivial unitary flat line \(E\) on \(Y\) by tubular retraction. In parallel frames with transitions \(\epsilon_k=\tau_{jk}\epsilon_j\), take meromorphic \(q_j=P_j+h_j+O(w_j)\) with poles only on \(Y\), \(P_j=\sum_{\ell=1}^\nu p_{j\ell}(z_j)w_j^{-\ell}\), and \(\tau_{jk}q_k-q_j=O(w_j)\). Then
\[
\max_j\sup_{U_j}|h_j|\le C\max_j\sup_{U_j,\ |w_j|=\rho}|P_j|
\]
for every finite \(\nu\).

## Why it works

If the estimate fails, normalize the inner constants and drive principal parts small on shrinking circles. Compactness gives a limiting parallel section. The highest actual pole forces \(E=N^{-m}\). Remove from its small character the part extending over \(X\). The residual form \(b\ne0\) has normalized limit \(v\) perpendicular to restrictions of global holomorphic one-forms. Pair it by Serre duality with the residue of a simple-pole form. Patch the jets times deformations of that form. The order-one overlap error cancels its pole.

CHECKED conditional on this construction. With \(\omega=\pi^*(\bar b-b)\), \(B=(d+\omega\wedge)A\) smooth and \(dB=-\omega\wedge B\), integration on a tube gives \(\int_{\partial}\omega\wedge A=-\int_{\rm tube}\omega\wedge B\). After division by \(\|b\|\), uniform \(B\to0\) forces a zero boundary pairing. The circle residue gives absolute value \(2\pi\) by the chosen normalization.

## Limits

This estimate concerns compatible principal parts. Arbitrary small Čech coboundaries lack the residue test. The Hodge deformation, vanishing inputs and global reduction to hypersurfaces were not independently verified.

## Tried on

- ARGUED — Yang–Mills (2026-12-22), no direct use. The transverse character and nonzero residue have no identified lattice counterparts.
