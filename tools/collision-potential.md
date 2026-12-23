---
name: A clipped second moment for a cascade of label matches
does: Control the mean square change of a multilevel potential using only pairwise independence within each new batch.
use_when: Many descendants can be born simultaneously when old labels repeat and no fourth moment is available.
kind: concentration
field: Probability
status: proved
checked: Codex verified the conditional second-moment recurrence and endpoint sum by hand
source: Note 000081 [§5.2, Definition 5.3 and Lemma 5.4, pp. 10–11](https://github.com/anthropics/crypto-notes/blob/a9d52cd52f439085d5bcb306a8c318cd258878e9/notes/000081-quantum-secure-merkle-puzzles/quantum-secure-merkle-puzzles.pdf)
found: 2026-12-22
---

## Statement

**PROVED** for a tree. **CHECKED** in the following form. Fix $m\ge1$ possible labels, depth $d\ge1$, $\theta_0=1/8$, $\theta_{h+1}^2=2\theta_h^3$ with positive roots, and $\theta_d\le1/(2m)$. At each $0\le h<d$ let $N_h,S_h$ be fixed nonnegative integer histograms on the labels, each having sum of squares $\le m\theta_h$. Start with $Y_0=1$. Given the past and $Y_h$, assign the $Y_h$ items pairwise independent uniform labels, with histogram $L_h$. Set $Y_{h+1}=\sum_a L_h(a)S_h(a)$.

Put $w=(1-\max_{h<d}\|N_h\|_2^2/(m\theta_h))_+$. Define $w'$ by replacing $N_h$ by $N_h+L_h$ and setting the answer to zero if $Y_d>0$. Then
$$\mathbb E (w-w')^2\le288/m^2.$$

## Why it works

Each new item has offspring count of second moment $\le\theta_h$. Cauchy–Schwarz, even without independence, gives $\mathbb E Y_{h+1}^2\le\theta_h\mathbb E Y_h^2$, hence $\mathbb E Y_h^2\le64\,2^{-h}\theta_h^2$.

The increase of a histogram square splits into $R=\sum_a L_h(a)(1+2N_h(a))$ and $C=\sum_a L_h(a)(L_h(a)-1)$. Conditional on the past, $\mathbb E R^2\le2Y_h^2$ since $N_h\le N_h^2$ entrywise. Pairwise independence gives $\mathbb E C\le Y_h^2/m$. Clip **before** squaring, using $\min(1,x+y)^2\le x^2+2y$ for $x,y\ge0$. The expected squared clipped increment after normalization is at most $144\,2^{-h}/m^2$.

**CHECKED.** The squared maximum is at most the sum of these squares. The terminal event costs at most $\mathbb E Y_d^2\le16\,2^{-d}/m^2$. Thus the coefficient is $\le288(1-2^{-d})+16\,2^{-d}$.

## Limits

The batch size is set before its labels are drawn. Marginal uniformity permits all new labels to coincide and breaks the estimate for $C$. The small final threshold and the intermediate histogram bounds can be restrictive. No replay of the full paper.

## Tried on

- **Yang–Mills (2026-12-22) — ARGUED, untested.** A multiscale count of matching boundary records would need conditional pairwise uniformity and a square-count bound for old records at every scale. Test two siblings sharing the same plaquette first. Perfectly correlated labels already cost a factor $m$ in the collision step. No Wilson independence estimate is available here.
