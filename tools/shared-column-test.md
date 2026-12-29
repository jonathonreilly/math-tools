---
name: Sharp comparison of exponential row sums under common errors
does: Certifies a strict ordering under box uncertainty while charging each shared column factor only once.
use_when: A normalized score is a positive row sum and row and column energies enter additively in its exponent.
kind: comparison
field: Mathematical chemistry
status: proved
checked: CHECKED by Codex by constructing the minimizing corner and deriving the shared-parameter relaxation. The chemical model and Lean code were not replayed.
source: https://doi.org/10.5281/zenodo.25652725 §4.2 pp. 16–17 Lemma 4.8 and Theorems 4.9–4.11
found: 2026-12-26
---

## Statement

PROVED. Let \(t_{ij}>0\) be a finite table, \(\beta>0\). Put \(R_i=\sum_j t_{ij}e^{\beta(Z_i-G_j)}\), \(\sigma_i=R_i/\sum_l R_l\). For distinct rows \(i,k\), allow independent errors \(|Z_l|\le u_l,\ |G_j|\le v_j\) for finite nonnegative radii. Then \(\sigma_i>\sigma_k\) everywhere iff
\[
\sum_j \min(e^{-\beta v_j}d_j,e^{\beta v_j}d_j)>0,\qquad
d_j=t_{ij}e^{-\beta u_i}-t_{kj}e^{\beta u_k}.
\]
If \(Z_l=z_l\cdot\delta,\ |\delta_h|\le\epsilon_h\), while \(|G_j|\le v_j\) may depend on the same vector, the same test with
\(d_j=t_{ij}\exp(-\beta\sum_h|z_{ih}-z_{kh}|\epsilon_h)-t_{kj}\)
is sufficient.

## Why it works

CHECKED. Drop the common positive denominator. The minimum of \(R_i-R_k\) first pushes the two rows to opposite corners. Then each column multiplies its **signed difference** by a common factor. Choose \(G_j=v_j\) for a positive difference and \(-v_j\) for a negative one. This realizes all minima at once. For coupled shifts factor out \(e^{\beta Z_k}\) before bounding the contrast. In the paper the shifts in activation barriers cancel endpoint interpolation terms and expose exactly this table.

## Limits

Independent bounds on whole rows can lose exact column cancellation. With coupled shifts, the proposed corner can be infeasible, so a failed sufficient test need not reverse the order. Equality at the independent minimum defeats strict robustness.

## Tried on

- Yang–Mills (2026-12-26), ARGUED, open. Put \(e^{0.01} Z(2D)\) and \(Z(D)^{16}\) over the same link variables by rewiring the periodic seams. Test whether cellwise integration leaves just shared multiplicative errors. A bulk-only approximation with fixed error per cell can still swamp the signed difference. See coverage for the exact one-sided error test and a seam obstruction.
