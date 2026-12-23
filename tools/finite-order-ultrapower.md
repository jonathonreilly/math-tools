---
name: Gluing finite lexicographic order tests by ultrapower
does: Represent a total linear preorder by one normalized functional in an ordered real field extension.
use_when: Every finite comparison list can use its own small parameter but no single real scale suffices.
kind: logic
field: Ordered vector spaces and formal probability
status: proved
checked: Codex checked the finite signs, normalization and filter argument by hand, no Lean replay
source: https://hexagonmath.org/2612.05696v1 §7.1, Theorem 6.2 II to III, pp. 63–65 and 75–82
found: 2026-12-22
---

## Statement

PROVED. Let \(K\subset\mathbb R\) be a subfield, \(V\) a \(K\)-vector space with a complete transitive preorder compatible with addition and multiplication by positive \(K\)-scalars, and \(e\succ0\). There is an ordered field extension \(F\) of \(\mathbb R\) and \(K\)-linear \(E:V\to F\) with \(E(e)=1\) and \(x\succeq y\iff E(x)\ge E(y)\). For a unital space of real gambles take \(e=1\) on a nonempty state space and require strict preference for pointwise dominance strict somewhere. The resulting functional respects that strict dominance.

## Why it works

On \(\operatorname{span}(S\cup\{e\})\) for finite \(S\), choose a positive order unit \(u\) dominating a basis up to sign, for instance the sum of absolute basis vectors in the preorder. The real cut \(\sup\{r\in K:ru\preceq x\}\) is finite and linear by bracketing with elements of the dense subfield. It sends \(u\) to 1. Recurse on its kernel, extending lower functionals linearly, stopping at total indifference. This gives finite lexicographic coordinates.

CHECKED. Evaluate the list as coefficients of increasing powers of \(\epsilon>0\). Only finitely many differences in \(S\), and \(e\), need correct signs, so one small \(\epsilon_S\) works. Divide by the positive value on \(e\) and extend linearly to \(V\). Take the germ of these functionals along an ultrafilter on finite subsets containing every inclusion tail. Each given comparison holds on a tail. Linearity holds everywhere and constant germs embed the reals.

## Limits

Choice is used. The extension need not be Archimedean, and the individual functionals need not be globally positive. I read the construction in the printed Lean but did not replay the project. The stronger Hahn-series claim is outside the formalization.

## Tried on

- ARGUED — Yang–Mills (2026-12-22), failed as a uniformity argument. A positive infinitesimal gap can have standard part zero. Ask for one positive real lower bound before passing to any ultralimit.
