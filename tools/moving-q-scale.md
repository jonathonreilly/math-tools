---
name: Moving powers as a second asymptotic variable
does: Transport every stable coefficient through a colour-dependent geometric normalization.
use_when: Successive errors start at multiples of a growing degree and normalization moves with that degree.
kind: multiscale
field: Coloured Jones polynomials
status: proved
checked: CHECKED by Codex by an explicit remainder identity and the constant-series test
source: https://github.com/formal-math-library/quantum-topology/blob/4934c65b02a1a91fbdcd7ddc4a69bfd1e335ccbf/wiki/papers/coloured-jones-stability.html §2, CZ 2.7–10 and §§3, 6, CZ 2.5
found: 2026-12-28
---

## Statement

PROVED change of normalization in the paper with CITED stability input. Let \(U_n\in\mathbb Z((q))\), \(x_n=q^{n+1}\), and \(v\) the least nonzero power of \(q\), with \(v(0)=+\infty\). Assume fixed \(\Phi^0_j\in\mathbb Z((q))\) satisfy, for each \(k\ge0\),
\[
 v\left(x_n^{-k}\left(U_n-\sum_{j=0}^k\Phi^0_jx_n^j\right)\right)\longrightarrow+\infty.
\]
Then \(J_n=U_n/(1+\dots+q^n)\) satisfies the same estimates with unique
\(\Phi_j=(1-q)\sum_{a=0}^j\Phi^0_a\).
The theorem applies this to unreduced and reduced lowest-term normalizations of alternating links with at least one component.

## Why it works

CHECKED. With \(R^U_{k,n},R^J_{k,n}\) the rescaled remainders inside the valuations,
\[
 (1-x_n)R^J_{k,n}=(1-q)R^U_{k,n}+\Phi_k x_n .
\]
Both factors on the left and right that multiply remainders are units of valuation zero. This proves the estimate and its converse. Successively subtract earlier terms and divide by \(x_n^j\) to recover each coefficient uniquely. For \(U_n=1\), all the new coefficients are \(1-q\), even though the original higher coefficients vanish.

## Limits

Agreement through degree \(n\) gives no all-orders result by itself. The stability of the vertex tails and the finite sublevel estimates for the Nahm sum are omitted inputs in §§5–7. Formal valuation controls neither coefficient sizes nor real evaluation close to \(q=1\).

## Tried on

- Yang–Mills (2026-12-28), CHECKED, failed as a uniform bound. Even \(q^{n+1}\) evaluated at \(q=\exp(-1/(n+1))\) stays \(e^{-1}\). To use this with a moving coupling one needs a uniform analytic majorant for the normalized tail.
- Higher-order tails for adequate nonalternating links (2026-12-28), ARGUED, untested. First subtract the stable leading series. If degrees below \(n+1-C\) persist for every fixed \(C\), the first rescaled limit cannot exist in this form.
