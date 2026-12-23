---
name: A variational information bound for independent layers
does: Choose one product law under which every conditioning that preserves independence pays for its total information about all reports.
use_when: One short description could improve many predictions along a chain and the layer laws may be chosen.
kind: multiscale
field: Information theory
status: proved
checked: Codex checked the variational inequality, near-minimum slack and reverse composition argument by hand
source: Note 000080 [Lemma 9.6, pp. 24–25, especially (9.6)](https://github.com/anthropics/crypto-notes/blob/a9d52cd52f439085d5bcb306a8c318cd258878e9/notes/000080-shortened-codes-become-random/shortened-codes-become-random.pdf)
found: 2026-12-22
---

## Statement

**PROVED** for the note's sequence of map families. **CHECKED** in finite generality. Let $P$ have a fixed law. Independently of $P$ choose independent $X_i$ in prescribed finite nonempty sets, $1\le i\le m$. Reports $Y_j$ are fixed functions of $(P,X_1,\ldots,X_m)$. Take positive weights $a_i,b_j$. Minimize over all such product laws
$$L=\sum_j b_j H(Y_j\mid P)-\sum_i a_i H(X_i).$$
At any law within $\epsilon$ of the minimum, for every finite message $M$ with $(M,X_1,\ldots,X_m)$ independent of $P$ and the $X_i$ conditionally independent given $M$,
$$\sum_j b_j I(M;Y_j\mid P)\le \sum_i a_i I(M;X_i)+\epsilon.$$
In particular a randomized message depending only on $X_i$ costs at most $a_iH(M)+\epsilon$ across *all* reports.

## Why it works

The product of the probability simplices is compact. Conditional on each message the new law is feasible. Subtract the mean conditional cost from the original cost. The entropy differences are exactly the asserted information terms.

**CHECKED.** If the layers are composable random linear maps, fix $A_{j+1}$ and send the whole backward sequence $A_i=A_{i+1}X_i$ for $i=j,\ldots,1$. Each message fiber is a rectangle, since every constraint now mentions only one $X_i$. The message determines $A_{j+1}X_j\cdots X_1P$ given $P$, while $I(M;X_i)=H(A_i\mid A_{i+1})$ for $i\le j$ by independence and the rectangular conditioning. This is why a multilevel observation can be charged one layer at a time.

## Limits

Sending just a composite map generally couples the factors. The result concerns the optimizing law. Even a deterministic optimizer is possible. The paper has additional assumptions to prevent loss of entropy. Those and the full theorem were not checked.

## Tried on

- **Yang–Mills (2026-12-22) — ARGUED, open.** Use only independently tunable observation masks as $X_i$, with the Wilson field as $P$. Penalize dependence of many nested predictions on any one choice of mask. First compare the optimizer's value and density of retained marks to the physical observation plan. An optimizer that deletes all informative marks is useless. This does not allow optimizing the Gibbs law itself.
