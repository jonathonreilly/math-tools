---
name: Last slope in a gap of tail thresholds
does: Forces continuous upper and lower thresholds to coincide using boundary propagation only at a level of one threshold.
use_when: Concentration about an unknown center allows oscillations between scales, while nearby slopes control which extremes can persist.
kind: rigidity
field: Stochastic homogenization
status: proved
checked: Codex checked the deterministic reduction including plateau values and the reflected case. The probabilistic contact estimates were not replayed.
source: https://raw.githubusercontent.com/nitromannitol/Nonconvex-HJ-Percolation-Games/main/paper/finite-range.pdf §§1.2, 2.1–2.4, Propositions 2.2–2.3 and Lemma 2.4, pp. 5–6. Also https://raw.githubusercontent.com/nitromannitol/Nonconvex-HJ-Percolation-Games/main/paper/percolation-games.pdf §§3–5
found: 2026-12-22
---

## Statement

PROVED in the following abstracted form. Let $V\le U$ be continuous real functions on $\mathbb R^d$, with $V$ tending to $+\infty$ along every positive first-coordinate ray. Assume

1. At any point where both functions vary in every neighborhood, they agree.
2. For $a<b$ with both level sets $\{V=a\},\{U=b\}$ of empty interior, if $V(p)=a$ and $U(p)>b$, some compact convex body containing $p$ in its interior has $V\le a,\ U\ge b$ everywhere on its boundary. Assume the same boundary conclusion if $V(p)<a$ and $U(p)=b$.

Then $V=U$. The paper takes $U(p)=\inf\{a:\Pr(b_t(p)>a)\in\mathcal T_\ell\}$ and $V(p)=\sup\{a:\Pr(b_t(p)<a)\in\mathcal T_\ell\}$ where membership means eventual decay below $\exp[-A(\log t)^\ell]$ for every $A>0$. Here $b_t$ is the decrease per time at zero of a solution started from a plane of slope $p$.

## Why it works

CHECKED. Only countably many levels of either function contain a ball, since each such level contains a distinct rational point. Choose two nonexceptional levels strictly inside a putative gap. On the positive ray from this point take the last point where the interval still contains both levels. It exists by compactness along the ray. Continuity forces equality at one endpoint. Equality at both contradicts 1. Otherwise 2 prolongs the ray to the exit from the body, a contradiction.

PROVED in the source, 1 follows by convergence in probability to each varying threshold. To obtain 2, contact with a tilted plane forces high values along a ray or two separated contacts. Finite propagation gives independence at separated balls. Comparing on order $\log t$ independent annuli improves the logarithmic tail exponent by one. Use the reflected thresholds $-U(-p),-V(-p)$ to interchange endpoint roles.

## Limits

Boundary propagation is the hard hypothesis. The paper uses finite-range dependence, stationarity, coercivity, comparison and regularity, and connectedness of the boundary in dimension at least two. The deterministic inference needs only that the positive ray meets the asserted boundary again.

## Tried on

- Yang–Mills (2026-12-22) — ARGUED no immediate use. Independent annuli fail for an interacting Gibbs field. Conditioning on every separating boundary introduces an uncontrolled dependence on those data.
- Random Hamilton–Jacobi homogenization with longer range dependence (2026-12-22) — ARGUED price the mixing error for each separated annulus before multiplying the probabilities. A fixed power error invalidates the all-orders induction.
