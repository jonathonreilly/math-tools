---
name: Repairing exceptional recurrence indices by double reflection
does: Extend a rational q-recurrence from a tail to all indices using an infinite family of finite reflection symmetries.
use_when: Removing a common polynomial factor loses equations at its roots on a geometric progression.
kind: algebraic
field: Quantum knot invariants
status: proved
checked: CHECKED by Codex via the two reflections below. The knot specialization input AD 2.94 is CITED.
source: https://github.com/formal-math-library/quantum-topology/blob/4934c65b02a1a91fbdcd7ddc4a69bfd1e335ccbf/wiki/papers/aenv-augmentation-a-polynomial.html §§3, 5, AD 1.55 and AD 2.94–96
found: 2026-12-28
---

## Statement

**PROVED** AD 1.55 gives a primitive least-order recursion for reduced symmetric knot colours. **CHECKED** abstraction of §5, with the symmetry made explicit. Let \(q,a\) be independent indeterminates and \(f_n\in\mathbb Q(q,a)\) for \(n\ge0\). For infinitely many integers \(N\to\infty\) suppose all \(f_i\), \(0\le i\le N\), are regular at \(a=q^{-N}\) and there
\(f_{N-i}=u_N f_i\) for a common nonzero multiplier independent of \(i\). For \(c_0,\ldots,c_d\in\mathbb Q(q)[a^{\pm1},x^{\pm1}]\), suppose
\[
\sum_{j=0}^d c_j(a,q^n) f_{n+j}=0\quad(n\ge n_0).
\]
Then the relation holds for every \(n\ge0\). It suffices to have the stated regularity and symmetry on each fixed initial segment and its reflection for infinitely many large \(N\).

## Why it works

**CHECKED**. Fix \(m\ge0\). Evaluate the tail relation at \(n=N-m-d\) and specialize. Reverse \(j\), cancel \(u_N\). Since \(q^{N-m-d}=a^{-1}q^{-d}/q^m\), the result is the recurrence at \(m\) with coefficients
\[
(Rc)_i(a,x)=c_{d-i}(a,a^{-1}q^{-d}/x).
\]
Its residual is a fixed rational function of \(a\) vanishing at infinitely many distinct values, so it is zero identically. Now **repeat** with \(Rc\). The substitution and the reversal are both involutions. This second pass restores the original coefficients even at the exceptional indices.

## Limits

A polynomial common factor in \(x\) can kill finitely many equations before division. For instance \(f_n=\mathbf1_{n=0}\) obeys \((x-1)f_n=0\) at \(x=q^n\) but fails after cancellation. A pole in a moving colour or a multiplier depending on the colour requires separate control. **CITED**. [AD 2.93–94](https://github.com/formal-math-library/quantum-topology/blob/4934c65b02a1a91fbdcd7ddc4a69bfd1e335ccbf/wiki/papers/aenv-augmentation-a-polynomial-background.html#Befe20f42) compares each fixed colour with its reflection for all sufficiently large even \(N\) at \(q=-t^{-N},a=q^{-N}\). **CHECKED**. The substitution in \(q\) is injective by transcendence. Taking a maximum of finitely many thresholds gives the weaker window hypothesis with multiplier one. I did not replay the knot identity. The paper's general augmentation comparison remains conjectural.

## Tried on

- **ARGUED · Yang–Mills (2026-12-28).** No direct use. Ordinary SU(2) labels have no demonstrated moving upper reflection compatible with the Wilson coefficients.
- **ARGUED · AJ and augmentation conjectures.** Try this before specializing a primitive annihilator. Test regularity at the reflected endpoint first. It cannot identify the resulting classical variety. Open.
