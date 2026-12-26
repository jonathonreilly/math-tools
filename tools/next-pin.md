---
name: First hits after conditioning every permutation cycle to meet a set
does: Replace the conditioned next-visit matrix in all minor averages by an unconditioned one-particle hitting kernel.
use_when: One frozen permutation repeats and unmarked cycles are forbidden.
kind: algebraic
field: Probability and random permutations
status: proved
checked: CHECKED here by block elimination including off-diagonal entries and the zero-probability case
source: [Family 271, §4, exterior moments and conditional next-pin first moment](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Spontaneous-magnetization-in-the-quantum-Heisenberg-ferromagnet-September-24-2026/paper.pdf) and [Family 271, §2, conditional kernel and fresh walk](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Blochs-Law-for-Finite-Range-Heisenberg-Ferromagnets-in-Three-Dimensions-October-5-2026/bloch-law-heisenberg.pdf)
found: 2026-12-22
---

## Statement

PROVED. Write $\Pi e_i=e_{\pi(i)}$ on a finite set $J\sqcup Q$, $J\ne\varnothing$. Assume $\mathbb E\bigwedge^k\Pi=\bigwedge^k K$ in every degree for $K=\mathbb E\Pi$. Independent products of lazy transpositions and fixed permutations, and limits in law, qualify. Let $G$ mean every cycle meets $J$. Then $\Pr(G)=\det(I-K_{QQ})$. If positive, let $\Sigma$ record the first strictly positive return to $J$ along each sampled cycle. For every complex matrix $W$ on $J$,
\[
\mathbb E[\det(I-W\Sigma)\mid G]=\det(I-WH),\qquad
H=K_{JJ}+K_{JQ}(I-K_{QQ})^{-1}K_{QJ}.
\]
Thus $\mathbb E[\Sigma\mid G]=H$. This is precisely the kernel of first return using fresh $K$ steps.

## Why it works

CHECKED. For $D=W\oplus I_Q$ the minors give $\mathbb E\det(I-D\Pi)=\det(I-DK)$. A cycle inside $Q$ gives a fixed vector even with arbitrary $W$. Otherwise $\Pi_{QQ}$ is nilpotent so its determinant factor is one and the Schur complement follows each path to its next mark. Set $W=0$ first. Positive determinant excludes any closed class in $Q$ by stochasticity. Take the Schur complement of the mean, divide and test $W=t e_i e_j^*$ to recover entry $ji$. The exterior hypothesis follows for a lazy swap because the change from identity has rank one, hence every minor is affine. Independence multiplies the identities.

## Limits

No claim about products of successive visits on the same paths. With $J$ the whole set of two points and a fair swap, $\Sigma^2=I$ but $H^2=H$. In the paper, expose all cycles missing the pins first. One must verify the base law of the remaining holes before imposing $G$ and keep the actual marginal on the exposure. I have not checked the continuum-time disintegration in full.

## Tried on

- Yang–Mills mass gap (2026-12-22) — ARGUED, untested. A candidate exchange expansion of a cut would have to pass $\mathbb E\wedge^2\Pi=\wedge^2\mathbb E\Pi$ at the smallest shared plaquette. A mixture of the identity and two simultaneous disjoint swaps already fails on the minor of the two left endpoints. This route also needs a separate bound on the ensemble of exposures.
