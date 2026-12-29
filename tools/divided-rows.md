---
name: Invariant congruences through a divided operator
does: Reduce a divisibility gain with exceptional rows to two row-space tests one digit apart.
use_when: A scaled recurrence has a few denominators and its output must satisfy congruences needed at the next step.
kind: computation-to-proof
field: Partition congruences
status: proved
checked: CHECKED by the reader, both implications and the dependence on the next digit.
source: https://arxiv.org/pdf/2612.40125 §3.3.6–8, Lemma 3.20 and Propositions 3.21–3.23, pp. 45–46
found: 2026-12-26
---

## Statement

**PROVED** (abstracted from the prime 5 argument). Fix a prime $p$, integer matrices $A,B$ of constraints on input and output, and an integer matrix $M$ from input to output. Write $\Lambda_A=\{u\in\mathbb Z^n:Au=0\bmod p\}$ and define $\Lambda_B$ likewise. Then $(M/p)\Lambda_A\subset\Lambda_B$ iff

1. Every row of $M\bmod p$ belongs to the row space of $A\bmod p$.
2. $BM$ vanishes modulo $p$ entrywise and every row of $(BM)/p\bmod p$ belongs to the same space.

This also works for finitely supported vectors and column-finite operators when the constraints have finite support and the tested rows have finite support modulo $p^2$. Integral output rows need no first test.

## Why it works

**CHECKED** The first condition is exactly integrality by annihilating $\ker A$ over the residue field. Test the output congruences on $p e_i$ to force entrywise divisibility of $BM$, then divide and use the annihilator again. Dropping the last test already fails with no input constraints, $M=p$, $B=1$.

**PROVED** For an integral linear operator $U$ preserving integral formal series, $z=1+5x$, $T_m=z^\kappa U(x^m)$, one has
\[
z^{5n+\kappa}U(x^mz^{-n})\equiv T_m-5nT_{m+1}\pmod{25}
\]
for positive integer $n$, nonnegative $m$ and integral $\kappa$, by binomial expansion. Thus only five residues of $n$ matter after proving the valuation bounds that kill high columns. The two alternating operators can have different constraints.

## Limits

Finite support of relevant residues and a bound of one lost digit are real inputs. I did not replay Appendix B's matrix computations or verify all modular equations.

## Tried on

- **ARGUED** Yang–Mills (2026-12-26) — No direct use. A real pressure estimate needs analytic size control. Exact congruences could only prune an auxiliary symbolic calculation.
- **ARGUED** Higher-power diamond partition congruences on genus-two curves (§3.4, 2026-12-26) — test whether a finite basis has uniformly bounded exceptional rows first. Untested.
