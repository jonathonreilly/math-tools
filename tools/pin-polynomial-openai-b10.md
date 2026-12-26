---
name: Simultaneous cycle avoidance by stable pin elimination
does: Bound the probability of many missed pins by a power of a mean return under the augmented law.
use_when: Cycles cost two until first marked and the exchange symbol is stable.
kind: concentration
field: Interchange processes
status: proved
checked: CHECKED by hand here from the stable symbol through normalization and the one-pin equality
source: [Family 271, §3, simultaneous pin test and splicing](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Spontaneous-magnetization-in-the-quantum-Heisenberg-ferromagnet-September-24-2026/paper.pdf) and [Family 271, §2, pin identities](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Blochs-Law-for-Finite-Range-Heisenberg-Ferromagnets-in-Three-Dimensions-October-5-2026/bloch-law-heisenberg.pdf)
found: 2026-12-22
---

## Statement

PROVED. Let $\pi$ permute a finite $V$ with base law $b$ for which
$F=\mathbb E_b\prod_i(x_i+y_{\pi(i)})$ does not vanish when all arguments have positive imaginary part. Independent Bernoulli transpositions interspersed with fixed permutations and limits of these laws suffice. Weight $b$ by $2^{n_D}/Z_D$ to form $\mathbb P_D$, where $n_D$ counts cycles avoiding $D$ and $Z_D=\mathbb E_b2^{n_D}$. For disjoint $E,T$, $m=|T|>0$, put $P=E\cup T$. Let $\sigma$ send each pin in $P$ to the next one along its cycle, after at least one step. Put $p_j=\mathbb P_P(j\in\sigma(T))$ and $r=m^{-1}\sum_{j\in T}p_j$. Then
\[
\mathbb P_E(\text{every cycle touching }T\text{ avoids }E)
\le 2^m(Z_P/Z_E)\prod_{j\in T}p_j\le (2r)^m .
\]
For $m=1$ the probability equals $2r/(1+r)$.

## Why it works

CHECKED. For each unmarked $q$ identify $x_q=y_q=t$ and take $[t]$. The pair $(x_i+t)(t+y_j)$ splices to $x_i+y_j$ and a fixed point pays two. Each lost cycle pays once. Differentiate in every $x_i$ for $i\in E$, put all $x$ to zero and divide by $Z_P$. This is the stable generating function of $\sigma(T)$ by differentiation and real specialization. Conditional presence of a subset uses further derivatives. Every remaining two-variable marginal $a+bz+cw+dzw$ has $bc\ge ad$ by solving for the root in $w$, hence nonpositive covariance. Chain the conditional bounds. The event is $\sigma(T)=T$. Deleting $T$ raises the weight by at most $2^m$, exactly by $1+\mathbf1_{\rm event}$ for one point.

## Limits

PROVED in §3 by partial symmetrization for the stated exchange laws. I did not independently check all stability closures or dense-time limits. A general mixture fails. For equally likely identity and $(13)(24)$, $T=\{1,2\}$, $E=\{3,4\}$, joint presence under $P$ is $1/2$ versus product $1/4$. Use the law before trajectory exposure. See also the separate all-cycle conditioning calculation in [next-pin](next-pin.md).

## Tried on

- Yang–Mills mass gap (2026-12-22) — ARGUED, untested. A positive strand representation of a seam would need this two-colour weight and stable output law. Check the first recoupling with two linked strands for positive covariance after a previous presence. Either a positive sign or a signed base law blocks this use. Reflection positivity alone supplies neither hypothesis.
- Random interchange on the cubic lattice (2026-12-22) — ARGUED. For long cycles, try sparse time cuts and check whether a change from weight two to weight one retains the splice identity. The displayed coefficient already fixes the weight at two.
