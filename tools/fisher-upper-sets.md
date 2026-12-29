---
name: Sharp Fisher comparison by upper sets of unfixed marginals
does: Compute the worst ratio of two sums of marginal Fisher forms from a finite inclusion poset.
use_when: Some marginal tables are frozen and one needs convexity uniformly in their values.
kind: comparison
field: Variational statistical mechanics
status: proved
checked: CHECKED by Codex (verifying the zero-marginal correction and the limiting Fisher weights).
source: https://hexagonmath.org/2612.07476v1 Convexity after fixing marginal tables, sharp upper-set theorem
found: 2026-12-27
---

## Statement

PROVED. On finitely many sites with finite alphabets of size at least two, take any finite family of nonempty regions. Use positive probability tables $b_R$ consistent under inclusion and consistent signed variations $f_R$ of total mass zero, vanishing on the downward closure $D_0$ of the selected tables. Write $I_R=\sum_x f_R(x)^2/b_R(x)$. For $a_R,d_R\ge0$ with $a_R>0$ on maximal regions,
$$
\sup_{b,\,f\ne0}\frac{\sum d_R I_R}{\sum a_R I_R}
=\max_{L}\frac{\sum_{R\in L} d_R}{\sum_{R\in L} a_R},
$$
over nonempty upper sets $L$ avoiding $D_0$ (empty optimization gives zero). Even globally realized tables and signed variations attain the same supremum. Hence an affine energy plus $\sum_R(a_R-d_R)\sum_x b_R(x)\log b_R(x)$ is convex on **every** selected-table fiber iff every negative-total upper set contains a selected table.

## Why it works

CITED. Marginal Cauchy–Schwarz gives $I_S\le I_R$ for $S\subseteq R$. Integrate the upper sets of positive levels. PROVED. For the converse take a law $p$ positive exactly on configurations avoiding all ones on every minimal member of $L$. Use symbols 0 and 1. Write $x^A$ for ones on $A$, zeros elsewhere. With maximal fixed regions $S_j$ take
$$
f=\delta_{\mathbf1}+\sum_{\emptyset\ne J}(-1)^{|J|}\delta_{x^{\cap_{j\in J}S_j}}.
$$
Without fixed regions subtract the all-zero atom instead.

CHECKED. Pair terms toggling $j$ to see that $f_{S_j}=0$. Each correction is allowed, and an all-ones marginal cell is forbidden exactly on $L$ by zero extension. Mix $p$ with masses $\varepsilon(1-\varepsilon)$ at all ones and $\varepsilon^2$ uniform, retaining weight $1-\varepsilon$ on $p$. Then $\varepsilon I_R\to1_L(R)$. This proves sharpness without incompatible marginals.

## Limits

The maximization varies the fixed values from fiber to fiber. It can overestimate curvature at a specified positive law. Additional gauge or realizability constraints may exclude the witness.

## Tried on

- Yang–Mills (2026-12-27). ARGUED, worth trying as a rejection test. For an entropy comparison on blocked plaquette tables, look for a negative upper set avoiding all registered tables. Test the all-ones cell against a cube constraint before using the converse. Failure of realizability removes the counterexample for Wilson measures. The upper inequality alone is group blind.
