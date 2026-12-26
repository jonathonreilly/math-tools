---
name: Near-full rank of color-restricted star exchanges
does: Remove a possible atom at zero in an average of large exchange matrices by counting only leading closed walks.
use_when: Permutations retain distinct labels and a transposition is allowed only across two types.
kind: algebraic
field: Arithmetic geometry and combinatorics
status: proved
checked: Codex checked the adjacent cancellation, the color factor, the normalization and polynomial majorant. The abstract category rank formula was not verified.
source: "[Exchange map rank proposition and proof](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/The-Riemann-hypothesis-for-elliptic-curves-over-Q-and-their-symmetric-powers-December-19-2026/build/main.tex#L32664-L32723)"
found: 2026-12-26
---

## Statement

PROVED. Independently color $N+1$ distinct labels red or blue with equal probabilities. On all $(N+1)!$ permutations let $B$ be the symmetric adjacency matrix for swapping position 0 with $j\in\{1,\dots,N\}$ only when their current labels have different colors. For fixed $k\ge1$, the expected normalized trace of $(B/\sqrt N)^{2k}$ tends to $2^{-k}\binom{2k}k/(k+1)$ and odd moments vanish. In particular
$$E\,\operatorname{rank}_{\mathbb Q}(B)/(N+1)!\ \longrightarrow\ 1.$$
For the rectangular exchange from red-at-zero to blue-at-zero use half the rank of $B$. This is a binomial average over color counts.

## Why it works

PROVED. Each visited outer position in a closed walk must recover its own label. The contribution from fewer than $k$ positions is $O_k(1/N)$ after scaling. With $k$ positions each is used twice. At the first repeat the original label must already be at zero. All previous steps brought fresh labels, so this repeats the immediately preceding position. Erase the adjacent pair and continue. Exactly the noncrossing pairings survive, each with $N(N-1)\cdots(N-k+1)$ assignments of positions. Each fresh label permits a move with conditional probability $1/2$. Its return is automatic after the inner moves cancel. This gives $2^{-k}$, even though successive edge permissions are dependent.

CHECKED. The limiting moments are those of $\pi^{-1}\sqrt{2-x^2}$ on $[-\sqrt2,\sqrt2]$ by the substitution $x=\sqrt2\sin t$. Integrate $(1-x^2/2)^{2l}$, a nonnegative majorant of the zero indicator on the **whole real line**. First send $N$ to infinity with $l$ fixed by the moment calculation. Then send $l$ to infinity by dominated convergence on the limiting support. The real and rational ranks coincide for this integer matrix.

## Limits

No fixed-color-count uniformity is implied. Monochromatic labels give rank zero. The proof uses characteristic zero, and the limiting density is positive near the origin. Vanishing null fraction supplies no lower bound on nonzero singular values.

## Tried on

- Yang–Mills (2026-12-26) · CHECKED, failed as a gap criterion. Even this model has no uniform exclusion interval around zero in the rescaled limiting spectrum. A sparse set of low energies can disappear altogether in normalized moments. The combinatorics may still count surviving terms in symmetrized boundary tests.
