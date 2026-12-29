---
name: Rigidity from near saturation of a norm equation
does: Forces an additive family of pairs onto a single linear or conjugate-linear graph from almost complete norm matching.
use_when: Many binary vectors in a quadratic extension give a second root on the norm-one circle.
kind: rigidity
field: Finite geometry
status: proved
checked: CHECKED by Codex using a degree-two support bound and direct classification of norm isometries.
source: https://arxiv.org/pdf/2612.41165v1 §3.3 Lemma 3.3, pp. 9–10
found: 2026-12-26
---

## Statement

**PROVED** in the repair setting, **CHECKED** here in pair coordinates. Let $q=2^s$, $s\ge3$, $E=\mathbb F_{q^2}$, $N(a)=a^{q+1}$. Let $V\subset E^2$ be a binary linear subspace of dimension $s+1$. Suppose at least $2q-2$ nonzero pairs $(a,b)$ satisfy $N(a)=N(b)$. Then on all of $V$ either $b=ca$ or $b=ca^q$ for a fixed $c$ of norm one. Two distinct ratios $b/a$ among the matches force the latter.

## Why it works

**CHECKED.** Each binary coordinate of $N(a)+N(b)$ has degree at most two since Frobenius is binary linear. At most one of $2q$ inputs fails. A nonzero multilinear polynomial of degree $d\le2$ in $s+1$ binary variables is nonzero on at least $2^{s+1-d}$ points. Fix all variables outside a highest monomial arbitrarily. Its coefficient stays one, so each restriction is nonzero somewhere. Thus the norm equation holds identically.

Its polar form is $\mathbb F_q$-bilinear. The $\mathbb F_q$-span remains totally singular by expansion, has dimension at least two by size and at most two by injectivity of projection to $a$. It is the graph of a norm isometry. Divide the map by its value at one. It now preserves norm and trace (polarize against one), so maps a basis element outside the base field to itself or its conjugate, the roots of its quadratic. This gives the two forms.

## Limits

The dimension and additive structure are essential to this proof. For a column indexed by $i$ of norm one, apply it to $(a,b/i)$. For two conjugate graphs with nonzero intersection the constants in the original coordinates agree. If their subspaces span the family, linearity propagates the relation. I did not certify the paper's exhaustive small-instance exclusions.

## Tried on

- ARGUED · Yang–Mills (2026-12-26) — No direct use. The exact binary degree argument has no small-real-error analogue without a stability estimate.
