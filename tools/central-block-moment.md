---
name: Divisibility of squared degrees at fixed central character
does: Bound the prime-power divisor of a normalized block moment separately for each central character.
use_when: A regular trace detects a block projector but only a selected central sector is relevant.
kind: algebraic
field: Finite group representations
status: proved
checked: Codex checked the central coefficient, normalization and the abelian example
source: https://hexagonmath.org/pdf/2612.08017v1 §29.1, Proposition 29.3, p. 60
found: 2026-12-26
---

## Statement

PROVED. Fix a finite group \(L\), prime \(p\), an ordinary \(p\)-block \(b\) with defect group \(D\), a central \(p\)-subgroup \(A\le Z(L)\) and a linear character \(\eta\) of \(A\). Then
\[
 \sum_{\substack{\chi\in\mathrm{Irr}(b)\\\chi|_A=\chi(1)\eta}}
 \left(\frac{\chi(1)}{[L:D]}\right)^2\in [D:A]\,\mathbb Z_{(p)} .
\]
Here \(\mathbb Z_{(p)}\) allows denominators prime to \(p\). A central \(p\)-subgroup lies in every defect group.

## Why it works

CITED defect characterization. Modulo the maximal ideal of a complete splitting modular system the block idempotent is a sum over \(L/D\) of conjugates of a \(D\)-invariant group algebra element. PROVED. Lift its coefficients on \(D\)-conjugacy classes, multiply by the integral block idempotent \(e\), and invert the resulting central trace inside the block. It reduces to the block unit, so completeness gives the inverse. The corrected witness now has relative trace exactly \(e\).

CHECKED. Multiply \(e\) by \(|A|^{-1}\sum_{a\in A}\eta(a)^{-1}a\) in characteristic zero. Regular trace is the sum of squares in this sector. Each identity coefficient of \(ea\) is \([L:D]\) times one integral coefficient of the witness, since conjugation fixes \(a^{-1}\). Regular trace multiplies it by \(|L|\). After division by \([L:D]^2\) this leaves valuation at least \(v_p(|D|/|A|)\). Rationality gives the stated ring. For abelian \(p\)-groups the only block has \(D=L\). Exactly \([L:A]\) linear characters extend \(\eta\), giving equality of the sums with the divisor.

## Limits

One moment cannot in general recover the degree distribution. Restricting to height-zero terms permits loss beyond two powers of \(p\), since only divisibility by \(p^2\) of discarded normalized squares is automatic. The geometric and twisted variants were not checked.

## Tried on

- Yang–Mills (2026-12-26) · ARGUED No direct use seen. A central parity constraint does not provide a real smallness estimate for the sum of thermal weights.
- Isaacs–Navarro refinement of Alperin–McKay (2026-12-26) · ARGUED a consistency test. Compare moments of the signed degree classes of the block and its correspondent. Matching one moment alone is insufficient.
