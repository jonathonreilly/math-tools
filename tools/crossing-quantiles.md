---
name: Matching a response quantile at each loss crossing
does: Replace a stochastic decision table by ordered thresholds with no larger risk in any row.
use_when: Two adjacent-row inequalities are sharp for translates of a single distribution function.
kind: comparison
field: Statistical decision theory
status: proved
checked: CHECKED both induction directions and the compact-support boundary by hand. Did not audit privacy implementations or benchmarks.
source: https://hexagonmath.org/2612.08111v1 §§2 and 3.1, two-sided induction and automatic monotonicity
found: 2026-12-26
---

## Statement

PROVED. Rows \(i=0,\dots,n\) give distributions on actions \(0,\dots,m\) with CDFs \(r_i(a)\). Let \(f:[0,1]\to[0,1]\) be nonincreasing with \(f(1)=0\). Require for \(i<n,a<m\)
\[
 f(1-r_i(a))\le r_{i+1}(a),\qquad f(r_{i+1}(a))\le1-r_i(a).
\]
Let \(F\) be a continuous symmetric CDF strictly increasing on its support interval \([-R,R]\), \(0<R\le\infty\), with zero and one tails and \(F(x-1)=f(1-F(x))\) for \(x\le R\). Use the extended endpoints for quantiles. For finite losses let \(L(i,a)-L(i,a+1)\) be nonpositive through \(k_a\) and nonnegative afterwards, with \(-1\le k_0\le\cdots\le k_{m-1}\le n\) integers.

Then \(x_a=k_a+F^{-1}(r_{k_a}(a))\) for \(k_a\ge0\), and \(-\infty\) otherwise, are nondecreasing. The table \(r_i^*(a)=F(x_a-i)\) for \(a<m,\ r_i^*(m)=1\) meets both inequalities and weakly decreases expected loss in every row.

## Why it works

CHECKED. From equality at the switch, iterate the first inequality forward to get \(r_i^*\le r_i\). Symmetry gives the reverse recursion going backward, hence \(r_i^*\ge r_i\) there. The equality needed in each direction stays on the correct side of the support. For \(a<b\) compare at \(k_b\) using the forward inequality and within-row order. The earlier shifted threshold is at most \(R\), while the later one is at least \(-R\), ruling out a reversed pair even with flat tails. Feasibility follows from the extended shift inequalities. Summation by parts multiplies each CDF difference by the corresponding signed loss difference.

## Limits

This concerns the two prefix constraints. Full testing privacy requires a separate result about the noise distribution. A change in adjacency or multiple sign changes can break the comparison.

## Tried on

- Yang–Mills (2026-12-26) · ARGUED. A matched translate might bound an ordered family of spectral tails only after proving a sharp adjacent-volume recursion. Test whether cumulative distributions cross more than once on small boxes. No such recursion identified.
