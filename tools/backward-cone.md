---
name: Backward thickening of a finite transient tree
does: Build a strictly positive rational hidden-state model from eventual entry of a reset orbit into an invariant cone.
use_when: A reset places trajectories outside a known good cone but every nonreset branch enters it by a common depth.
kind: construction
field: Probability and positive realizations
status: proved
checked: CHECKED by Codex for normalized cones, strictness under enlargement and the induced stochastic matrices
source: https://hexagonmath.org/2612.08311v1 §§1–2, equation (1) and halting cone lemma
found: 2026-12-26
---

## Statement

PROVED in a specific construction, CHECKED abstraction. Let \(T_y\) be a finite family of rational real \(d\times d\) matrices, \(a\) a rational column and \(\ell\) a rational row with \(\ell a=1\) and \(\sum_y T_y=a\ell\). Let one reset be \(T_0=s\ell\) with \(s\) rational and \(\ell s>0\). Suppose a full-dimensional finitely generated rational cone \(C\) satisfies
- \(\ell>0\) on \(C\setminus\{0\}\), \(a\in\operatorname{int}C\), and all nonreset maps send every nonzero point of \(C\) into its interior.
- For some finite depth \(n\), all descendants \(T_{y_j}\cdots T_{y_1}s\), \(j\le n\), using only nonresets have positive \(\ell\)-mass, and those at depth \(n\) lie in \(\operatorname{int}C\).

Then the word probabilities \(\ell T_{y_k}\cdots T_{y_1}a\) have a finite classical realization with strictly positive rational letter matrices, column-stochastic sum, and a strictly positive rational initial distribution.

## Why it works

Start at depth \(n-1\). Each node maps strictly inside the current cone under every nonreset. Choose a small full rational box around the node whose corners retain positive mass and strict image inclusions. Adjoin the corners as cone generators, proceeding backwards through the root. Previous interior inclusions persist because enlarging a cone keeps its interior points interior. The reset now sends each generator to a positive multiple of the interior root.

Normalize each final generator to \(\ell g_i=1\), and put them in the columns of \(G\). Subtract a small rational \(\epsilon\sum_i g_i\) from each \(T_y g_j\) and from \(a\). Rational linear feasibility supplies nonnegative rational coefficients for the residuals. Restore \(\epsilon\) to every coefficient. This yields \(T_yG=GM_y\) and \(a=G\pi\).

## Limits

CHECKED. Multiplying by \(\ell\) gives \(\mathbf1^t\sum M_y=\mathbf1^t\) and \(\mathbf1^t\pi=1\). Multiplication along words proves agreement. Boundary contact can prevent any thickening and the number of corners can be exponential in depth. The undecidability construction supplies the depth only on its halting branch.

## Tried on

- Positive realization problem (2026-12-26) — A constructive sufficient condition when a universal entry depth can be bounded.
- Yang–Mills — A compact-group transfer has no evident exact reset of this form or uniformly bounded number of generators.
