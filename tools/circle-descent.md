---
name: Rational digits from several decomposition groups
does: Use two norm-one tests per prime to make a whole tuple fixed by a generating family of subgroups.
use_when: No one inverted prime has a unique extension but the place stabilizers together detect rationality.
kind: rigidity
field: Arithmetic descent
status: proved
checked: Codex by hand, the quotient unit, sign removal and digit induction
source: https://hexagonmath.org/2612.08137v1 §2 theorem on simultaneous rationality, first paragraph and digit recovery
found: 2026-12-26
---

## Statement

PROVED, recovery direction. Let $F/\mathbb Q$ be finite totally real Galois, $S$ a finite set of rational primes, $A=\mathcal O_F[S^{-1}]$, $q>3$ a rational prime outside $S$. For $p_i\in S$ let $H_i$ be the subgroup fixing **each** place above $p_i$. Suppose these groups generate the Galois group. Choose positive integers $D_i$ with $-D_i$ square in $\mathbb Q_{p_i}$ and nonsquare at every completion over the other members of $S$.

Given $z_j,X_i\in A$, $1\le j\le m$, take nonzero $Y_i\in qA$ with $2\mu_S(Y_i)>2\max_j h(z_j)+\log 2$, where $\mu_S$ is the logarithm of the norm of the outside-$S$ numerator ideal divided by the field degree and $h$ is absolute logarithmic height. Form
$$
 b_i=1+2\sum_{j=1}^m z_jY_i^{2j}-2X_iY_i^{2m+2}.
$$
If $1-D_i y^2$ is a square in $A$ for both $y=Y_i,Y_i b_i$ for each $i$, all $z_j$ are rational.

## Why it works

CHECKED. Write $\lambda=s+y\sqrt{-D_i}$ of norm one. Extend $\sigma\in H_i$ fixing the radical. The quotient $\sigma\lambda/\lambda$ is a unit away from $S$ by the norm, above other inverted primes by nonsplitting and above $p_i$ by the two fixed local roots. It has modulus one at infinity. Its square is 1 modulo $q$, hence 1 by taking the norm of the difference. Thus $y^2$ is fixed. The common sign ambiguity for $b_i$ disappears modulo $q$. Subtract the two digit expansions and divide by $2Y_i^2$. The first difference is divisible by $Y_i^2$, so its height would exceed its upper bound unless zero. Repeat, then use generation.

## Limits

In a nonabelian field a single chosen decomposition group need not fix all the places. The test alone does not produce witnesses. PROVED in the paper, the forward construction chooses $Y_i$ divisible by earlier ordinates so the final square absorbs their product. I did not replay the imported lifting lemma or the full elimination.

## Tried on

- Yang–Mills (2026-12-26) · ARGUED. No use seen. A group fixing a digit exactly is a different input from controlling a transfer eigenvalue.
- Hilbert’s tenth problem over rings of algebraic numbers (2026-12-26) · ARGUED. Test whether the place stabilizers have a common nonrational fixed field first.
