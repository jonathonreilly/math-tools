---
name: Centering valuations in a projective collision bound
does: Controls concentration of the unit part of a random pairing by projective small-ball estimates without bounding radial spread.
use_when: Random scalar products mix a wide valuation range with a narrow angular distribution.
kind: concentration
field: Non-Archimedean probability
status: proved
checked: CHECKED by Codex by conditioning on the shared column and splitting the centered difference at scale s.
source: https://hexagonmath.org/2612.07642v1 §4.4, equations (4.4)–(4.5), pp. 14–15
found: 2026-12-28
---

## Statement

**PROVED mechanism, CHECKED finite-scale form.** Let \(W,Z\) be independent nonzero vectors over \(\mathbb Q_p\) with sup norm, and let \(W'\) be an independent copy. Write hats for division by the power of \(p\) at the minimum coordinate valuation, \(\operatorname{un}(x)=p^{-v_p(x)}x\) for nonzero scalars. Set
\(H(a)=\sup_{\|u\|=1}\Pr(|u^T\hat Z|_p\le p^{-a})\)
and \(B(a)=\Pr(\|\hat W\wedge\hat W'\|\le p^{-a})\), using the maximum of the two-by-two minors. For integer \(s\ge1\) and a fixed unit class modulo \(p^s\), let \(P\) be the probability that \(W^TZ\ne0\) has unit part in that class. Then
\[
P^2\le2H(s)+B(s/3)+(2s+1)H(2s/3).
\]

## Why it works

**CHECKED.** Jensen conditional on \(Z\) gives a collision with \(W'\). Normalize both rows and the column first, which leaves the unit parts unchanged. Put \(q=v_p(\hat W^T\hat Z)-v_p(\hat W'^T\hat Z)\). If \(|q|>s\), some normalized pairing is smaller than \(p^{-s}\). Otherwise the congruence gives \(|(\hat W-p^q\hat W')^T\hat Z|_p\le p^{-s}\). For \(q\ne0\) the row norm is at least one. For zero it dominates the wedge norm by taking the wedge with \(\hat W'\). Exclude the small wedge event, then normalize and union bound over the \(2s+1\) possibilities for \(q\) with the rows fixed.

## Limits

**CHECKED.** No moment bound on either radial valuation is needed. A concentration estimate for directions is needed. In the paper those estimates come from stationary projective regularity and coupling, which I did not verify. A proper subfield can obstruct the multilinear step over extensions.

## Tried on

- **Yang–Mills (2026-12-28), ARGUED.** No direct application. The closest test would ask if random color directions have uniform small-ball bounds after conditioning on a shared environment. Without independence even the collision estimate changes.
