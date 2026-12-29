---
name: Matching hazard and stopping profiles in discounted search
does: Bound a finite minimax value from both sides by a continuous survival function with explicit discretization error.
use_when: One player hides a stopping location and the other can interrupt the scan at any observed prefix.
kind: comparison
field: Minimax search
status: proved
checked: CHECKED the equalizer ODE, derivative sign and mesh error by hand.
source: https://doi.org/10.5281/zenodo.25651056 pp. 31–33, Lemma 19, (19)–(20)
found: 2026-12-26
---

## Statement

PROVED. In the [one-row discounted game](discounted-transcript.md) let \(N=mB\) with \(m\ge2\) blocks of size \(B\), label size \(1\le d\le B\), \(y=N/d\). Write \(v(\lambda)\) for its value. For \(t\ge0\), set \(\lambda=t^2/(Ny),\ a=t^2/y,\ H=t\coth t\) with \(H(0)=1\). Then
\[
 \max(e^{-a}H,H-a)\le y(1-v(\lambda))\le H+2a .
\]

## Why it works

PROVED. Choose \(u(z)=\sinh(t(1-z))/\sinh t\) or \(1-z\) at zero. This gives \(t^2\int_0^z u(w)\,dw-u'(z)=H\) since \(u''=t^2u\). For the lower bound on loss let first-hit time satisfy \(\Pr(J>j)=u(j/N)\). A list can be extended to contain its label without hurting its payoff. For scan fraction \(z\), monotonicity and convexity bound scaled loss below by \(t^2\int_0^z e^{-aw}u(w)\,dw-e^{-az}u'(z)\). Its derivative is \(ae^{-az}u'(z)\ge au'(z)\), giving the second bound. Replacing the exponentials by \(e^{-a}\) gives the first.

CHECKED. For the opposite side split each block into groups of size \(d\) through \(2d-1\), fixing one public order. Reach the group starting at fraction \(z\) with probability \(u(z)\), hiding a uniform \(d\)-subset in the last group. A pure responder has a first hit on this common order. Only termination in its group can fail, at scaled cost at most \(-u'(z)\). The upper rectangular sum for probe cost through that group exceeds the integral to its start by at most one mesh width times \(t^2\), hence at most \(2a\).

## Limits

The scan order must not reveal the random stopping group through different prefixes. At large \(t^2/y\) the additive comparison can be poor. The paper's higher order corrections are outside this check.

## Tried on

- Yang–Mills (2026-12-26). ARGUED, untested as a heuristic. A random seam location could equalize running error and terminal cost only if both share the same scale parameter. Any irreducible fixed loss per seam rules out that interpretation.
