---
name: Sharing matrix directions by a weighted log-determinant minimum
does: Choose common positive matrices that cap conditional overlaps while conserving a trace budget.
use_when: Several local low-rank spaces can nearly cancel and coarser data see their shared directions.
kind: multiscale
field: Matrix analysis and coding theory
status: proved
checked: Codex derived the first variation and cut identity with general positive weights.
source: https://github.com/anthropics/crypto-notes/blob/a9d52cd52f439085d5bcb306a8c318cd258878e9/notes/000206-real-ldc-superpolynomial-length/real-ldc-superpolynomial-length.pdf (§7, pp. 12–14, Lemma 7.1 and equations (7.1)–(7.7))
found: 2026-12-22
---

## Statement

**PROVED** by the weighted argument of §7. On a finite probability space with positive atom masses, let \(\mathcal F_I\) be partitions for all nonempty \(I\subseteq[q]\), coarsening as \(I\) grows. Write \(E_I\) for conditional expectation. Given \(\mathcal F_{\{i\}}\)-measurable positive semidefinite \(k\times k\) matrices \(S_{\{i\}}\) of rank at most \(D\), and positive weights \(\alpha_I\) equal to 1 for singletons, there exist \(\mathcal F_K\)-measurable \(S_K\succeq0\) for the other sets. Put
\[
 B_I=1+\sum_{L\supsetneq I} S_L,\quad T_I=B_I+S_I,\quad
 Y_I=B_I^{-1}-T_I^{-1}.
\]
Then simultaneously
\[
 \sum_{\emptyset\ne I\subsetneq K}\alpha_I E_KY_I\preceq\alpha_K T_K^{-1},\quad
 \alpha_K\mathbb E\operatorname{tr}(B_KY_K)\le |K|D,\quad
 \sum_I\alpha_I\mathbb E\operatorname{tr}Y_I\le qD .
\]
Here 1 denotes the identity. The paper chooses decreasing weights by cardinality. The calculation below checks that only positivity and the singleton normalization enter these inequalities.

## Why it works

**CHECKED.** Minimize \(\sum_I\alpha_I\mathbb E\log(\det T_I/\det B_I)\). Each ratio is at least \(1+\|S_I\|/\|B_I\|\) by the largest generalized eigenvalue. Finiteness and downward induction from \(B_{[q]}=1\) give compact sublevel sets. Vary \(S_K\) in a positive direction on one atom of the coarse partition. Differentiating the two determinants gives precisely the first inequality. Scaling the existing \(S_K\) in either direction gives equality after pairing with \(S_K\) and averaging.

Send \(\alpha_I\mathbb E\operatorname{tr}(Y_I S_K)\) from \(I\) to each strict superset \(K\). The input at a nonsingleton is \(\alpha_K\mathbb E\operatorname{tr}(T_K^{-1}S_K)=\alpha_K\mathbb E\operatorname{tr}(B_KY_K)\). The same amount leaves or is absorbed locally as \(\alpha_K\mathbb E\operatorname{tr}Y_K\). Singleton inputs are bounded by rank since the generalized eigenvalues contribute \(\lambda/(1+\lambda)\). Sum over subsets of \(K\) for the second bound, and over the whole lattice for the third.

## Limits

Tiny weights weaken the unweighted trace bounds. This gives no mixing estimate for the partitions. The walk estimate supplying one in the paper is separate. No claim of convexity or efficient minimization.

## Tried on

- **Yang–Mills (2026-12-22), ARGUED, worth testing.** Use positive matrices of boundary response directions for overlapping physical patches with a common invariant component. Test the effective rank per patch and the remaining incomparable overlaps on successive spin truncations. If either grows without a summable weight, the estimate cannot control a trace uniformly. A nonabelian estimate must still enter in the response data.
- **Fixed-query locally decodable codes over finite fields (2026-12-22), ARGUED, open beyond the source's setting.** A positive lift preserving near-cancellations is the first obstacle. Direct finite-field substitution lacks the order used in the variation.
