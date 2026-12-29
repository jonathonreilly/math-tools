---
name: Purifying the reachable part of a returned covariance
does: Extract a projector from a mixed fixed point and a unitary block matrix by a finite Krylov span.
use_when: A subsystem returns exactly and the other two endpoint covariances are pure.
kind: algebraic
field: Quantum dynamics
status: proved
checked: CHECKED by Codex by a direct eigenvector argument, independent of the paper's Stein series. No regularity claim checked.
source: https://hexagonmath.org/2612.07495v1 — Section on the finite-band regularity boundary, proposition on pure reduction · [TeX 01](../work/01.txt) line 1095
found: 2026-12-27
---

## Statement

PROVED. In finite complex dimensions let \(P_0,P\) be orthogonal projectors, \(0\le F\le I_m\), \(m\ge1\), and \(U=\left(\begin{smallmatrix}A&B\\C&D\end{smallmatrix}\right)\) unitary. Assume
\(U(P_0\oplus F)U^*=P\oplus F\).
Let \(Q\) project onto \(R=\sum_{j=0}^{m-1}D^j C\,\mathrm{ran}(P_0)\).
The same equality holds with \(Q\) in place of \(F\). Moreover \(F-Q\ge0\) and its range reduces \(D\), with \(D\) unitary there and \(B,C^*\) zero there.

## Why it works

The paper iterates \(F=CP_0C^*+DFD^*\), removes the positive homogeneous remainder by trace conservation and excludes a mixed eigenvalue of the minimal solution by spectral projection.

CHECKED. Intertwining gives \(FC=CP_0\) and \(DF=FD\), so \(F|_R=I\), and Cayley–Hamilton gives \(DR\subset R\). Thus \(U\) maps \(\mathrm{ran}(P_0)\oplus R\) into \(\mathrm{ran}(P)\oplus R\). Equality follows from equal ranks by trace. Subtract the projector identity. For \(H=F-Q\), one gets \(BHB^*=0,\ DHD^*=H\). On its range \(D\) is an onto isometry since \(B=0\) there. Unitarity gives the reducing property and \(C^*=0\) there.

## Limits

Pointwise in momentum. A rank jump spoils continuity. Approximate return does not yield a small discarded part, as \(U=I\) leaves arbitrary \(F\) and gives \(Q=0\).

## Tried on

- Yang–Mills (2026-12-27) · ARGUED. No direct use. A Euclidean transfer compression would first have to supply a unitary dilation with exact joint return and a pure endpoint. Spectral truncation alone supplies neither.
