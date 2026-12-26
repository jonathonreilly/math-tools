---
name: Entropy cost of reversing two grid permutations
does: Bound a four-factor trace by a weighted probability that two noncommuting updates admit the opposite order.
use_when: Two line groups have trivial intersection and reversed factorization forces distinct outputs.
kind: counting
field: Entropy and finite group harmonic analysis
status: proved
checked: Rebuilt the involution on trace words, priority integral and light-mass loss (Codex, by hand)
source: OpenAI 238 [§3, entropy proposition and positive line coefficients, Theorem 1.1](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Compatibility-entropy-and-the-spectrum-of-a-Thorp-sweep-September-26-2026/paper.pdf)
found: 2026-12-22
---

## Statement

PROVED. In an $A\times D$ board with $n=AD,\ m=\sqrt n,\ m/2\le A,D\le2m$, let $R=(S_D)^A,\ C=(S_A)^D$ permute within rows and columns. Write $U$ for independent uniforms and $\mathcal I=\{(r,c):cr\in RC\}$. Equivalently for each $j$ the $A$ values $c_{r_i(j)}(i)$ are all different. For absolute $L,C_0>0$ and sufficiently large $m$, put $\theta=1-L/\log m>0$. For arbitrary nonnegative weights $w_v$ on individual line groups,

$$
 \frac{n!}{|R||C|}E_U[1_{\mathcal I}\prod_v w_v]
 \le e^{C_0 n^{0.54}}\prod_v\|w_v\|_{1/\theta}
$$

with line probability norms. For positive semidefinite line convolution operators on the individual line groups $H_v$, written $Z_v=|H_v|^{-1}\sum_{h\in H_v}z_v(h)h$, take $w_v=|z_v|^2$. The left side then bounds $\operatorname{Tr}_{\rm reg}(FGFG)$ from above, where $F,G$ multiply the row and column operators respectively in the group algebra of $S_n$. This last comparison needs no balance.

## Why it works

CHECKED. A trace word $r c r' c'=1$ has at most one completing pair since $R\cap C=\{1\}$. Exchanging the pairs is an involution. Cauchy–Schwarz bounds the word sum by squared coefficients of the first pair. Inversion gives $\mathcal I$ and preserves those squares. The identity coefficient costs $n!$ in regular trace.

PROVED. For any law $Q$ on compatible pairs, expose rows, then columns in random priority order, predicting within a column in fixed order. The KL cost includes the marginal deficits and the extra cost of avoiding previously used outputs. Discard clumps with over $m^{.01}$ rows sending $j$ to the same column, and heavy predictions with atom above $m^{.01}/u$ when $u$ choices remain. Their expected counts are bounded by a constant times the corresponding entropy deficits plus one, divided by $\log m$, using falling-factorial counting and binary KL respectively.

CHECKED. When heavy mass is at most half, normalize on light values before pricing forbidden outputs. Given the full data, at priority $x$ the expected allowed light mass is $1-x+x\alpha$, with same-column exception $\alpha\le\min(1,2m^{.02}/u)$ off clumps. Integrating the negative log gives $1+\alpha\log\alpha/(1-\alpha)$ by limits. Dropping heavy outcomes and cases of heavy mass above half loses at most three times expected heavy mass. Summing the remaining deficit costs $O(Dm^{.02}\log^2 m)$. This leaves $n-O(n^{.54})$ nats plus $\theta$ times the marginal deficits. Gibbs duality prices the weights and Stirling cancels the leading $n$.

## Limits

ARGUED. Still an exponentially large error. The paper uses high multiplicities and a separate low-level bound. I checked the local accounting, not every large-deviation constant or the other entropy routes. Nontrivial subgroup intersection would require counting completions.

## Tried on

- Yang–Mills (2026-12-22). ARGUED, open as a diagnostic. Compare two orders of slab gluing. Test uniqueness of completion modulo gauge and count residual flat holonomies. A positive-dimensional family without a compensating measure estimate kills the discrete argument. Bulk cancellation alone leaves an error much too large for the Wilson target.
