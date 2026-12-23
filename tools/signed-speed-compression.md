---
name: Rank-one Gram compression by signed speed
does: Replace any finite number of real Gram columns by two without increasing second derivative cost.
use_when: The range is a moving line but the internal direction has many components.
kind: construction
field: Matrix curves
status: proved
checked: Codex checked the second derivative decomposition including vanishing speed by hand
source: https://hexagonmath.org/2612.05692v1 Proposition 4.2, pp. 17–18
found: 2026-12-22
---

## Statement

PROVED. On either side of zero let \(G=s^2nn^T\) with \(s>0\) and \(n\) a unit vector, both smooth there. Suppose \(G\) extends smoothly and flatly by zero. For every finite-column real \(C^2\) factor \(CC^T=G\) one can find a two-column \(C^2\) factor with equal Frobenius norms of value and first derivative and no larger norm of second derivative, pointwise. A \(C^2\) extension of the original through zero gives one for the replacement.

## Why it works

Write \(C=snq^T\) with \(q\) unit. Choose a signed \(C^1\) norm \(h\) of \(q'\) by flipping sign at simple zeros on each component outside \(\{q'=q''=0\}\). At the excluded set extend by zero, since \(|h'|\le|q''|\) and the norm vanishes to first order. Integrate \(\phi'=h\), replace \(q\) by \((\cos\phi,\sin\phi)\).

CHECKED. Decompose \(C''\) by projecting each side onto its current line or perpendicular space. Three squared contributions are
\[
(s''-s|n'|^2-s|q'|^2)^2,\quad
|2s'n'+s(I-nn^T)n''|^2,\quad4s^2|n'|^2|q'|^2 .
\]
Only \(|2s'q'+s(q''+|q'|^2q)|^2\) can change. It becomes \((2s'h+sh')^2\), a component square at nonzero speed, bounded also at zero by the derivative bound. Flat values and a \(C^2\) extension force zero jets there.

## Limits

This does not construct the initial finite factor or give a higher derivative comparison. I did not check the separate Hilbert-space existence argument.

## Tried on

- ARGUED — Yang–Mills (2026-12-22), no direct use. A transfer kernel containing excited states need not have rank one, and imposing it would assume away the central estimate.
