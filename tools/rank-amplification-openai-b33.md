---
name: Disjoint line tests with a shared error kernel
does: Turn a fractional rank gap into approximate addition and exchange while reusing one set of cells for all positions.
use_when: Tests amplify on disjoint factors but a tensor factor for every message would be unaffordable.
kind: algebraic
field: Algebraic geometry and coding theory
status: proved
checked: Codex checked disjointness, all rank losses, completion and the three shears. Geometric rank gaps and the obstruction theorem were not independently verified.
source: "[Rank separation by the next differential](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/The-Tate-conjecture-for-divisors-in-positive-characteristic-December-19-2026/build/main.tex#L440-L533) · [Affine-plane repetition, common kernels and exchange](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/The-Tate-conjecture-for-divisors-in-positive-characteristic-December-19-2026/build/main.tex#L915-L1070) · [Application to surfaces](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/The-Tate-conjecture-for-divisors-in-positive-characteristic-December-19-2026/build/main.tex#L5005-L5022)"
found: 2026-12-26
---

## Statement

PROVED. Write $\rho$ for rank divided by the ambient dimension for square maps. Products on $a$ disjoint tensor factors multiply rank fractions. Thus a correct label with factor ranks at least $1-\epsilon$ and at most $L$ wrong labels with ranks at most $1-\delta$ each give a correct product of rank fraction at least $1-a\epsilon$ perturbed by total rank fraction at most $L(1-\delta)^a$. With $L=\ell^t$, fixed $\ell,\delta>0$, $0<\delta<1$, $\epsilon=t^{-10}$ and $a$ of order $t^2$ both errors vanish.

PROVED. A cheaper simultaneous version uses a finite abelian alphabet $Q$ of size $q$ and messages on $\Pi=\mathbb F_s^2$, $s$ a prime power. Store both signs of each point and affine line sum, $C=2(s^2+s(s+1))$ cells. Use any fixed representatives in an abelian group mapping onto $Q$ and take sums there. Assume a square test on $h$ rows, $1\le h\le s+1$, with rank fraction at least $1-\epsilon$ if all row sums vanish and at most $1-\delta$ if each sum has nonzero image in $Q$. Assume independent tensor workspaces for simultaneous tests and that each summand of a comparison reads a stored cell at most once. The first register $A$ contains equal message blocks and all workspaces, the second is $k[Q^\Pi]$. Comparisons preserve message blocks.

Set $a=\lfloor(s+1)/h\rfloor$. If stored cell operators are replaced by approximants agreeing on a **common** subspace per cell of codimension fraction at most $\eta$ for all letters used there in a message, the construction below approximates $(x,y)\mapsto(x,y+x)$, fixing auxiliaries, with relative rank error at most
$$\lambda=s^2[(q-1)(1-\delta)^a+a\epsilon+C\eta].$$
It uses one invertible correction on $A$. When the field contains the necessary roots for a perfect symmetric bicharacter and its characteristic does not divide $q$, exchange costs at most $3\lambda$.

## Why it works

PROVED. To compare $x_v$ to $j$, take a line through $v$, subtract all other point representatives from its stored sum, then subtract the guess representative. The result is $\sigma(x_v)-\sigma(j)$ up to an overall sign. The $s+1$ lines have disjoint stored inputs since they omit $v$. Group $ha$ lines into $a$ tests. Their product $P_{v,j}$ satisfies the first estimates, even though all guesses and positions reuse the storage.

Form the ordered product $\Psi=\prod_v\sum_j P_{v,j}\otimes S_{v,j}$ where $S_{v,j}$ adds $j$ at $v$. On block $x$ keep the correct term at every position. The result is $(D\otimes I)\mathrm{Add}$ with $D|_x=\prod_v P_{v,x_v}|_x$. Telescope one position at a time. The discarded fraction is at most $s^2(q-1)(1-\delta)^a$. The deficiency of $D$ is at most $s^2a\epsilon$ by the rank inequality for products. Complete $D$ to an invertible $D'$ by sending its kernel onto a complement of its range. Apply $(D')^{-1}$ locally.

CHECKED. Tensor the common good spaces over all cells. At a given position the entire sum agrees there, costing at most $C\eta$ even with many guesses. Telescoping costs $s^2C\eta$ without assuming invariance of the good spaces. A local Fourier change of bases turns addition into $(x,y)\mapsto(x-y,y)$. Alternate addition, this subtraction and addition to obtain $(-y,x)$. Negate locally.

## Limits

CITED. The paper uses the affine-line recovery construction of Fazeli, Vardy and Yaakobi. Its geometric test exploits that a larger preceding image forces smaller next rank in a complex. A different exceptional space for each letter or repeated reads of one cell can destroy the common-kernel saving. Small rank error alone gives no control in a chosen state.

## Tried on

- Yang–Mills (2026-12-26) · CHECKED, failed as a direct thermal estimate. A rank-one projection can carry the whole state and $\epsilon I$ has full rank. First demand a Gibbs-weighted bound for the exceptional subspace uniform under one reuse. Independent copies also multiply free-energy cost.
