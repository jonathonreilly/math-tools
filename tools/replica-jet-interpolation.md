---
name: Interpolating positive replica jets by additive layers
does: Realizes arbitrary finite lists of phase derivatives and a commutator value without leaving strict physical parameter balls.
use_when: A proposed invariant uses finitely many scalar phase probes and the allowed stack size is unbounded.
kind: counterexample
field: Quantum many-body theory
status: proved
checked: CHECKED by Codex by the highest pole, the nonzero-node interpolation and the origin obstruction.
source: https://hexagonmath.org/2612.08187v1, Sections Exact finite transcript interpolation and Other transcripts, appendix Positive-real replica Hermite interpolation
found: 2026-12-26
---

## Statement

PROVED. For $a,b>0$, $a^2+b^2+g^2<1$ put $u=\mathrm{atanh}(a),v=\mathrm{atanh}(b)$,
\[
F_{r,s}=\frac{\tanh(ru)\tanh(sv)}{1+a\tanh(ru)+b\tanh(sv)},\quad
\phi_{r,s}=-\arctan(g F_{r,s}),\quad J=2guv.
\]
For any finite list of distinct $(r,s,p,q)$ with real $r,s>0$ and integers $p,q\ge0$, any real prescribed values of $\partial_r^p\partial_s^q\sum\phi_{r,s}$ and $\sum J$ are attained by a finite collection of these layers. The sums are over one common stack. The paper implements the responses with a finite-depth product-phase construction of gap 2 on its registered sequence of cuts. Phases observed on the circle are reductions of the real lifts.

## Why it works

PROVED in the paper, the local circuit uses anticommuting Pauli strings $P,Q$ with reduced state proportional to $I+aP+bQ+giPQ$. At $g=0$ the responses are zero. For independence of the tangent functions expand in $v$. With $A=1+\tanh(u)\tanh(ru)$ the top pole in the coefficient of $v^{2k+1}$ is $(-1)^k\tanh(ru)s^{k+1}A^{-k-1}$. CHECKED at $u=i\pi/(2(r+1))$ for the largest $r$, only that group has a pole, and the largest $p$ raises its order by $p$ since $\partial_r A\ne0$. Thus a dependence annihilates every $s^{k+1}$ by derivative evaluations. Hermite interpolation at nonzero nodes forces all those coefficients to vanish. Descend in $p,r$ and remove $2uv$. Choose independent evaluation columns, invert locally within the open balls, then repeat a realization of the target divided by a sufficiently large integer.

## Limits

CHECKED at the excluded origin $\partial_r\partial_s\phi=-guv=-J/2$. Stack size and dimension depend on the data. Neither overlap magnitudes nor smoothly displaced cuts are matched. I did not verify all gates or the infinite-volume ground-state construction.

## Tried on

- Yang–Mills (2026-12-26) — ARGUED a warning about finite probes. Wilson partition functions retain positive magnitudes and consistency across boxes. A phase-only interpolation cannot refute the proposed trace bound. Reject this analogy for any test using full positive moments.
