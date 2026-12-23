---
name: Binomial sequences stable under random summation
does: Choose a random height law so that discrete integration preserves the sequence distribution conditional on a nonzero result.
use_when: A process either passes an innovation through or accumulates it, and the conditional error law must agree.
kind: construction
field: Finite-field probability
status: proved
checked: CHECKED by Codex by triangular inversion and solving the height balance including the atom at zero.
source: https://github.com/anthropics/crypto-notes/blob/a9d52cd52f439085d5bcb306a8c318cd258878e9/notes/000027-ekex-against-memory-attackers/tex/correctness.tex#L22-L34 dialogues lemma, proof on errors
found: 2026-12-22
---

## Statement

**PROVED** in the error calculation of 000027. **CHECKED** equivalent normalized form. Over \(\mathbb F_p\) take the infinite basis sequences \(B_s(l)=\binom{l+1}{s}\bmod p\) for \(l\ge-1\). A random sequence of height \(h\ge1\) is \(\eta_l=\sum_{s<h}u_s B_s(l)\), with independent uniform lower coefficients and leading coefficient uniform nonzero. Height zero is identically zero. Write \(q=1/p\). For \(0<\rho<1\) choose
\[
 \gamma=\frac{\rho(1-q)}{1-\rho q},\qquad
 P(h=0)=1-\gamma,\qquad
 P(h=j)=\gamma(1-\rho)\rho^{j-1}\quad(j\ge1).
\]
Let \(G_{-1}\) be independent uniform and \(G_l=G_{l-1}+\eta_l\) for \(l\ge0\). Conditional on being nonzero as sequences, \(G\) and \(\eta\) have the same law. Their nonzero probabilities are \(1-q(1-\gamma)\) and \(\gamma\) respectively.

## Why it works

Pascal differences give \(u'_{s+1}=u_s+u_{s+1}\), with \(u_h=0\) and \(u'_0=G_{-1}\). This is triangular and preserves the last nonzero coefficient. At height \(h>0\) the output is uniform of height \(h+1\). At zero it becomes a uniform constant, nonzero with probability \(1-q\). Its positive masses are therefore \((1-\gamma)(1-q),\,\gamma(1-\rho),\,\gamma(1-\rho)\rho,\ldots\). Solving for constant ratio \(\rho\) yields the formula. The coefficients give distinct infinite sequences since the initial binomial matrix is unit triangular in every characteristic.

## Limits

Reduce integer binomial coefficients after evaluating them. Division by \(s!\) can fail in the field. Finite prefixes may look zero at positive height. Conditioning on a zero observation at one time is a different event. Uniform additive noise at the initial point is essential.

## Tried on

- **Yang–Mills (2026-12-22) · ARGUED.** No use seen. A finite-field difference law stable after conditioning does not supply a positive transfer spectrum or physical scale.
