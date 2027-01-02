---
name: Compressing shuffles by complete translation orbits
does: Turn an invariant shuffle product in characteristic p into a smaller shuffle with a norm kernel.
use_when: Shuffle weights depend only on differences and the specialization substitutes a complete orbit for every variable.
kind: algebraic
field: Positive characteristic algebra
status: proved
checked: CHECKED the additive polynomial specialization by a direct orbit count.
source: https://arxiv.org/pdf/2612.36308v1#page=18 PDF pp. 18–23, §§4–5, main homomorphism and cyclic action proof
found: 2026-12-28
---

## Statement

**PROVED mechanism, CHECKED specialization.** Work over a field of characteristic $p>0$ and take $\xi\ne0$. In each degree use symmetric polynomials invariant under simultaneous translation by $\xi$. For a polynomial $K$ multiply degrees $a,b$ by summing over all subsets $S$ of size $a$ of the $a+b$ slots:
$$ f(x_S)g(x_{S^c})\prod_{i\in S,j\notin S}K(x_i-x_j).$$
Define $\Phi$ to be zero on degrees indivisible by $p$ and otherwise replace the variables in successive blocks of $p$ by $(y_i+k\xi)_{k\in\mathbb F_p}$. Then $\Phi(f\star_Kg)=\Phi(f)\star_{K'}\Phi(g)$ with $K'(t)=(\prod_{k\in\mathbb F_p}K(t+k\xi))^p$.

## Why it works

**CHECKED.** When the total degree is divisible by $p$, rotate all blocks by one step. Equal summands on free orbits sum to zero. Fixed subsets are unions of blocks, forcing both degrees divisible by $p$. For each pair of opposite blocks each difference occurs $p$ times. The remaining case has both sides zero by grading. Whole-block permutations give symmetric outputs.

## Limits

Rational factors require that all substitutions into denominators exist or a separate cancellation proof. Coincident shifts cannot simply be substituted. I did not verify the general formal group base changes, infinitesimal case or completions.

## Tried on

- Yang–Mills (2026-12-28). ARGUED · No direct use. Orbit sizes do not vanish over the real or complex coefficients of the Wilson partition function.
