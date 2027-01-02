---
name: Coefficientwise negative parts in a quadratic certificate
does: Certify nonnegativity on a cone when an expanded polynomial has mixed signs concentrated on two cross terms.
use_when: Nonnegative substitutions leave a ternary quadratic with homogeneous polynomial coefficients.
kind: computation-to-proof
field: Polynomial inequalities
status: proved
checked: Codex checked the square completion and digit bounds by hand. Lean 4.37.1 kernel checked the packed tests for all seven substitutions and a negative control. See work/Offers.md.
source: https://github.com/yeohj0710/ai-found-math/blob/ccbc448282fb1845c0f7450de68fdf2ad5c1d6b1/studies/three-offers/paper/Three-Offer-Prophet-Inequality-EN-HJ-Yeo.pdf §§4–6, (6)–(7), pp. 4–6
found: 2026-12-28
---

## Statement

**PROVED.** Let $A,B,C,D,E,F$ be real polynomials in parameters ranging over a nonnegative orthant. Form $b,d$ from $B,D$ by replacing each coefficient $u$ by $\max(0,-u)$. If
$$
 A,C,E,F,\quad 4AC-b^2,\quad4AE-d^2,\quad4AF-2bd
$$
have nonnegative coefficients, then
$AX^2+BXJ+CJ^2+DXK+EK^2+FJK\ge0$
for all nonnegative parameters and $X,J,K\ge0$.

## Why it works

**CHECKED.** Substitute $B\ge-b,D\ge-d$. Multiply by $4A$ and complete $(2AX-bJ-dK)^2$. The remaining coefficients of $J^2,K^2,JK$ are the three tests. At $A=0$ the tests force $b=d=0$, which handles the degenerate face directly.

**CHECKED · separate implementation.** The paper uses seven linear substitutions in four nonnegative variables $a,b',c,d'$ giving sextic coefficients. Recover the three cross terms by pairwise sums of coordinate vectors minus diagonal values. For a homogeneous degree at most twelve use positions $i+13j+169k$ for the exponents of $b',c,d'$, setting $a=1$. The missing exponent follows from the degree. Evaluate in radix $2^{64}$. Add $2^{63}$ at each digit and inspect the high bits. Signed coefficients below $2^{63}$ in modulus cannot borrow across digits after this bias. Mask the complementary signs in the biased negation to recover the negative parts exactly. [Encoding proof and scope](../work/2026-12-26/b32/Offers.md) and [Lean check](../work/2026-12-26/b32/Offers.lean).

## Limits

This sufficient test can fail on nonnegative polynomials because it discards positive coefficients of $B,D$ and tests the residual coefficientwise. A new application needs fresh degree and carry bounds. The Lean check establishes the packed equalities, with the translation to polynomial signs and the real reduction checked by hand only.

## Tried on

- Yang–Mills (2026-12-28) · **ARGUED, untested.** Test a homogeneous three-variable remainder after a positivity-preserving substitution in a finite transfer comparison. A negative residual coefficient kills this certificate on that cone, without refuting the inequality. No uniform Wilson reduction supplied.
- Three-offer prophet inequality (2026-12-28) · **CHECKED** all seven packed cases passed with a failing-sign control. The paper's numerical coefficient counts were unnecessary.
