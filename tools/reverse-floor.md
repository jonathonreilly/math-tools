---
name: Lower tails of predictions from coordinatewise minorization
does: Bound how often a positive event becomes nearly invisible after conditioning on many noisy observations.
use_when: Each independent coordinate channel dominates half of its own output marginal and multiplying those floors is prohibitive.
kind: concentration
field: Probability
status: proved
checked: Codex checked the reflection identity and tensor product induction by hand
source: Note 000064 [Lemma 13.9, p. 30](https://github.com/anthropics/crypto-notes/blob/a9d52cd52f439085d5bcb306a8c318cd258878e9/notes/000064-key-agreement-from-planted-clique/key-agreement-from-planted-clique.pdf)
found: 2026-12-22
---

## Statement

**PROVED** for independent input signs of arbitrary biases, each kept with probability $1/4$ and otherwise replaced by a fair sign. The note **CITED** prior reverse hypercontractivity results. Here is the useful sufficient condition in its proof.

**CHECKED.** Let $(X_i,Y_i)$ be independent pairs on finite spaces. Write $\mu_i,\nu_i$ for their marginals. Suppose every joint law dominates $\frac12\mu_i\otimes\nu_i$ pointwise. For $0\le f(Y)\le1$, $x=\mathbb E f>0$, $\zeta>0$,

$$\Pr\{\mathbb E[f(Y)\mid X]<\zeta x^2\}\le\zeta.$$

## Why it works

In one coordinate write the joint law as half product and half a law $J$ with the same marginals. Set $m=\mathbb Ea\,\mathbb Eb$, $c=\mathbb E_J ab-m$. Jensen gives $\mathbb E_J a^2b^2\ge(m+c)^2$. The product expectation of $a^2 b^2$ is $\mathbb E_J a^2\,\mathbb E_J(2\mathbb Eb-b)^2\ge(m-c)^2$ by Cauchy–Schwarz. Averaging gives at least $m^2$.

Apply the one-coordinate inequality to sections of nonnegative $a(X),b(Y)$ with all other coordinates fixed. The two marginal section means are functions of their respective remaining inputs, so induction applies without loss. Take $a$ the indicator of the bad event and $b=\sqrt f$. If that event has probability $p$, then $p^2x^2\le\mathbb E a^2 b^2\le p\zeta x^2$. For the paper's signs the least conditional probability is $3/8$ and the marginal is at most $5/8$.

## Limits

The square on $x$ matters for rare events. Only a coordinatewise joint floor and independence justify this proof. A product floor on the whole configuration can be exponentially small. No general Gibbs tensorization or paper formalization checked.

## Tried on

- **Yang–Mills (2026-12-22) — ARGUED, open as a test.** On independent links conditional on the complement, lower-bound survival of a coarse event through a partial redraw. Reject the application if the floor uses Haar rather than the actual conditional marginal and vanishes with increasing coupling, or if the two cuts have no common conditional product description. A lower tail alone cannot bound the whole partition defect.
