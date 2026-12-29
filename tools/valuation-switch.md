---
name: Switching monomial weights to realize a toric fiber
does: Use a one-dimensional initial-term calculation at irrational weights to identify an integral degeneration.
use_when: The graded algebra is constant in an open valuation cone but only rational weights yield a one-parameter construction.
kind: construction
field: Algebraic geometry
status: proved
checked: CHECKED by Codex for the semigroup argument, conditional on the cited valuation results
source: https://arxiv.org/pdf/2612.40795 Theorems 5.3–5.4 and Proposition 5.6, pp. 27–29
found: 2026-12-26
---

## Statement

PROVED application. Let $X$ be a complex klt del Pezzo surface, $f:Z\to X$ projective birational, $E_1,E_2$ prime divisors meeting transversely at a smooth point $p$. Require an effective rational divisor $\Delta$ such that $(Z,E_1+E_2+\Delta)$ is divisorial log terminal with floor exactly $E_1+E_2$ and $-(K_Z+E_1+E_2+\Delta)$ ample. Then $X$ admits an equivariant flat projective degeneration over the affine line, trivial over the punctured line, with normal toric central fiber and relatively ample anticanonical class.

## Why it works

CITED via Thm. 5.3. For the section ring of a sufficiently divisible anticanonical multiple, the monomial valuations with both weights positive in the two branch coordinates have finitely generated associated graded rings isomorphic in the section grading, with klt Fano Proj.

CHECKED. In a fixed local trivialization choose irrational weight ratio. Each nonzero section has a unique lowest monomial. Sending its initial class to that monomial tagged by its section degree embeds the graded ring into a polynomial ring in three variables. Equal exponents have proportional initial classes, and multiplication adds exponents. The unchanged Hilbert function forces semigroup rank three, so Proj has a dense two-torus. Switch to weights $(1,1)$ for an ordinary blow-up. Lower the two strict boundary coefficients slightly to make the exceptional curve the sole coefficient-one component. The resulting anti-log-canonical class is the pullback of the ample class plus a small positive multiple of those strict transforms, positive on the exceptional curve. Thm. 5.4 supplies the special Rees degeneration.

## Limits

ARGUED. Irrational weights alone give no integral family. Constancy of the associated graded algebra, normality and the special test configuration machinery were not independently verified.

## Tried on

- Yang–Mills (2026-12-26) ARGUED · No use seen. This construction does not preserve a Gibbs measure.
