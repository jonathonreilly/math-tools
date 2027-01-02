---
name: Strict signs by eliminating the largest decay rate
does: Certify positivity at every positive time from a finite list of polynomial evaluations at zero.
use_when: Signed terms cancel to high order, rates repeat and positivity is needed on a half-line.
kind: computation-to-proof
field: Exponential polynomials
status: proved
checked: CHECKED by Codex by integrating the reverse recursion and deriving a two-emitter test.
source: https://github.com/DelicateNorman/dicke-pair-onset/blob/f1d53528e6ae74069430aa1a82288b7762e493ba/proof.pdf §§6–10, pp. 7–11, especially §7 on elimination and §9 on poles
found: 2026-12-28
---

## Statement

PROVED. Let $F(u,z)=\sum_{r,j}P_{rj}(z)u^je^{-ru}$ be a finite sum with rational polynomial coefficients and nonnegative integer rates and powers. At each nonzero stage save $F(0,z)$, take the largest remaining rate $R$, and replace $F$ by $(\partial_u+R)F$. If every saved coefficient is nonnegative then every coefficient in $z$ of the original function is nonnegative for all $u>0$. A coefficient is strictly positive for all $u>0$ if at least one corresponding saved coefficient is positive. For strict positivity even at $z=0$ check the constant coefficient.

## Why it works

Update a term at rate $r$ by replacing $u^j$ by $(R-r)u^j+ju^{j-1}$, omitting the derivative at zero degree. The highest degree at $R$ falls and no other degree increases. If $G$ is the next stage,
\[
 F(u,z)=e^{-Ru}F(0,z)+\int_0^u e^{-R(u-s)}G(s,z)\,ds.
\]
The positive kernel propagates the signs backwards. In Laplace coordinates save the sum of simple-pole coefficients and replace $a_m$ at each pole $-r$ by $(R-r)a_m+a_{m+1}$.
 
CHECKED independently for two emitters. In units $\tau=2u$ both successive downward rates are 2. From initial excitation probability $p$ the population of the symmetric one-excitation state is $[2p(1-p)+2\tau p^2]e^{-2\tau}$, by integrating the feed $2p^2e^{-2\tau}$. The double-to-zero coherence is $p(1-p)e^{-\tau}$ since the decay rate there is half the upper population rate. Subtract half that one-excitation population from the coherence and multiply by $(1+x)^2$, $x=p/(1-p)$. This gives $H=x(e^{-2u}-e^{-4u})-2u x^2e^{-4u}$. At $x=1$ the rates $4,4,2$ give saved values $0,0,4$, proving strict positivity with a double zero at the origin.

For a moving simple root with $H_x<0$, the paper tests $HH_{ux}-H_xH_u$ after shifting $x=1+z$ once the root is known to exceed one. At the root this reduces to $-H_xH_u$. Here the mixed expression divided by $x^2$ is $(4u-2)e^{-6u}+2e^{-8u}$. Elimination at $8,6,6$ gives $0,0,8$. [Lean](../work/2026-12-26/b34/Checks.lean) checks the polynomial expansion, both elimination tables and a negative control. It does not check the differential equation.

## Limits

Sufficient only. For example $(1-2e^{-u})^2+1/10$ is positive, yet the first transformed value is $2(11/10)-4<0$. A continuous rate distribution need not terminate. I did not rerun the finite-size certificates of the paper.

## Tried on

- Yang–Mills (2026-12-28) — ARGUED replace the top-rate step by a common shift of the two equal-volume action distributions. Use integer moments in a finite window and pay for the omitted tails relative to the smaller-box product. The unbounded elimination sequence cannot simply be declared successful. See the coverage report for an explicit conditional test.
- Dicke no-return problem (2026-12-28) — CITED the source reports exact signs through $N=32$. A uniform recurrence for the signs is still missing.
