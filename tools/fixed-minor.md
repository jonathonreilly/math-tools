---
name: A uniform block minor from two leading-index sets
does: Choose one compression for a whole family even when triangular frame changes depend on the input.
use_when: Reference kernels and images are known and some frame coordinates may be missing.
kind: algebraic
field: Algebraic geometry
status: proved
checked: Codex checked injectivity on both sides and the one-row failure of a usual pivot choice. Geometric frame construction not checked.
source: "[Ordered branch frames and first blocks](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/The-Tate-conjecture-for-divisors-in-positive-characteristic-December-19-2026/build/main.tex#L3059-L3152) · [Conclusion of the test theorem](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/The-Tate-conjecture-for-divisors-in-positive-characteristic-December-19-2026/build/main.tex#L3153-L3200)"
found: 2026-12-26
---

## Statement

PROVED. Let $\Phi:k^I\to k^J$ have rank $n>0$ over a field, with finite totally ordered index sets. For any subspace $S$, let $\operatorname{in}S$ be the set of first nonzero indices of its nonzero vectors. Fix
$$I_0=I\setminus\operatorname{in}(\ker\Phi),\qquad J_0=\operatorname{in}(\operatorname{im}\Phi).$$
Let $M$ have finite positive dimension $m$, and $I'\subset I,\ J'\subset J$. For a family of maps $\Psi:k^{I'}\otimes M\to k^{J'}\otimes M$, suppose on the desired inputs there are linear embeddings of the two spaces into the corresponding full block spaces which preserve the first nonzero block. They may depend on the input. Require them to take $\ker\Psi$ into $(\ker\Phi)\otimes M$ and $\operatorname{im}\Psi$ into $(\operatorname{im}\Phi)\otimes M$, respectively.

Compress every $\Psi$ to block columns $I_0$ and block rows $J_0$, inserting zeros for missing indices. This fixed square matrix of size $nm$ has rank $m|I_0\cap I'|$ on desired inputs, with fractional loss at most $|I\setminus I'|/n$. On any other input compression preserves all upper bounds on rank.

## Why it works

CHECKED. Elimination gives $|\operatorname{in}S|=\dim S$ and hence $|I_0|=|J_0|=n$. The leading blocks of $S\otimes M$ have exactly the same index set as $S$. Apply a functional nonzero on the first block for one inclusion, and use a pure tensor for the reverse. A kernel vector supported on the selected columns would start in a forbidden index. The image of any nonzero output must have a nonzero selected row. The two restrictions are thus injective on the relevant spaces. A lower triangular frame change with invertible diagonal blocks preserves the leading index, as do tensor products in lexicographic order.

## Limits

Taking the first available pivot can fail even for $(1\ \ 1)$. A lower triangular right multiplier with diagonal 1 and lower entry $-1$ kills its first column. The kernel starts at index one, so this rule keeps column two. The result controls rank, with no lower bound on singular values.

## Tried on

- Yang–Mills (2026-12-26) · ARGUED, untested for gauge-fixed truncations with a common triangular filtration. Try two boundary gauge choices. If one mixes the first retained coordinate into an earlier one the uniform-minor argument fails. Even a good minor can be arbitrarily ill-conditioned.
