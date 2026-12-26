---
name: Cubic relabeling for rigid mixed covers
does: Retain many points on undeleted lines in one geometry while making minimum-cost covers unique up to direction in a second geometry.
use_when: Local modifications must preserve two coordinate directions while destroying efficient covers in the others.
kind: construction
field: Extremal hypergraph theory
status: proved
checked: Codex checked the line intersection polynomial, omitted-line budget and the accounting for a vertex shared by two configurations.
source: https://github.com/openai/math/blob/25d68c071b/preprints/A-Counterexample-to-Rysers-Covering-Conjecture-September-23-2026/paper.pdf §5, two coordinate systems, and §7, final cover argument
found: 2026-12-26
---

## Statement

PROVED. For every sufficiently large prime $s\equiv2\bmod 3$, delete one affine line $\ell_d$ of each slope $d\in\mathbb F_s^\times$ in $\mathbb F_s^2$. There exists a choice whose complement $Y$ has at least five points on each other line of those slopes. For $f(x,y)=(x^3,y)$, every line has at least $s/8$ points of $f(Y)$. Any cover of $f(Y)$ by $a$ lines and $b$ singletons with $a+b/2\le s$ necessarily has $a=s,b=0$ and consists of one whole parallel class.

## Why it works

PROVED. Choose the offsets independently uniformly. On a line of the original nonzero finite slope, omit its own direction and count unhit points. The mean is $s(1-1/s)^{s-2}$, and bounded differences give the first assertion uniformly. CHECKED. Cubing permutes the field since $\gcd(3,s-1)=1$. Horizontal and vertical lines remain lines. Each image deletion intersects such lines once and meets $y=mX+u$ for $m\ne0$ at roots of $mx^3-dx+u-z=0$, at most three when $z$ is its original intercept.

PROVED. Apply [crossing samples](sampled-crossings.md) with $D=3,\delta=1/4,\rho=1/100$. The common survival probability is $(1-1/s)^{s-1}$. The cover lines miss at most $2s$ survivors, hence include a pencil of at least $0.99s$ members. CHECKED. On an omitted line of this pencil at most $1+0.01s+0.02s<s/8$ points could be covered. A finite center would need $s+1$ lines, so the center is at infinity and all $s$ parallel lines are forced.

## Limits

PROVED. The half price makes the lemma composable. If a resource acting as a line on one copy cannot hit the second, and every remaining resource hits at most one point on each copy, its total charge is at most one. Two copies therefore require at least $2s$ resources. This exclusivity is a separate placement condition. A nonlinear coordinate permutation without a bounded line intersection count need not work. I did not verify all ambient placements.

## Tried on

- Yang–Mills (2026-12-26) · ARGUED. No direct use seen. Wilson plaquettes involve the group law, and a nonlinear relabeling preserving only two coordinate families has no demonstrated control of the action.
