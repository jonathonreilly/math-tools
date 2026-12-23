---
name: Amplifying codimension through a deleted hub
does: Force exponential dimension in a linear-relation representation of directed reachability.
use_when: Composition is preserved but inclusion is reversed, and individual edge insertions have linear lifts.
kind: bound
field: Automata theory and linear algebra
status: proved
checked: Codex by hand, reconstructed the restriction, shared cost, and conjugation step
source: https://github.com/anthropics/crypto-notes/blob/a9d52cd52f439085d5bcb306a8c318cd258878e9/notes/000166-sakoda-sipser-one-way-liveness/tex/doubling.tex#L5-L104 (Restriction and induction. See relations.tex lines 61–73 and fixed.tex lines 20–65)
found: 2026-12-22
---

## Statement

PROVED. Let $S$ be a semigroup of linear relations (subspaces of $V\oplus V$ under relational composition) on finite-dimensional $V$ over $\mathbb F_2$. Suppose $\varphi:S\to\{0,1\}^{h\times h}$ is a homomorphism under Boolean composition reversing inclusion, with image containing all permutations, identity with one off-diagonal entry added, and identity with one diagonal entry deleted. Write $F(x)=\{v:(v,v)\in x\}$. For any idempotent lift $e$ of the identity and lift $a$ of one added edge,
$$\dim F(e)-\dim(F(e)\cap F(a))\ge2^{\lfloor(h-2)/7\rfloor}\qquad(h\ge2).$$

## Why it works

CHECKED. Every intermediate point in $ee=e$ is fixed by $e$ by adding the two pairs and subtracting the composite. Thus zero loss implies $e\subseteq eae$, impossible. Taking an idempotent power of $exe$ shrinks $F(e)$ but retains $F(e)\cap F(x)$.

Shrink to a minimal identity fixed space. Lift a permutation and its inverse inside $eSe$, repeating the round trip to an idempotent power. Minimality makes it fix $F(e)$. Choosing intermediate points linearly on a basis gives an endomorphism of $F(e)$ by the reverse trip. Inserting $a$ costs at most its original codimension $c$ by taking a preimage. Thus all single edges have lifts of cost at most $c$.

Delete hub $z$. Take four sources and four disjoint targets away from $z$. Successively sandwich each two-edge path through $z$ by the previous relation and take an idempotent power. On Boolean matrices this adds exactly the designated edge since the hub row and column are empty. The nested fixed spaces lose at most $8c$ altogether, as the common fixed space of the eight path legs inside the starting space survives.

At each step retain both endpoints and all lanes outside the nine. With restricted identity $J$ and previous Boolean matrix $Q$, $JQJ=J$. Embed smaller matrices by $A\mapsto QAQ$ and use the preimage semigroup. This preserves products and reflects order by cutting with $J$, and elementary matrices lift by padding then deleting. If $q,\hat q$ are consecutive lifts, take an idempotent power $f$ of $qxq$ with $\varphi(x)=J$. Then $f,f\hat q f$ lift the smaller identity and new edge and lose no more than this step. So $16$ smaller losses fit in $8c$.

## Limits

Counting starts with two lanes. Finite relations ensure idempotent powers. This is a dimension bound, with no quantitative decay for approximate representations. I did not check the alphabet encoding or optimized exponent.

## Tried on

- Yang–Mills (2026-12-22) — No direct use. Positive transfer kernels do not give the required inclusion-reversing Boolean cover.
- Two-way automata state complexity (2026-12-22) — PROVED use for liveness. ARGUED, test whether restricted input lengths still permit the idempotent powers.
