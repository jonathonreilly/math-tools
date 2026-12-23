---
name: Fourier discrepancy after interval coarsening
does: Bound total variation after observing a linear graph through coordinate partitions using one weighted sum over dual frequencies.
use_when: The joint distribution is singular before coarsening and counting observable outcomes loses exponentially.
kind: comparison
field: Harmonic analysis on finite groups
status: proved
checked: CHECKED by Codex by summing normalized character coefficients directly. No parameter averages or application constants replayed.
source: https://github.com/anthropics/crypto-notes/blob/a9d52cd52f439085d5bcb306a8c318cd258878e9/notes/000007-verified-ml-dsa/writeup/5-proofs.tex#L45-L59 Simulation of attempts, Fourier bound | https://github.com/anthropics/crypto-notes/blob/a9d52cd52f439085d5bcb306a8c318cd258878e9/notes/000001-threshold-ml-dsa/README.md related tests referenced by 000007
found: 2026-12-22
---

## Statement

**PROVED** in 000007 for its interval views. **CHECKED** product-partition version. Let \(q\ge2\), \(A:(\mathbb Z/q)^m\to(\mathbb Z/q)^n\) a matrix, \(b\) fixed. Independently sample \(X_i\) uniformly in nonempty \(D_i\subseteq\mathbb Z/q\). Compare \((X,AX+b)\) with \((X,U)\), \(U\) independent uniform. Record only each coordinate's cell in a fixed partition of its support (use all \(q\) residues for output coordinates). Index all coordinates by \(j\). Let \(L_j\) be the support size, \(r_j\) the total number of cyclic intervals needed for its cells, summed over cells. Set
\[
 B_j(t)=\begin{cases}1&t=0,\\
 \min(1,r_j/(L_j|\sin(\pi t/q)|))&t\ne0.\end{cases}
\]
The total variation distance of the recordings is at most
\[
 \tfrac12\sum_{0\ne v\in(\mathbb Z/q)^n}
 \prod_{i=1}^m B_i((A^Tv)_i)\prod_{h=1}^n B_{m+h}(v_h).
\]

## Why it works

Relative to the independent law the graph has density \(q^n1_{y=Ax+b}\). Expand it as a sum of characters. The zero frequency cancels. For one cell its normalized character sum is bounded by its probability, or by the number of intervals divided by \(L_j|\sin(\pi t/q)|\), using the geometric series. Sum absolute values **over cells before multiplying out the coordinates**. This gives the two bounds in \(B_j\) without a separate factor for the number of joint outcomes. The source handles extra conditioning and compares two laws through a third. Its larger bound should not be replaced by this special case without checking those steps.

## Limits

The nonzero sum may exceed one. Exact coordinate readings, low frequencies or many modes with small dual image destroy the gain. Partitions depending on other coordinates need a new argument. An average over random \(A\) does not certify a particular \(A\).

## Tried on

- **Yang–Mills (2026-12-22) · ARGUED, open diagnostic.** Test a coarse boundary observable before attempting a full trace. A replacement by SU(2) matrix coefficients must retain tensor contractions and representation dimensions. First compute the cost of summing one nontrivial representation over boundary cells. If taking absolute values already removes every signed gain or the sum grows with boundary area, drop this route. A few coarse observables need not see all excitations.
