---
name: Entropy saving from rare block replacement
does: Halves an entropy charge per accepted edit up to a logarithmic overhead under weak domination.
use_when: A block selected by an optimizer is biased relative to a reference and the edit rate can be tiny.
kind: multiscale
field: Information theory
status: proved
checked: Codex derived the clipped likelihood bound and its dependence on the mixing weight
source: https://hexagonmath.org/2612.05859v1 §§5.3, 6.2–6.3, Lemma 6.2 (16, 19–20)
found: 2026-12-22
---

## Statement

PROVED in the block application · CHECKED formulation. For probability laws \(p,q\) on a countable set and positive reference weights \(u\) (possibly infinite total mass), write \(J(r)=\sum r\log(r/u)\). Assume finite integrable log ratios, \(J(p)\ge-A,\ p(E)\le K\sqrt{u(E)}\) for every set. For \(0<s<1\), put \(r=(1-s)p+sq\), \(B=E_q[(\tfrac12\log(q/u)-\log(1/s))_+]\). Then
\[
 J(r)-J(p)\le s\left[\tfrac12J(q)+A+B+\log(2+K\log(1/s))\right].
\]

## Why it works

CHECKED · Expansion subtracts \((1-s)D(p\|r)+sD(q\|r)\) from the convexity bound. Test \(D(q\|r)\) with \(F=\min(1/s,\sqrt{q/u})\). Then \(E_q\log F=J(q)/2-B,\ sE_qF\le1\). Since \(u(F>t)\le t^{-2}\), tail integration gives \(E_p F\le1+K\log(1/s)\). Tilt \(r\) by \(F\) and apply nonnegativity of divergence. In the paper \(K=O(\sqrt b)\), \(s=2^{-6b}\) and a length tail controls \(B\). This makes iteration affordable after division by \(s\).

## Limits

A large likelihood tail or negative \(J(p)\) can consume the gain. A one-block bound needs a separate data-processing argument to tensorize under dependence. I did not verify the selected-length tail or marginal restoration in §7.

## Tried on

- Yang–Mills (2026-12-22) · ARGUED · Untested. Mix rare block repairs into a comparison measure and compare free-energy cost per repair with its action gain. Kill the approach if the log-likelihood clipping tail is extensive or the output law cannot retain the boundary constraints.
