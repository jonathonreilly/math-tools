---
name: Preserving degree and content with two denominators
does: Bounds degree after reduction when one representation preserves leading degree and another preserves nonzero content.
use_when: A change of rational basis introduces common factors divisible by the reduction prime.
kind: algebraic
field: Arithmetic power series
status: proved
checked: Codex rederived content cancellation by coefficient independence
source: https://hexagonmath.org/2612.05857v1 §§4.3–4.5, Lemmas 4.2–4.3 (7–8)
found: 2026-12-22
---

## Statement

PROVED · In the form used in the proof, let \(Z\) be a column of integer series independent over \(\mathbb Q(x)\), with reductions of degrees at most \(d\) modulo \(p\). Suppose \(u\in\mathbb Z[[x]]\) reduces to a polynomial and
\(A s u=RZ,\ hu=VZ\)
with integer polynomials and polynomial rows, \(A\ne0,\ p\nmid\operatorname{lc}s,\ \bar h\ne0,\ \deg R_i\le\deg s+B\). Then \(\deg\bar u\le d+B\).

## Why it works

CHECKED · Independence gives the polynomial identity \(hR=AsV\). The minimum coefficient valuation is additive under multiplication, by reducing primitive parts over the domain \(\mathbb F_p[x]\). Thus the full \(p\)-content of \(A\) divides every \(R_i\). Cancel before reducing the first equation. Its left degree is now at least \(\deg s+\deg\bar u\). In the paper, a minimum-valuation minor supplies the second representation and an adjugate supplies the first. A plateau in minor valuations for \(p\) extra derivative rows and the binomial product rule keep the second representation stable.

## Limits

A nonvanishing denominator alone can lose degree, for example \(1+px\). Termination of \(\bar u\) is independent of nonvanishing. I did not check the construction of the common denominator for all derivatives.

## Tried on

- Yang–Mills (2026-12-22) · ARGUED · No use seen. The required pair of integral representations has no clear analogue for real positive couplings.
