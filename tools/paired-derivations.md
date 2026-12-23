---
name: Paired filtrations and removal of a fixed dimension loss
does: Deduce generic algebraic independence from two complementary differential constraints with bounded total codimension.
use_when: Complex conjugation does not commute with derivations and a fixed field of parameters costs dimensions.
kind: algebraic
field: Periods and algebraic cycles
status: proved
checked: CHECKED the complementary-space map and repeated-block contradiction, conditional on the available derivations
source: https://hexagonmath.org/2612.05843v1 §§4–5, especially Thm 5.1 PDF pp. 14–15, (5.2)–(5.4)
found: 2026-12-22
---

## Statement

PROVED in the source for real splitting coordinates. CHECKED abstract version. Let $X$ be an irreducible complex variety, $S\subset X$ dense, and assign to each $s\in S$ a vector $\xi_s\in\mathbb C^h$. Fix fields $F\subseteq K\subseteq\mathbb C$ and a finite constant $c$. Assume for every $n$ that outside a proper algebraic subset of $X^n$, for tuples in $S^n$, there are complementary subspaces $L,L'$ of $\mathbb C^{nh}$ such that the following holds. For a linear subspace of pairs $(u,u')\in(\mathbb C^{nh})^2$ of codimension at most $c$, every pair admits a $K$-derivation $D$ of $\mathbb C$ with
$$D\xi+u\in L,\qquad D\xi+u'\in L',$$
where $\xi$ concatenates the tuple. Then for each $r$ the tuples in $S^r$ with any polynomial dependence of their $rh$ entries over $F$ lie in a proper algebraic subset of $X^r$.

## Why it works

The two constraints determine a unique derivative vector. The map from pairs onto vectors is surjective by taking both inputs equal to the negative desired vector. Restriction loses at most $c$. Derivation rank equals transcendence degree in characteristic zero (extend a transcendence basis), giving at least $nh-c$. If the bad $r$-tuples were dense, concatenate $N>c$ bad tuples outside the exceptional set for $Nr$. Subadditivity gives at most $N(rh-1)$, a contradiction.

In the source the parameter lives in a product with the conjugate variety. Compute translations on the whole product before imposing paired points. Complementary filtrations at weight $-1$ then constrain the same real splitting. There is no rule $D\bar z=\overline{Dz}$ here.

## Limits

The exceptional set on a product may project onto an entire factor. The loss must stay bounded as the number of blocks grows, or at least be sublinear. CITED tube, finiteness and comparison inputs. I did not verify the period-theoretic realization or the full Griffiths-group result.

## Tried on

- Yang–Mills (2026-12-22). ARGUED. No direct use. A bounded overhead shared across independent copies would be useful, but independent replica partition functions ordinarily multiply, so each repeats the log error. Related target is algebraic independence of periods.
