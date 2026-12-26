---
name: Nilpotent degree budget for a crossing matrix
does: Truncate a graded crossing expansion by the lengths of two filtrations and fix its last coefficient by unitarity.
use_when: A perturbative order counts letters in an abelian ideal that act strictly down a finite filtration.
kind: algebraic
field: Twisted supersymmetric gauge theory and representation theory
status: conditional
checked: CHECKED by Codex for the filtration bound, invariant ansatz and algebraic unitarity.
source: https://arxiv.org/pdf/2612.40936v1 §4.1 (4.3)–(4.6), pp. 20–22, Appendix B pp. 38–41
found: 2026-12-26
---

## Statement

PROVED under grading assumptions. Let $\mathfrak d=\mathfrak g[\epsilon]/(\epsilon^2)$, and on each module $V_i$ take a filtration $V_i=F_i^0\supset\cdots\supset F_i^{l_i}=0$ preserved by $\mathfrak g$, with $\epsilon\mathfrak g$ sending $F_i^j$ into $F_i^{j+1}$. Suppose the order-$k$ coefficient on $V_1\otimes V_2$ is a sum of pairs of words with at least $k$ ideal letters in total. Then all orders $k>l_1+l_2-2$ vanish.

For $\mathfrak g=\mathfrak{gl}_N$, $N\ge2$, take $V_i=\mathbb C^N\otimes\mathbb C[\eta_i]/(\eta_i^2)$ with $\epsilon X$ acting by $\eta_i X$. Suppose $R(z)$ is a series in $t=\hbar/z$ whose coefficients commute with both $\eta_i$ and the diagonal $\mathfrak d$ action, homogeneous of $\eta$-degree $k$ at order $k$, starting with $1+t(\eta_1+\eta_2)P$, where $P$ flips the two ordinary vector factors. If $R_{12}(z)R_{21}(-z)=1$, then
\[
 R=1+t(\eta_1+\eta_2)P+t^2\eta_1\eta_2=\exp(t(\eta_1+\eta_2)P).
\]

## Why it works

CHECKED. Above the budget, one factor has at least its filtration length in ideal letters, even with intervening ordinary generators. In the example, commuting with the two scalar variables makes the action linear over their tensor algebra of dual numbers. The ordinary two-tensor commutant is spanned by $1,P$. Commuting with $\eta_1 X\otimes1+\eta_2 1\otimes X$ forces the flip coefficient to annihilate $\eta_1-\eta_2$. The quadratic term must be $\eta_1\eta_2(\mu+\nu P)$, unchanged on swapping. The linear coefficient squares to $2\eta_1\eta_2$, so unitarity requires $\mu=1,\nu=0$.

## Limits

The physical grading and compatible higher generator actions are assumptions in the paper. Nilpotence of each individual operator without a common filtration would not justify the word count. I did not check the anomaly integrals, quantization, or the full presentation of the Yangian.

## Tried on

- Yang–Mills (2026-12-26). ARGUED, failed for ordinary Wilson links. Already a nonzero skew-Hermitian generator in a unitary representation cannot be nilpotent. The auxiliary dual-number filtration comes from a different theory. Formal truncation of an inserted source alone would leave the vacuum trace uncontrolled.
