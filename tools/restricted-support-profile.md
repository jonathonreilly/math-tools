---
name: From capped tests to a support profile
does: Removes a support-dependent likelihood cap at a fixed loss in a Dirichlet lower bound.
use_when: An entropy or localization argument only handles moderately bounded densities on each support.
kind: local-to-global
field: Markov chains
status: proved
checked: Codex checked the exact layer sum and the discarded-mass charge by hand.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Critical-mixing-in-the-Sherrington-Kirkpatrick-model-September-25-2026/paper.pdf §14, removal of the test-function bound
found: 2026-12-22
---

## Statement

**PROVED** for the critical heat bath. **CHECKED** for a probability $\mu$ on a finite space with $D(f)=\frac12\sum_{x,y}w_{xy}(f(x)-f(y))^2$, $w_{xy}\ge0$ symmetric. Assume $\mu$ has full support. Suppose for every nonnegative $g$ with $\mu g^2=1$, $0<p_g=\mu(g>0)\le1/2$ and $\|g\|_\infty^2\le100/p_g^2$ one has $D(g)\ge c\log(1/p_g)$, $c>0$. Then every real $f$ with $0<p=\mu(f\ne0)\le1/2$ satisfies
\[
 D(f)\ge(49/200)c\log(1/p)\,\mu f^2.
\]
For arbitrary $f$, $D(f)\ge(49/200)c\log(2)\operatorname{Var}_\mu f$.

## Why it works

**CHECKED.** Put $g_j=\min((|f|-2^j)_+,2^j)$, $A_j=\mu g_j^2$, $p_j=\mu(|f|>2^j)$ for all integer $j$. For $2^m\le u<2^{m+1}$ the sum of squared layers is $4^m/3+(u-2^m)^2\ge u^2/4$ by completing a square. Squared increments sum to at most the original squared increment because the nonnegative increments telescope in absolute value. Drop zero layers and those with $A_j<4^jp_j^2/100$. The previous layer saturates on the current support, so a dropped layer costs at most $(4p_j/100)A_{j-1}\le A_{j-1}/50$. The rest pass the cap after normalization, and $\log(1/p_j)\ge\log(1/p)$. Split a general test above and below a median for the last assertion.

## Limits

The restricted estimate must hold simultaneously for all tests. A bounded generator cannot pay an unbounded logarithm with a uniform positive constant on a nonatomic space. I did not check all SK estimates furnishing the restricted profile.

## Tried on

- **ARGUED · Yang–Mills (2026-12-22) · failed for the full logarithmic profile.** For a normalized reversible transfer step $D=I-P$ the energy of a unit vector is at most two. Indicator tests on arbitrarily small sets violate any fixed positive logarithmic profile. The same layer proof works with a nonincreasing bounded right-hand profile, including a constant. That can test a gap but does not sum multiplicities.
