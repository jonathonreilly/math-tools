---
name: Intersecting a closed thin family by diagonal selection
does: Obtain a single measure-one intersection even when the family exceeds the completeness cardinal.
use_when: Rows determine bounded traces and every limit path is an actual row.
kind: logic
field: Set theory
status: proved
checked: CHECKED by Codex on the projection to limit levels and diagonal contradiction. No consistency or preservation proof audited.
source: https://hexagonmath.org/2612.07517v1 — Section on bounded restrictions, projection and selection lemmas · [TeX 23](../work/23.txt) lines 197, 266
found: 2026-12-27
---

## Statement

PROVED. Let \(\kappa\) be regular uncountable, \(\mathrm{cf}(\lambda)=\kappa<\lambda\), and \(\lambda_i\) strictly increasing continuous cardinals cofinal in \(\lambda\), indexed by \(i<\kappa\), with \(\lambda_0>\kappa\). Let \(D=[\lambda]^{<\kappa},D_i=[\lambda_i]^{<\kappa}\). Let \(U\) be a \(\kappa\)-complete fine normal ultrafilter on \(D\), so each cone \(\{x:\xi\in x\}\) is large and a diagonal intersection of large sets \(Y_\xi,\xi<\lambda\), requires \(x\in Y_\xi\) for every \(\xi\in x\) on a large set.

For nonempty \(I\subseteq S^\kappa\), suppose each level of prefixes of length \(i<\kappa\) has size \(<\kappa\), every function with all prefixes present belongs to \(I\), and \(A_f\in U\) for \(f\in I\). On some closed unbounded \(C\subseteq\kappa\), agreement below \(i\in C\) must imply \(A_f\cap D_i=A_g\cap D_i\). Then \(\bigcap_{f\in I}A_f\in U\).

## Why it works

CHECKED. By diagonal closure arrange that \(x\cap\kappa=\delta\) is a nonzero limit in \(C\), closing under predecessors, successor and next club point. Also require \(h(\xi)\in x\) for \(\xi\in x\) where \(\xi<\lambda_{h(\xi)}\). Thus \(x\in D_\delta\). If failure is large choose a failing \(f_x\) there. Each coordinate is constant on a large set by thinness and completeness. These constants form \(g\) whose every prefix occurs by completeness, hence \(g\in I\). Diagonally intersect coordinate agreements and also impose \(A_g\). Agreement up to \(\delta\) contradicts failure.

## Limits

Agreement on earlier restrictions alone misses sets cofinal in \(\lambda_\delta\). A new path outside \(I\) would have no associated large set.

## Tried on

- Yang–Mills (2026-12-27) · ARGUED. No use seen. Ordinary probability measures lack the diagonal closure used here.
- Benhamou–Weltsch selection question (2026-12-27) · PROVED in the paper as the positive selection step, conditional on constructing the rows.
