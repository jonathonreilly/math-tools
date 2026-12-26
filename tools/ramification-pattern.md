---
name: Detecting ramification from a cubic recurrence
does: Force a prime to ramify from a missing entry in a pattern of integral terms.
use_when: Two residue classes of a recurrence become triangular modulo a valuation ring.
kind: rigidity
field: Algebraic number theory
status: proved
checked: CHECKED by Codex via powers of a two by two triangular matrix
source: https://arxiv.org/pdf/2612.41322 · §5.1 Proposition 5.5, pp. 18–19, equations (20)–(24)
found: 2026-12-26
---

## Statement

**PROVED** inside Proposition 5.5. Let $V$ be a localization of the integers of a number field at a nonzero prime, with normalized valuation $v$. Let $p$ be a rational prime and $y_j$ in the field satisfy
$$y_{j+3}=t y_{j+2}+u y_{j+1}+w y_j,\qquad t,u,w\in V,\ j\ge0.$$
Suppose all $y_{3k}$, $y_1$, $y_{3p+1}$ and every sufficiently late term lie in $V$, but $y_{3p+4}\notin V$. Then $0<v(w)<v(p)$, so the chosen prime lies over $p$ with ramification index at least two.

## Why it works

**CHECKED.** Work in the quotient module $K/V$. The recurrence at zero kills $ty_2$, hence the initial triple for $ty$ vanishes and so does its whole sequence. The pair $(y_{3k+2},y_{3k+1})$ now evolves from $(y_2,0)$ by the matrix with rows $(w,0),(u,w)$. Its $k$th power has lower left entry $kuw^{k-1}$ for $k\ge1$. Thus $puw^{p-1}y_2$ is integral but $uw^p y_2$ cannot be integral since multiplying it by $p+1$ still fails. Subtract valuations. Finally $y_2$ is nonintegral and $w^k y_2$ eventually integral, forcing the strict lower bound.

## Limits

Use only $V$-linear operations in the quotient. Eventual integrality rules out a unit $w$. For matrix powers choose a single bad entry and a single witnessing prime before running the argument. The converse matrix construction in §§5.3–5.4 is separate and was not checked.

## Tried on

- **ARGUED · Yang–Mills (2026-12-26).** No use seen. An integrality defect in a fixed low-order recursion does not measure spectral separation.
