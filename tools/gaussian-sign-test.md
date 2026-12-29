---
name: A Gaussian-smoothed threshold with exact sign
does: Constructs a bounded test that stays nonpositive on an accepted half-space after averaging out noise.
use_when: An additive smoothing bias per constraint overwhelms a rare-event count.
kind: concentration
field: Convex geometry and Gaussian probability
status: proved
checked: CHECKED by Codex by completing both Gaussian squares and checking the tail scale.
source: https://hexagonmath.org/2612.07645v1 §2.1, equations (2.1)–(2.2), p. 7
found: 2026-12-28
---

## Statement

**PROVED.** For \(b\ge1\) put \(\rho=b/\sqrt{1+b^2},\ \sigma=1/\sqrt{1+b^2}\), \(d(y)=b(y/\rho-b)\), and
\[
h(y)=\tfrac13(d(y)-2)\exp(-(d(y)-4)^2/2).
\]
Then \(|h|\le1\) and for a standard Gaussian \(G\) and real \(z\), with \(t=b(z-b)\),
\[
E h(\rho z+\sigma G)=\frac{t}{6\sqrt2}\exp(-(t-4)^2/4).
\]
Thus for random \(Z\) independent of \(G\) the expectation is at most \(\Pr(Z>b)\), and it is comparable to the Gaussian upper tail at \(b\) if \(Z\) is also standard normal.

## Why it works

**CHECKED.** Set \(w=d-4\). Then \((|w|+2)e^{-w^2/2}\le3\). Since \(d(\rho z+\sigma G)=t+G\), the two densities combine with mean \((t+4)/2\), variance \(1/2\) and mass \(e^{-(t-4)^2/4}/\sqrt2\). The offset 2 cancels the intercept. Integrating once more for Gaussian \(Z\) gives the normal density at \(b\) divided by \(6\sqrt2 b\) times \(\int_{\mathbb R} t e^{-4+t-c t^2}dt\), \(c=1/4+1/(2b^2)\). This last integral equals \(e^{-4+1/(4c)}\sqrt{\pi/c}/(2c)\), uniformly positive and bounded.

## Limits

**CHECKED.** This is a signed minorant in conditional expectation. One realized noisy test need not have the right sign. In the paper, choosing the direction after seeing data requires separate Hermite approximation and martingale estimates.

## Tried on

- **Yang–Mills (2026-12-28), ARGUED, untested.** A candidate for penalizing rare linear bad-field events in Gaussian fluctuation coordinates without summing a positive smoothing error over all sites. First check whether the conditional residual really is independent Gaussian at the required width. For a compact Wilson link directly it is not. This tool alone is insensitive to the gauge group.
