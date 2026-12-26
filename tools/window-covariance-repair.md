---
name: Positive repair of an interval noise covariance
does: Converts small forbidden Pauli covariance entries to a normalized local Kraus map with a diamond-norm error bound.
use_when: Discarding distant terms can destroy positivity, and joint support matters.
kind: comparison
field: Quantum information
status: proved
checked: CHECKED by Codex by the two-by-two repair, trace renormalization and a periodic obstruction.
source: https://hexagonmath.org/2612.08193v1, §4 The local positive cone, appendix The baseline range-dependent distance, first two subsections
found: 2026-12-26
---

## Statement

PROVED. On an open $N$-qubit chain let $C\succeq0$ have trace one on the nonidentity Pauli words, with $\Phi_C(X)=\sum_{u,v}C_{uv}P_u X P_v$ in the unscaled Pauli basis. A decomposition into traceless Kraus operators each supported inside a single interval of length $r$, $1\le r\le N$, exists iff $C_{uv}=0$ whenever the joint support of $u,v$ does not fit one interval.

For general $C$ restrict to words individually fitting such a window, padding by zero, obtaining $C_0$. Let $E$ consist of the forbidden entries of $C_0$, $a=\sum|C-C_0|$, $b=\sum|E|$ (entrywise sums), $q=1-\mathrm{Tr}(C_0)$, $R_{ii}=\sum_j|E_{ij}|$ with $R$ diagonal. For $t=1-q+b>0$, $D=(C_0-E+R)/t$ is local, positive and trace one, and
\[
\|\Phi_C-\Phi_D\|_\diamond\le
(a+2b+\|\Phi_C\|_\diamond |b-q|)/t .
\]

## Why it works

Allowed starting positions of windows form intervals. Eliminate the earliest right endpoint. All remaining neighbors share that start, so Schur elimination creates no forbidden fill and produces a local positive rank-one term. CITED this uses chordal positive decomposition. CHECKED each unordered forbidden pair contributes a positive two-by-two block to $R-E$ with eigenvalues $0,2|E_{ij}|$. Its diagonal trace summed over pairs is $b$. Each Pauli sandwich has diamond norm one. Bound $t(\Phi_C-\Phi_D)$ before dividing, retaining the term from $t-1$.

## Limits

Strength one does not imply channel normalization. CHECKED on a three-site ring of two-site windows the three singleton words are pairwise compatible, but the rank-one covariance of their equal superposition cannot decompose into two-site vectors. Open intervals matter. No estimate here on how fast the forbidden entries decay.

## Tried on

- Yang–Mills (2026-12-26) — ARGUED worth testing on an open slab after choosing a finite gauge-invariant operator basis. Price the seam separately and count all forbidden entries before taking a continuum limit. A volume-growing sum or a nonchordal compatibility graph kills this version. The periodic counterexample rules out naive wrapping. Open for a slab.
