---
name: Triangle expansion freezing a prescribed-marginal law
does: Grow cubic graphs with all edge probabilities one third while the entropy stays constant.
use_when: A proposed entropy bound counts local choices but ignores tight odd cuts.
kind: counterexample
field: Matching theory
status: proved
checked: CHECKED by Codex by contraction and direct comparison of integer powers
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Entropy-and-Face-Dimension-of-the-Perfect-Matching-Polytope-September-23-2026/main.pdf §5, triangle expansions and the eight-vertex obstruction
found: 2026-12-22
---

## Statement

PROVED · Start with two vertices joined by three distinct edges. Repeatedly replace any vertex by a triangle, attaching its three old incident edges to distinct corners. On the resulting $2m$-vertex graph the mean $x_e=1/3$ is feasible and forces the uniform law on three perfect matchings. The minimal face has dimension two. The graphs are simple from $m=2$ onward. For $F=-\sum x_e\log x_e,\ B=-\sum(1-x_e)\log(1-x_e)$, any universal lower bound $H_{\max}\ge F-cB$ on simple graphs requires $c\ge\log3/(2\log(3/2))$.

## Why it works

CHECKED · A perfect matching crosses the newest triangle cut once or three times. The prescribed expectation is one, hence crossing once is forced. Contraction and expansion are inverse on that face because the external edge determines the opposite internal one. Each old law lifts and each admissible new law descends. Iterate to the three-point simplex. At $3m$ edges the values are $H=\log3,\ F=m\log3,\ B=2m\log(3/2)$. Take $m\to\infty$. Already at $m=4$, $F-B-H=\log(256/243)>0$.

## Limits

ARGUED · These examples show sharp face codimension, leaving a gap between the necessary coefficient and two. Other perfect matchings can exist outside the specified face.

## Tried on

- Yang–Mills (2026-12-22), ARGUED · No direct transfer. Use it as a diagnostic against estimating independent seam entropy from single-link marginals. It shows how an exact constraint can keep the number of joint choices fixed.
- Optimal matching entropy coefficient, ARGUED · Worked as a lower obstruction for general simple graphs.
