---
name: Shifted entropy for power gaps on a uniform slice
does: Bound the Jensen gap after revealing a subset by an explicit fraction of its full value.
use_when: A degree or density is an average over all supersets and its power lies between one and two.
kind: concentration
field: Extremal set theory
status: proved
checked: CHECKED by Codex by pair conditioning, the positive integral and the variance secant
source: https://doi.org/10.5281/zenodo.25649467 §2 Lemmas 2.1–2.2 pp. 3–6 and §7
found: 2026-12-26
---

## Statement

PROVED. Sample an L-set uniformly from an N-set and then a uniform j-subset of it, \(0\le j\le L<N,\ L\ge1\). Write \(U_j f\) for the conditional mean of a function of the L-set given the j-set. For \(f\ge0,\ 1<p<2\),
\[
 E(U_j f)^p-(Ef)^p\le(j/L)(Ef^p-(Ef)^p).
\]
The same factor applies with \(x\log x\) in place of \(x^p\), taking \(0\log0=0\). For arbitrary real f the variance factor is \(j(N-L)/(L(N-j))\).

## Why it works

CHECKED. After an \((i-1)\)-subset, write h for the next two-point conditional mean and u for its one-coordinate average, dividing both by the current mean when positive. On distinct ordered pairs \((x,y)\) the product \(u(x)u(y)\) has mean at most one by negative covariance. The relative entropy inequality against this product gives \(E h\log h\ge 2E u\log u\). Undo the normalization to get nonnegative second differences of \(E(U_i f)\log(U_i f)\). Compare to the chord.

Apply this to \(f+c\) and integrate Jensen gaps against \(c^{p-2}dc\). Indeed \((x+c)\log(1+x/c)-x\) differs from shifted entropy by an affine function. Scaling \(c=xs\) gives a positive multiple of \(x^p\), integrable by \(s^{p-2}|\log s|\) near zero and \(s^{p-3}\) at infinity.

For variance use unnormalized h,u. With \(m=N-i+1\), covariance of h with \(u(x)+u(y)\) is \(2\operatorname{Var}u\), and the latter sum has variance \(2(m-2)\operatorname{Var}u/(m-1)\). Cauchy–Schwarz and averaging show successive variance increments grow at least by \(m/(m-2)\), the ratio of successive increments of \(i/(N-i)\). Compare secants.

## Limits

The integral diverges at either endpoint. Conditional sampling must be exactly uniform. The paper's matching-specific scalar certificates are CITED, not checked here.

## Tried on

- Yang–Mills (2026-12-26) — ARGUED, no direct use. Choosing a uniform subset of plaquettes does not make the field a function of that subset. A common latent variable can be fully revealed by a single site.
