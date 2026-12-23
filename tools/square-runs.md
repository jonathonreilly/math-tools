---
name: From polynomial square runs to Büchi rigidity
does: Turn a uniform square-value obstruction into a finite test for a string with constant second differences.
use_when: The individual signed roots jump but their squares interpolate a low-degree polynomial.
kind: rigidity
field: Diophantine equations
status: conditional
checked: Codex checked interpolation, separability and the integer shift. The uniform arithmetic input is cited from the original release.
source: https://github.com/AndrewVSutherland/alpoge-anon-claude/blob/main/projects/05-szpiro-fueter-polya-faltings-cosets/src/P/DiophantineApplications/ConsecutiveSquareValues/SquareValuesAndRationalDistances.lean declarations separable_not_allSquareValues and buchi_integerSquares
found: 2026-12-22
---

## Statement

**PROVED** in project 05, with the following conditional reduction **CHECKED** separately. Suppose there is an integer $M\ge3$ such that no separable quadratic in $\mathbb Q[X]$ takes rational square values at every $0,\ldots,M-1$. Then whenever $L\ge M$, $u_i\in\mathbb Z$ for $0\le i<L$, and $u_{i+2}^2-2u_{i+1}^2+u_i^2=2$ at every applicable index, one integer $c$ satisfies $u_i^2=(i+c)^2$ throughout. The cited development supplies such a uniform run bound, denoted by valueRunBound applied to polyValueAbcConstant and 2, enlarged to 3 if needed. No particular small value of $M$ is asserted.

## Why it works

**CHECKED** Put $b=u_1^2-u_0^2-1$. Subtract $i^2+bi+u_0^2$ from $u_i^2$. Two initial zeros and vanishing second difference give zero identically. The hypothesis forces $b^2=4u_0^2$, so $b/2$ is integral and is the required shift. The same run obstruction of degree $r$ rules out long square-valued **arithmetic progressions** of any separable degree-$r$ polynomial by composing with a nonconstant affine map.

## Limits

The uniform obstruction is the deep input. A bound depending on the coefficients is insufficient. The source wrappers depend on arithmetic radical estimates. I checked neither the explicit constants nor those imports. Sign choices of the individual roots are free.

## Tried on

- Yang–Mills (2026-12-22) — ARGUED. No use identified.
- Optimal Büchi length (2026-12-22) — ARGUED. To test a small proposed bound, specialize the obstruction to monic integral quadratics with square constant term. An arbitrary rational counterexample to the stronger premise need not disprove the desired bound.
