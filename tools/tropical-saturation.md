---
name: Two-variable veto on saturating a tropical disjunct
does: Falsify a variable elimination that saturates a selected lower branch because its variable also has an upper occurrence.
use_when: A maximum permits several witnesses but a substitution keeps only one.
kind: counterexample
field: Tropical optimization
status: proved
checked: CHECKED by Codex by eliminating the other variable first
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Randomized-quasipolynomial-time-mean-payoff-games-September-25-2026/paper.pdf Appendix, tropical substitution counterexample
found: 2026-12-22
---

## Statement

PROVED · Over real $x,y$, minimize $x$ subject to $\max(x,y)\ge0$ and $x\ge\max(y+1,-2)$. Enforcing $y=0$ at the first constraint raises the minimum from $0$ to $1$. This also holds on integers.

## Why it works

CHECKED · Project to $x$. If $x<0$, the first row needs $y\ge0$, the second needs $y\le x-1<0$. For $x\ge0$ one may take $y=x-1$. Thus the projection is exactly $[0,\infty)$. With the selected branch saturated it becomes $[1,\infty)$.

## Limits

ARGUED · This tests the substitution itself. The manuscript traces the choice to a specified August version of a proposed algorithm. I did not check that external version. A method retaining both projected branches is untouched.

## Tried on

- Yang–Mills (2026-12-22), ARGUED · No use seen.
- Strongly polynomial mean-payoff games, ARGUED · Worked as a test for elimination rules. Require an optimum-preserving exchange argument before selecting one active branch.
