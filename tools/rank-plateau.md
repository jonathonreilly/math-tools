---
name: Propagation of equal minima in a word filtration
does: Expands a single repeated dimension minimum into a growing triangular region of equalities.
use_when: Left multiplication advances a filtration and commutes with the right expansion being minimized.
kind: algebraic
field: Matrix algebras
status: proved
checked: Codex · Checked the inverse-image argument, dimension cancellation and propagation. No audit of the large-factor continuation.
source: https://arxiv.org/abs/2612.41381 §3 Lemmas 3.1–3.2, pp. 5–6, application in §6.2
found: 2026-12-26
---

## Statement

**PROVED.** In $M=M_n(K)$ over a field let $V$ be a generating linear subspace containing $I$. Set $L_i=V^i$ (linear span of products, $L_0=KI$) and
\[
 \rho(i,s)=\min_{U\subseteq L_s}\{\dim(UV+L_i)-\dim U\}
\]
over linear subspaces. If $0\le a<b$ and $\rho(a,b)=\rho(a+1,b)$ then $\rho(j,s)=\rho(a,s)$ whenever $s\ge b$, $a\le j\le a+1+s-b$.

## Why it works

**CHECKED.** Minimize $\dim Z-\dim U$ with $U\subseteq R$, $UV+P\subseteq Z$, and denote the value by $\eta(P,R)$. Sums and intersections of minimizers for the same constraints still minimize, hence a greatest pair exists. For $P\subseteq P',R\subseteq R'$ intersect and add optimizers at $(P',R),(P,R')$. This gives $\eta(P,R)+\eta(P',R')\le\eta(P',R)+\eta(P,R')$, propagating the original equality to all later columns.

Let $(U_s,Z_s)$ be greatest for $(L_a,L_s)$. Then $Z_s$ contains $L_{a+1}$ by the equality. For $A\in V$ intersect the pair at $s$ with the inverse image under left multiplication by $A$ of the next pair, and add its image to that next pair (using the original pair for the image). These are feasible because $AL_a\subseteq Z_{s+1}$ and left and right actions commute. Rank-nullity preserves the sum of objectives, so greatestness gives $AZ_s\subseteq Z_{s+1}$. Thus $Z_s\supseteq L_{a+1+s-b}$, proving the claim.

## Limits

Repeated dimensions of the word spaces themselves are a different condition. This transport feeds the quotient-rank and cyclic-orbit arguments in the paper. It alone does not give the advertised linear length.

## Tried on

- Yang–Mills (2026-12-26) — **ARGUED, no rate consequence.** A finite-dimensional truncation could test generation of the observable algebra. Check the truncation with identical generators but rescaled energy levels. Word growth alone cannot see the gap.
- Paz's sharp $2n-2$ conjecture — **ARGUED, open in general.** Force longer regions of equality, then test whether adjacent quotients must have larger transition rank.
