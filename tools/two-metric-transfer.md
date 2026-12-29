---
name: Descending a finite measure and a bounded weight by different moments
does: Rank-one relative adjoints descend an integrable volume and a separate bounded semipositive metric while controlling poles.
use_when: One line controls integrability and another controls the sought sections, with different good components over a boundary divisor.
kind: local-to-global
field: Complex algebraic geometry
status: proved
checked: CHECKED by Codex for the order normalization, moment exponents, frame changes and pole support
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Anticanonical-nonvanishing-from-smooth-semipositivity-September-26-2026/build/source/sections/transfer.tex#L19-L341 (§ on two-metric transfer) | https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Anticanonical-nonvanishing-from-smooth-semipositivity-September-26-2026/build/source/sections/induction.tex#L90-L234 (§ on maximal base and rank)
found: 2026-12-26
---

## Statement

**PROVED.** Over $\mathbb C$ take projective birational morphisms $Y\xrightarrow{r}\bar Y\xrightarrow{\bar\pi} X$ and an equidimensional surjection $\bar f:\bar Y\to S$ with connected general fiber. Assume $X,Y,S$ smooth connected projective, $\bar Y$ normal projective. Write $f=\bar f r$, $\pi=\bar\pi r$. Let $D\ge0$ integral and $J=-K_X+D$ carry a semipositive singular metric of finite mass $\int|s_D|^2_{h_J}$, viewing the canonical section as a $J$-valued top form. Let $L$ carry a semipositive metric with locally bounded weights. Suppose $k>0$ integral and a nonzero rational section $\rho$ of $k\bar\pi^*L$ has no poles dominating $S$. Require generic fiber section rank one for $K_{Y/S}+\pi^*(J+jkL)$ for **every** integer $j\ge0$.

After a common power of $\rho$ and corresponding multiplication of $k$, one gets a bounded-weight semipositive line $A$ on $S$, a nonzero regular section $e$ of $k\bar\pi^*L-\bar f^*A$ and an effective integral $D_S$ such that $-K_S+D_S$ has a finite-mass semipositive metric in the same sense. Every component above a prime of $D_S$ is exceptional over $X$ or in the pullback boundary. A section of $aA+bD_S$, $a>0,b\ge0$ integral, thus lifts if nonzero to a nonzero section of $akL+cD$ for some integer $c\ge0$.

## Why it works

**PROVED.** For each base prime $T$ take $c_T=\min_{Q\mapsto T}\operatorname{ord}_Q\rho/\operatorname{ord}_Q\bar f^*T$. Clear denominators. Set $A=\mathcal O(\sum c_TT)$ and divide out the corresponding pullback. The result $e$ is regular and nonzero generically on at least one component over each $T$. With local frames $v,ds$ of $A,K_S$ put
$$V_j=\int_{Y_s}|(\pi^*s_D/f^*ds)(ef^*v)^j|^2_{h_J h_L^{jk}}.$$
Rank one and relative Bergman positivity (**CITED**) make $-\log V_j$ plurisubharmonic on a common open after extension.

**CHECKED.** For $s_1=t^\ell$ and upstairs top-form order $q$, the Jacobian gives exponent $2(q-\ell+1)/\ell$ in the lower bound for $V_0$. A component with $q=0$ suffices to avoid a correction. Otherwise add enough boundary to cancel the pole of $-\log V_0$ by adding $\log|s_{D_S}|^2$. For large $j$ use the component with $e$ generically nonzero instead. There $C_1 C_2^j|s_1|^{2b}\le V_j\le C_3^jV_0$ locally with $b$ fixed. The decreasing limit of regularized tail suprema of $-j^{-1}\log V_j$ loses both the boundary exponent and the canonical frame change, leaving a bounded weight for $A$. Pull back and multiply by $e^a$. Only the allowed poles survive birational pushdown.

## Limits

The two good components may differ. Missing rank one at zero, or normalizing only on a nonequidimensional resolution, breaks the proof. No uniform pole order or quantitative convergence across a family is asserted. I did not audit Bergman extension or the cover construction.

## Tried on

- **Yang–Mills (2026-12-26), ARGUED.** High trace powers select the ground state but can discard a large excited multiplicity. Test a diagonal transfer with many equal subleading eigenvalues. The high-root limit stays one after top normalization while the finite-power trace grows. This use fails.
