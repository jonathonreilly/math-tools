---
name: Splitting a nonlinear increment while preserving escape
does: Decompose the response to a convex combination into predictable increments with the same lower distance profile.
use_when: Weak limits destroy norm information and a new point must be chosen before future convex weights or points are known.
kind: rigidity
field: Banach space theory
status: proved
checked: CHECKED by Codex. Checked the two distinct ultralimits, lower bound after splitting and zero-weight convention.
source: https://hexagonmath.org/2612.09652v1 §3, definition of increments, splitting lemma and final tree contradiction.
found: 2026-12-28
---

## Statement

PROVED. Let $C$ be bounded convex in a real Banach space. Fix an ultrafilter $\omega$ on $C$ and a family of ultrafilters $\nu$ there, all with $\lim_{a}\|a-x\|=r$ for every fixed $x\in C$. Let $F_a:C\to K$ be nonexpansive into a common weakly compact subset of a Banach space $E$, with $F_a(a)=0$. Set $Q(x)=\mathrm{w}\lim_{a\to\omega}F_a(x)$ and assume
$\lim_{b\to\nu}\|Q(b)-z\|\ge r$ for every such $\nu$ and $z\in E$.
For a finite list of $x_i\in C$ with nonnegative $\lambda_i$ summing to one,
$Q(\sum\lambda_i x_i)=\sum\lambda_i Q_i(x_i)$,
where each $Q_i$ has a representation of the same type, possibly with a different compact set, and the same escape bound. It depends only on the original representation, weights through $i$ and points strictly before $i$. For fixed earlier points $\lambda_iQ_i$ varies continuously in those weights in sup norm.

## Why it works

CHECKED. Set $u=a+\sum_{j<i}\lambda_j(x_j-a)$ and $z_0=\mathrm{w}\lim_\omega F_a(u)$. Use the weak limit of
$[F_a(u+\lambda_i(y-a))-F_a(u)]/\lambda_i$ for positive weights, taking $Q_i=Q$ at zero. The range is in $(K-K)/\lambda_i$, the maps are contractions in the non-strict sense, and unscaled differences telescope and are uniformly Lipschitz in the weights. Weak lower semicontinuity gives
\[
\|Q(b)-z_0-\lambda_iQ_i(b)\|\le
\sum_{j<i}\lambda_j\|b-x_j\|+(1-\sum_{j\le i}\lambda_j)r .
\]
The right side tends to $(1-\lambda_i)r$ along $\nu$. Test $Q$ against $z_0+\lambda_i z$ to get the desired bound. In particular the common sublevel set of an affine functional tested on every admissible increment is convex, despite nonlinearity.

## Limits

ARGUED. This is a closure property for the class of increments. It does not assert that a fixed map is affine. The flat profiles and existence of a first escaping map require separate work. I did not replay the stated Lean verification or the dentability argument.

## Tried on

- Common fixed point problems (2026-12-28) — PROVED use in the paper for left reversible semigroups. To extend beyond that setting, test the existence of compatible profiles before constructing trees.
- Yang–Mills (2026-12-28) — ARGUED, no direct use. A family of transfer kernels on changing slice spaces supplies no common convex domain or flat distance profile. A fixed point on its own supplies no contraction rate.
