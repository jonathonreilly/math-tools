---
name: Covering by independently sampled coordinate lists
does: Lower bound the number of distinct attainable labels using likelihood bounds for each shared coordinate set.
use_when: A product of short lists generates many dependent candidate tuples and rare records may dominate.
kind: counting
field: Probability and communication complexity
status: proved
checked: CHECKED by Codex by deriving the exact overlap distribution and retaining its complementary factors.
source: [122 · covering lemma](https://github.com/anthropics/crypto-notes/blob/a9d52cd52f439085d5bcb306a8c318cd258878e9/notes/000122-private-computation-lower-bounds/tex/protocols.tex#L93-L122) [122 · mixture of proposals](https://github.com/anthropics/crypto-notes/blob/a9d52cd52f439085d5bcb306a8c318cd258878e9/notes/000122-private-computation-lower-bounds/tex/two.tex#L13-L28)
found: 2026-12-22
---

## Statement

**PROVED.** Let $P$ be a law on a finite product $\prod_{j=1}^T V_j\times Z$, $G$ a nonempty subset of its support, $Q=\bigotimes_j Q_j$ on the first factors. For every $I\subseteq[T]$ and $(v,z)\in G$ suppose $P(v_I,z)\le\beta_I Q_I(v_I)$, including $P(z)\le\beta_\varnothing$. Draw independent lists of $t_j\ge1$ iid samples from $Q_j$. Count a label $z$ once if some tuple of list entries pairs with $z$ in $G$. Then
$$
\mathbb E\,\#\text{labels}\ \ge\ \frac{P(G)}{\sum_I\beta_I/\prod_{j\in I}t_j}.
$$
**CHECKED sharpening.** Each summand of the denominator can additionally be multiplied by $\prod_{j\notin I}(1-1/t_j)$. The same argument needs only the indicated bounds on marginals of the unnormalized restriction $P_G=P1_G$.

## Why it works

Let $Y_z$ be the mean of $P_G(v,z)/Q(v)$ on the product list. Its positive support is precisely the covered set, and $\sum_z\mathbb E Y_z=P(G)$. Select two independent tuples of list **positions**. Conditional on the common positions having index set $I$, integrate out independent entries. Their product of weights has mean
$$
\sum_{v_I:Q_I(v_I)>0} P_G(v_I,z)^2/Q_I(v_I)\le\beta_I P_G(z).
$$
The probability of exactly this overlap is $\prod_{j\in I}t_j^{-1}\prod_{j\notin I}(1-t_j^{-1})$. Sum and apply Cauchy–Schwarz on labels and randomness together. When a reference proposal $R_j$ misses rare records, $Q_j=(P_j+R_j)/2$ dominates each component up to a factor two, at price $2^{|I|}$ on joint products.

## Limits

Coverage in expectation guarantees existence, without high probability. The full-set term controls exceptional full records. The empty-set term limits the effective number of labels. Multiplying all pair counts as if independent generally overstates coverage. The source's remaining protocol lower bounds were not replayed.

## Tried on

- **ARGUED · Yang–Mills (2026-12-22), open as a veto.** Let records be finite labels of boundary patches, and $z$ a coarse measured flux pattern compatible with them. Many covered patterns can challenge a proposed small list of admissible patterns. First test whether the full and empty likelihood bounds already make the lower bound at most one. Distinct compatible labels need not be orthogonal physical states and cannot directly lower bound a heat trace.
