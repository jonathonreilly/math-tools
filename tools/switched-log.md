---
name: Logarithms of predictably switched ratios
does: Keep a positive terminal payoff after multiplying local ratios chosen from two processes.
use_when: Changing the chosen process defeats telescoping and a ratio can be zero.
kind: multiscale
field: Probability and recursive norms
status: proved
checked: CHECKED by Codex by stopping at the first low value and recalculating the predictable drift and variance.
source: [Uniform logarithmic propagation](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Midpoint-convexity-from-two-recursive-potentials-September-27-2026/build/sections/stopping.tex#L280-L427)
found: 2026-12-22
---

## Statement

PROVED · In the finite path filtration of the paper the following scalar argument applies. Let $U,V,R$ be adapted in $[0,M]$ up to deterministic time $n$, $U,V\ge R/2$, $U^2,V^2$ supermartingales. At each step choose $W=U$ or $V$ using current information, and let $L_i=W_{i+1}/W_i$ for this same choice at both ends, zero at denominator zero. Assume $R_i\ge E_i(L_i R_{i+1})$, $R_0$ deterministic and $ER_n^2\ge\beta^2$, $0<\beta\le M$. Set
$$
h=\beta^2/(2M^2),\quad c=\beta\sqrt h/8,\quad H=1+\log(M/c),\quad K=4(2+\sqrt6)H/h .
$$
Then $R_0\ge\beta h e^{-K}/8$.

## Why it works

$R_n\ge\beta/2$ has probability at least $h$. Each squared supermartingale has probability at most $(4c/\beta)^2$ of ever going below $c$ and finishing above or at $\beta/4$. Thus both stay above or at $c$ on a successful event of mass at least $h/2$.

Continue $\log$ by its tangent below $c$ and subtract the value at zero. This increasing concave function turns each process into a supermartingale $D\in[0,H]$. The expected sum of nonnegative drifts $D_i-E_iD_{i+1}$ is at most $H$. Expanding squares gives $E\sum(\Delta D)^2\le H^2+2H^2$. The sum of chosen increments therefore has expected absolute value at most $2H+\sqrt6H$ by predictable selection and orthogonality. Markov leaves mass $h/4$ with log product at least $-K$ on success. Iterate the assumed conditional inequality and restrict to that event.

## Limits

The exponential lower bound can be tiny. A choice after observing the next increment loses the martingale estimate. The paper obtains path probabilities by majorizing the squared normalized fields and distributing spare mass to children.

## Tried on

- Yang–Mills mass gap (2026-12-22) · ARGUED No direct upper estimate. For a proposed argument transporting nonzero defects, check that the ratio choice precedes the next conditioning and that $M/\beta$ stays bounded. The result would preserve a lower obstruction as readily as a useful signal.
