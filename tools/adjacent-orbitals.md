---
name: Projecting a contact annihilator onto an empty orbital
does: Controls an adjacent occupation product despite destructive interference in a three-boson contact channel.
use_when: A positive square mixes two monomials with different initial occupation counts.
kind: bound
field: Fractional quantum Hall theory
status: proved
checked: Codex · Checked the occupation projections, coefficients and cancelling vector. No verification of the global matrix certificates.
source: https://arxiv.org/abs/2612.41373 §V.B Lemma 3, pp. 33–34, §V.C equation (79)
found: 2026-12-26
---

## Statement

**PROVED.** For bosonic annihilators $a_0,a_1,a_2$ of orthonormal modes, $n_i=a_i^\dagger a_i$, and any vector $g$ in a fixed finite particle sector, take unnormalized expectations in $g$. Write $A_i=\langle n_i\rangle$, $B=\langle\binom{n_0}2\rangle$, $C=\langle\binom{n_0}3\rangle$, $D=\langle\binom{n_0}2 n_1\rangle$, $Q=(a_0^2 a_2+\sqrt2 a_0 a_1^2)/\sqrt6$. For any integer $k\ge1$,
\[
 \langle n_0 n_1\rangle\le
 2D+\tfrac{k+1}2(A_0-2B+3C)+\tfrac{21}{40k}A_2+\tfrac{63}{2k}\|Qg\|^2 .
\]

## Why it works

**CHECKED.** For $n_0\ge2$ use $n_0\le2\binom{n_0}2$. On $P_1$, where $P_j$ projects to $n_0=j$, bound $n_1\le(k+1)/2+n_1(n_1-1)/(2k)$ by consecutive integer roots. Pay for $P_1$ by $n_0(n_0-2)(n_0-3)/2$. For the factorial moment use
\[
 a_0a_1^2P_1g=\sqrt3 P_0Qg-2^{-1/2}a_0^2a_2P_2g .
\]
The last term costs at most $\sqrt{A_2}$ in norm. Squaring with Young parameter $1/20$ gives coefficients $21/20$ and $63$.

## Limits

$\sqrt2|2,0,1\rangle-|1,2,0\rangle$ is killed by $Q$ but has positive pair expectation. One cannot drop the other controls. In the paper displacement averaging turns this into a constraint on relative modes of the spectators of an extracted triple. The final gap uses further rational certificates.

## Tried on

- Yang–Mills (2026-12-26) — **ARGUED, no direct use.** A spin-network label would need a comparable lowering relation and a bound on the other channel independent of the representation cutoff.
- Laughlin parent-Hamiltonian gap — **ARGUED, open as a transfer.** Derive the analogous projection for the two-body contact. Reject if a cancelling vector survives all available lower moments.
