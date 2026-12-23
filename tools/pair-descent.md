---
name: Reducing a Boolean formula through pairs
does: Lifts a two-bit decomposition to a linear-depth reduction of arbitrary fan-in-two formulas to parities on at most two inputs.
use_when: Splitting a gate leaves a sum of exactly the original depth and simple depth induction stalls.
kind: local-to-global
field: Boolean formulas and tree constraints
status: conditional
checked: CHECKED by Codex by proving the abstract composition lemma on the eight-point cube. The source's local realization is not assumed here.
source: https://github.com/anthropics/crypto-notes/blob/a9d52cd52f439085d5bcb306a8c318cd258878e9/notes/000038-pke-from-spn-key-recovery/tex/trees.tex#L5-L63 (Formulas on trees, triple lemma and final proposition).
found: 2026-12-22
---

## Statement

**PROVED** in note 38 subject to a local two-bit property. **CHECKED** abstract version. For finite input sets write $F\preceq_d\mathcal G$ to mean that processing any output determined by statistic $F$ can be reduced at cost at most $d$ to subproblems, each using one statistic in the family $\mathcal G$. Use a calculus with the following rules.

1. Deterministic postprocessing is free. One may weaken the left statistic, enlarge the right family, or replace any right statistic by one determining it. Identity costs zero. Rules pull back under any change of input. Substitution into all branches costs the maximum branch cost plus the original cost.
2. For any bits $f,g$, $(f,g)\preceq_c\{f,g,f+g\}$, with sums modulo two.
3. For any three bits $f,g,h$ their sum reduces at cost one to the three pairs. Write $I_A$ for the statistic distinguishing every point of $A$ and collapsing its complement. For $|A|\ge3$, $I_A$ reduces at cost one to the family of $I_{A\setminus\{x\}}$ for $x\in A$.
4. A local reduction on a subset can be extended by a single constant case outside it at the same cost, with the membership bit appended to each right statistic. This holds in a realization by configurations chosen separately for each input, by using one fixed outside configuration.

Then any depth-$e$ Boolean formula of fan-in at most two, with variables and constants at depth zero, reduces at cost at most $2(2c+5)e+c$ to the family of sums of zero, one or two variables.

## Why it works

**CHECKED.** First reduce a triple to the three pairs. Use the universal cube $\mathbb F_2^3$ and pull back. The full statistic is $I_A$ for any seven of the eight points. Four deletions leave three. Any three distinct points over $\mathbb F_2$ span an affine plane. Apply the two-bit rule to coordinates on that plane and append its membership bit. Thus each branch sees at most two affine forms, because the plane coordinates extend to the ambient cube. Apply the two-bit rule again. A single affine form either uses at most two bits or is handled by the three-bit sum rule. Total cost $4+c+c+1$.

Keep a **pair** of formulas as the induction invariant. For $(F,G)$ of depth at most $i+1$, expose the children $g,g'$ of $G$ and apply the triple reduction to $(F,g,g')$. Any residual pair containing $F$ is determined by its two children and one more depth-$i$ bit. Apply the triple reduction a second time. Constants and repeated children allow padding. At depth zero one two-bit rule finishes.

## Limits

**ARGUED.** This bounds depth under parallel substitution, with no bound on total branches. One cannot infer the extension rule from a pointwise identity between Boolean functions in a calculus with global consistency constraints. It is an explicit hypothesis here. The source's realization of the rules in a particular network was not checked.

## Tried on

- **Yang–Mills (2026-12-22) · ARGUED, no direct use.** A paired induction might track coupled observables on two boxes. Already the plane extension step requires independently chosen local realizations to agree across boundaries. No such rule or control of summed branch weights is available.
- **Boolean formula lower bounds (2026-12-22) · ARGUED, untested.** To apply it to a restricted tree calculus, first check its two-bit rule and whether branches compose in parallel. A size lower bound alone does not rule out this depth bound.
