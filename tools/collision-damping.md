---
name: Independent attenuation from pilot collisions
does: Cap the second moment of a fresh collision while controlling mean attenuation in the low-noise regime.
use_when: An adaptive filter must damp large second moments without conditioning on the sample it will filter.
kind: concentration
field: Sublinear graph algorithms
status: proved
checked: Codex rederived the lower-tail estimate and the fourth-root exponent.
source: https://arxiv.org/pdf/2612.37239 §2.4 (18)–(20), §6.4 Lemma 6.13 and its proof, PDF pp. 16, 34, 92–93
found: 2026-12-29
---

## Statement

PROVED (scalar part). Let $C$ be real, $s>0$, $\alpha\ge1$, $Z=C^2/s^2$, $m=\mathbb EZ\le64\alpha^2$ and $\mathbb EZ^2\le1200(m+m^2)$. Take $B\ge19200\log(6400\alpha^2)$ independent pilots $Z_j$ with that law. Set $\tau=(1+64\bar Z)^{-1/4}$, $\bar Z=B^{-1}\sum_j Z_j$. Use two independent copies $\tau,\tau'$ independent also of the fresh $C$. Then
\[
 \mathbb E(\tau\tau'C)^2\le s^2,\qquad 1-\mathbb E\tau\le16m .
\]
For the paper $C$ is a signed weighted collision of independent walk trees and $s=\alpha^{-i}$.

## Why it works

CHECKED. For $m<1$ contraction suffices. Otherwise $\mathbb EZ^2\le2400m^2$. Expanding $e^{-x}\le1-x+x^2/2$ at $x=Z/(4800m)$ and multiplying gives $\Pr(\bar Z<m/2)\le e^{-B/19200}$. Hence $\sqrt m\,\mathbb E\tau^2\le1/\sqrt{32}+8\alpha/(6400\alpha^2)<1$. Square this because two independent multipliers enter. The loss bound is the tangent at zero. This only needs a lower-tail estimate even when the upper tail is heavy.

## Limits

Changing the mean is intentional. A shared pilot for both endpoints changes the exponent calculation. The paper controls fourth moments despite shared prefixes by penalizing the maximum prefix excess of high-pass choices. I did not audit that induction or the full classifier.

## Tried on

- Yang–Mills (2026-12-29) · ARGUED. Open as a diagnostic for noisy signed coarse-block contractions. First estimate the normalized fourth moment and the total weight lost at all stages. If a rare winding event dominates either one, pilot suppression could erase the signal. This does not certify a pressure bound.
