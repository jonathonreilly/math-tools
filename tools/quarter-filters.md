---
name: Quarter-power filters for transverse tensor states
does: Bound a row–column overlap by a global representation weight and the mutual information of the occupied cells.
use_when: Two noncommuting product densities surround a common type projection on a grid with holes.
kind: bound
field: Tensor representations
status: proved
checked: Derived the filter identity, the coefficient integral cost and the entropy loss for missing cells (Codex, by hand)
source: OpenAI 238 [§5, occupied board theorem and proof under transverse overlap](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Row-column-symmetry-and-contraction-of-coordinate-sweeps-September-26-2026/paper.pdf)
found: 2026-12-22
---

## Statement

PROVED inside the occupied-board argument. CHECKED with explicit carrier factor. Let $W$ be a nonempty set of $s$ cells in an $m\times n$ board. Each slot is $E\oplus O$ with both summands of dimension $h\ge1$. Let $S=\bigotimes_{(i,j)\in W}S_i,\ T=\bigotimes_{(i,j)\in W}T_j$, with positive semidefinite trace-one factors preserving the two summands. Let $P$ be the full isotypic projection for the diagonal $U(E)\times U(O)$ action at polynomial highest weights $(a,b)$ of total size $s$, each partition of length at most $h$. Let $u$ be the product of the two unitary carrier dimensions and $F=\sum_{\ell\in(a,b),\ell>0}\ell\log(s/\ell)$, summing entries with repetition. For a uniform occupied cell with coordinates $I,J$,

$$
 \operatorname{Tr}(SPTP)\le u^4\exp[-F+s\,I(I;J)]\le u^4e^{-F+mn-s}.
$$

Here $I(I;J)$ denotes mutual information in nats. Ordinary tensor powers are included by taking states supported on $E$ and empty $b$.

## Why it works

CHECKED. Use averages over occupied slots, $\bar S,\bar T$. Replace $S_i$ by $S_i'=\bar S^{-1/4}S_i\bar S^{-1/4}$, and likewise for $T_j'$, on supports. Cyclicity gives the squared Hilbert–Schmidt norm of $S'^{1/2} L T'^{1/2}$, where $L=(\bar S^{1/4})^{\otimes s} P(\bar T^{1/4})^{\otimes s}$. On the carrier the largest eigenvalue monomial for a density is at most $e^{-F}$ by optimizing its eigenvalues under trace one. Thus $\|L\|\le e^{-F/2}$. Compact matrix coefficient orthogonality represents $L$ by integrating $U^{\otimes s}$ against a coefficient of magnitude at most $u^2\|L\|$ (carrier trace against $U^*$, multiplied by $u$).

For each such $U$ the squared norm with $U^{\otimes s}$ replacing $L$ factors into $z_{ij}=\operatorname{Tr}(S_i'UT_j'U^*)$. Under independent row and column marginals their mean is $\operatorname{Tr}(\bar S^{1/2}U\bar T^{1/2}U^*)\le1$. Jensen with the change of density to occupied cells bounds the mean log by their mutual information. Apply the triangle inequality before squaring. Finally $s I(I;J)\le s\log(mn/s)\le mn-s$.

## Limits

ARGUED. The line states must repeat along each line. The estimate includes every copy of the same global type. Arbitrary copy selection breaks the coefficient integral. The carrier loss can swallow the entropy saving. I did not check the subsequent optimization over trimmed diagrams.

## Tried on

- Yang–Mills (2026-12-22). ARGUED, open and worth testing on a finite representation cutoff. Try decomposing two reflected boundary weights as positive mixtures with a repeated density per line. First test a two-cell marginal for positivity of its covariance on identical real one-cell observables, necessary for an identical-product mixture. Negative covariance kills this representation. The geometric loss remains useful only with a bound uniform in the spin cutoff.
