---
name: Rare coefficients from entropy under conditioning
does: Turn a uniform entropy comparison on projected laws into a polynomial tail for every irreducible coefficient.
use_when: A large coefficient forces at least one rare event visible from a complementary restriction.
kind: concentration
field: Representation theory and information theory
status: proved
checked: Rebuilt the rare tests, conditional entropy cost and dimension exponent (Codex, by hand)
source: OpenAI 238 [§11, entropy comparisons under changes of measure, arbitrary-tilt theorem](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/From-partial-permutation-information-to-Fourier-bounds-September-26-2026/main.pdf)
found: 2026-12-22
---

## Statement

PROVED. Suppose $128\mid n$, $n>0$, and a probability space with law $P$ carries $g\in S_n$. Fix a common event $F$ of probability $a>0$. For every law $Q\ll P$ with $Q(F)=1$, require

$$
 {\rm KL}(Q\|P)\ge E_X {\rm KL}(Q_{g|X}\|U_X)-n^{-2}
$$

where $X$ is a uniform subset of size $127n/128$ and $U_X$ uniform on injections. For a unitary irreducible $\rho$ of degree $D$ and unit $u,z$,

$$
 P(F,\ |\langle z,\rho(g)u\rangle|\ge D^{-1/8})\le C D^{-1/256},
 \qquad
 \|E[\rho(g)\mid F]\|\le D^{-1/8}+CD^{-1/256}/a .
$$

One can take $C=2e\,128^2 C_{20}$ with the reciprocal degree constant defined in [coset Plancherel](coset-plancherel.md).

## Why it works

CHECKED. Condition on the displayed intersection $A$ if nonempty in probability. This costs exactly $\log(1/P(A))$. Split $u$ across $b=128$ complementary observations by assigning each product type of the block subgroups to its first degree $\le D^{1/b}$. The orbit of each piece under its omitted block spans dimension at most $C_{20}D^{22/b}$. Its translated span depends only on the observation. A large coefficient forces some projection of $z$ onto such a span to have norm at least $D^{-1/8}/b$. Schur averaging and Markov bound each test's uniform probability by $b^2 C_{20}D^{-37/64}$.

Each partition has total conditioned test probability at least one. For probabilities $p,q$ of a test, binary entropy costs at least $p\log(1/q)-\log 2$. Round the exponent down to $1/2$, average over blocks and partitions, and use the hypothesis. This gives $\log D/(2b)-\log(2b^2 C_{20})-n^{-2}$ as a lower bound on the cost. Split the conditional expectation at the threshold.

## Limits

ARGUED. The hypothesis is a comparison even after rare conditioning. A KL bound for the original law alone cannot be inserted. The event must be fixed before choosing the coefficient. The exponent gives nothing on one-dimensional sectors. I did not verify any proposed shuffle input to this abstract theorem.

## Tried on

- Yang–Mills (2026-12-22). ARGUED, open. Try dropping a random spatial patch while retaining a test for a large normalized slab coefficient. First tilt onto the rare large-coefficient event and measure the discrepancy of a retained plaquette against the proposed reference. A single marginal with an extensive entropy penalty at zero tilt already defeats a small-error comparison. No uniform tilt estimate is available here.
