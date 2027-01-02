---
name: A finite-window commutator witness with a skew probe
does: Force inverse-energy weight below a chosen cutoff from two first moments and a mixed commutator.
use_when: A static response could live at high frequency and a transfer operator has a symmetric part wasting kinetic energy.
kind: decay-and-gaps
field: Many-body spectral theory
status: proved
checked: CHECKED by Codex · checked the ordered-pair normalization and factor of two for the kinetic term
source: https://hexagonmath.org/2612.09604v1 · Finite-Cutoff Spectral Inequalities, single-probe inequality, and Four-Point Contact Control, antisymmetrized moments
found: 2026-12-29
---

## Statement

PROVED (matrix form). In a finite real eigenbasis of a symmetric \(H\) use probabilities \(w_i\) nonincreasing in \(E_i\) and constant at equal energies. For real \(D,A\) put \(Q(C)=\langle[C^T,[H,C]]\rangle\) using these weights. For every \(\omega>0,\ r\in\mathbb R\),
\[
 \sum_{0<E_j-E_i\le\omega}\frac{w_i-w_j}{E_j-E_i}(D_{ij}^2+D_{ji}^2)
 \ge 2r\langle[D,A]\rangle-r^2 Q(A)-Q(D)/\omega^2.
\]
When \(D=D^T\) and \([H_0,G]=eG\) for a real symmetric kinetic part \(H_0\), use \(A=(G-G^T)/2\). The mixed expectation is unchanged from \(G\) and \(Q_0(A)=Q_0(G)/2\) with the same state.

## Why it works

CHECKED. Set \(\lambda=(w_i-w_j)/(E_j-E_i)\) off equality, zero otherwise. Expand \(\lambda(D_{ij}-r(E_j-E_i)A_{ji})^2\). The first moment weight is \(\lambda(E_j-E_i)^2\), which pays for both directions beyond the cutoff. Inside, keep both orientations. Transposition reverses the mixed trace with symmetric \(D\). Since \([H_0,G^T]=-eG^T\), the skew double commutator reduces to \(e[G^T,G]/2\).

## Limits

The interaction term needs a separate bound. The source contracts four-point contact terms before estimating them. I did not verify all contact bounds. No division by \(Q(A)\) is needed, even if it vanishes. At positive temperature transitions need not start in the vacuum.

## Tried on

- Yang–Mills (2026-12-29) · ARGUED · A falsifier for a proposed vacuum gap. Use a gauge-invariant probe and a conjugate transfer on the same normalized Hilbert space. If the right side is nonpositive after optimization the test says nothing. Check first whether interacting contact costs diverge in cutoff units. Untested.
