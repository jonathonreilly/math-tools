---
name: Finite-mode converse for a diagonal return
does: Upgrade indistinguishability of a noisy row to convergence of an integrated diagonal norm.
use_when: There is a uniform trace bound at half the time used to factor the pair.
kind: comparison
field: Transfer operators
status: proved
checked: 2511 W17 verified compression and the tail, conditional on the earlier heat bound in the application
source: [Methods L486–505](https://github.com/jonathonreilly/qubit-lattice-axiom-framework/blob/claude/ym4d-hard-route/.claude/science/physics-loops/ym4d-hard-route-20261030/library/prior/openai-dec-methods-astra63.md#L486-L505) [Methods L527–535](https://github.com/jonathonreilly/qubit-lattice-axiom-framework/blob/claude/ym4d-hard-route/.claude/science/physics-loops/ym4d-hard-route-20261030/library/prior/openai-dec-methods-astra63.md#L527-L535) [check C90–93](https://github.com/jonathonreilly/qubit-lattice-axiom-framework/blob/claude/ym4d-hard-route/.claude/science/physics-loops/ym4d-hard-route-20261030/library/prior/openai-dec-methods-astra63-check.md#L90-L93)
found: 2026-12-19
---

## Statement

Along a sequence let $R\ge0$ be positive trace class on $L^2$ of a standard probability space, $\|R\|_{HS}=1$, $\sup\operatorname{Tr}\sqrt R<\infty$. Draw $(X,Y)$ with density $|R(x,y)|^2$. Report $U,V$ independently from the respective coordinates by the same channel with bounded nonnegative density $g_u$ against a probability reference, normalized pointwise. Let $q_x$ be the density of $V$ given $X=x$ and $m=E q_X$. Put $A=E_{X,X'}(\int\sqrt{q_X q_{X'}})^2$ for independent inputs and $J=\int\|\Sigma_u\|_{HS}du$, $\Sigma_u=R^{1/2}g_uR^{1/2}$ with $g_u$ acting by multiplication. Then $A\to1$ iff $J\to1$.

## Why it works

If $A\to1$, Hellinger comparison gives joint report density tending to $m\otimes m$ in $L^1$. The difference is the Gram kernel of $\Sigma_u-m(u)R$. Testing against the sign or complex phase of any matrix entry in both variables bounds its integrated absolute value by the square root of this $L^1$ error. Compress to the largest $k$ eigenvalues of $R$. For positive $B$ the omitted Hilbert–Schmidt norm is at most $t+2\sqrt{t\operatorname{Tr}B}$ with $t=\operatorname{Tr}((1-P_k)B)$. Integrate using $\int\Sigma_u=R$ and $\sum_{i>k}r_i\le(\operatorname{Tr}\sqrt R)^2/k$. Conversely the positive conditional operator obeys $K^2\le K$, so $E q_X(u)^2\le\|\Sigma_u\|_{HS}^2$. Cauchy–Schwarz gives $\int\sqrt{\operatorname{Var}q_X(u)}du\le\sqrt{J^2-1}$, forcing pairwise variation to vanish.

## Limits

First pass to the sequence limit at fixed rank. Without uniform tails [a rare copied label](thermal-insertions.md) can separate the tests.

## Tried on

- Yang–Mills mass gap (2026-12-19): Worked conditionally in a fixed box with full retention. For normalized $T^{b/2}$ this needs the quarter-period heat trace. The cited bound was not rederived and can grow with spatial volume, so the density problem stays open.
