---
name: Tilted Fourier bound with dependent signs
does: Turn bounds on joint sign moments into an integrable lower-tail bound for a lattice sum of independent blocks.
use_when: Within-block coordinates are dependent, odd-order terms matter and a scalar Chernoff estimate loses a prefactor.
kind: concentration
field: Probability and Fourier analysis
status: proved
checked: CHECKED by Codex by inversion on the even lattice and by separating the first two terms. No numerical quadrature checked.
source: https://github.com/anthropics/crypto-notes/blob/a9d52cd52f439085d5bcb306a8c318cd258878e9/notes/000025-kem-from-constant-noise-lpn/tex/failure.tex#L135-L150 transform and lower-tail formulas
found: 2026-12-22
---

## Statement

**PROVED** in 000025 for 64 signs. **CHECKED** for even \(d\ge2\). Let \(R=\sum_{i=1}^d X_i,\ X_i\in\{-1,1\}\) with arbitrary joint law, \(\gamma=ER\), and \(G_j\ge\sum_{|A|=j}|E\prod_{i\in A}X_i|\). Let \(S\) sum an integer number \(P\ge1\) of iid copies of \(R\). For even \(s\), \(\alpha>0,\ z=\alpha+i\theta,\ C=\cosh z,\ B=\sinh z\), set
\[
 U(z)=|C|^{d-1}|C-\gamma B|+\sum_{j=2}^d G_j |B|^j|C|^{d-j}.
\]
Then
\[
 \Pr(S\le s)\le {e^{\alpha s}\over1-e^{-2\alpha}}\,
 {2\over\pi}\int_0^{\pi/2}U(\alpha+i\theta)^P\,d\theta .
\]


## Why it works

Expand \(\prod(C-X_iB)\), keeping the constant and linear terms together before taking absolute values. Fourier inversion of the tilted mass at a point on \(2\mathbb Z\) uses period \(\pi\). Modulus is symmetric by conjugation, giving the half interval. Sum the bounds over \(s,s-2,\ldots\). The squared factors are
\[
 |C|^2=\cosh^2\alpha-\sin^2\theta,\quad |B|^2=\sinh^2\alpha+\sin^2\theta,\quad
 |C-\gamma B|^2=(\cosh\alpha-\gamma\sinh\alpha)^2+(\gamma^2-1)\sin^2\theta .
\]
This gives an interval upper sum by bounding each factor at its own worst endpoint. If \(\gamma\) ranges in a known interval use both endpoints by convexity of the square.

## Limits

Bounding the whole product only at endpoints can miss an interior maximum. Taking absolute values before grouping the first moment loses cancellation. Independence across blocks is essential for the power. For small \(\alpha\) the geometric prefactor can dominate.

## Tried on

- **Yang–Mills (2026-12-22) · ARGUED.** Test a conditional partition into disjoint blocks with center signs. Conditional independence could allow different factors in place of the common power. First check whether the moment bounds remain useful after conditioning and whether a finite sign observable sees the needed transfer modes. No such bridge was found.
