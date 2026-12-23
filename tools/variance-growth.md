---
name: Variance growth versus a positive mean
does: Excludes nonconstant positive solutions using a form error tending to zero with no integrability rate.
use_when: Energy forces variance growth and bounded frequency prevents positive mass concentrating on tiny sets.
kind: rigidity
field: Geometric analysis
status: proved
checked: CHECKED by Codex, abstract implication and growth threshold by hand
source: https://arxiv.org/pdf/2612.33155v1#page=11 (§7, Lemma 7.2 and equations (7.9)–(7.11), pp. 11–14)
found: 2026-12-22
---

## Statement

PROVED for positive harmonic functions on complete connected gradient shrinking Kähler–Ricci solitons. CHECKED portable implication from the noncompact base-dimension-at-least-two case. On a tail $t\ge T>0$ take locally absolutely continuous mean $a\ge0$, variance $S>0$, measurable normalized energy $E\ge0$. Suppose for constants $C,c>0,q\ge0$,
$$S\le CE,\quad tS'\ge cE,\quad t|a'|\le\epsilon(t)\sqrt E,\quad \epsilon(t)\to0,\quad S\le Ct^q$$
almost everywhere. For some $B>q/c$ assume $a\ge c_B\sqrt{S+a^2}$ whenever $E/(S+a^2)\le B$, with fixed $c_B>0$. These hypotheses are inconsistent.

## Why it works

CHECKED. $S$ grows at least as $t^{c/C}$, and $|a'|/(\sqrt S)'\le2\sqrt C\,\epsilon/c$. Integrate on a late tail to get $a/\sqrt S\to0$. If frequency exceeded $B$ eventually, $S$ would grow at least as $t^{cB}$. Thus the lower mean bound holds at arbitrarily large levels, a contradiction.

PROVED application. Use probability proportional to $(t-f)_+^2dV$ for shrinker potential $f$, $E$ the corresponding mean of $(t-f)|\nabla u|^2$. Differentiating the centered variance cancels the derivative of the centering. Compactness of fiber averages and a boundary strip estimate give the positive mean bound.

## Limits

I did not rebuild the collapsing metric estimates or CITED mean value theorem. Positivity alone cannot prevent concentration.

## Tried on

- Yang–Mills (2026-12-22) — ARGUED, untested. For positive boundary partition functions a low-energy compactness estimate might exclude spikes. But the first inequality already requires a uniform Poincaré bound. Reject any implementation taking the desired physical spectral gap as that input.
