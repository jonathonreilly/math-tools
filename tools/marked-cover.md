---
name: Prescribing low-degree points above a given curve
does: Produce a smooth cover with exactly the requested residue fields and images through any degree cutoff.
use_when: One needs a finite list of exceptions while preserving a global obstruction on the base.
kind: construction
field: Arithmetic geometry
status: proved
checked: CHECKED the prime projection genus comparison and two local fibre types, using cited finiteness
source: https://hexagonmath.org/2612.05840v1 §4.1 Lemma 4.1 pp. 6–7
found: 2026-12-22
---

## Statement

PROVED. Given a number field $K$, smooth projective geometrically integral curve $V/K$, integer $M\ge1$ and a finite list of finite extensions $F_j/K$ of degree at most $M$ with points $x_j\in V(F_j)$, there is a nonconstant morphism $C\to V$ of smooth projective geometrically integral curves over $K$ whose closed points of degree at most $M$ are exactly distinct $P_j$ with $\kappa(P_j)\simeq F_j$, mapping to $x_j$ under these identifications. Repetitions and an empty list are allowed. Genus and geometric gonality can simultaneously exceed any prescribed bound.

## Why it works

Use distinct primitive elements to mark points on $V\times\mathbb P^1$. Write $N=\sum[F_j:K]$. Choose prime $b>\max(2M,2N)$ as large as needed and a very ample line bundle raised to a power at least $2N+1$ of resulting degree $a>b$. Take a smooth member of the exterior product with $\mathcal O(b)$ through the marks. Products of squared separating sections free the first jets, then apply Bertini. Adjunction gives $bg(V)+(a-1)(b-1)$. A pencil of degree $u<b$ paired with the prime-degree projection would be birational onto an image of smaller arithmetic genus. Hence gonality is at least $b$.

CITED Faltings–Frey makes the low-degree list finite. Set $q=M+1$. By weak approximation prescribe simple zeros of $f$ at the marks and an extra high-degree point, and a residue of valuation one at some finite place of each unwanted point's residue field. Normalize in $y^q=f$. A simple zero enforces geometric irreducibility and preserves the marked residue. At unwanted points Eisenstein gives a residue extension of degree $q$. Gonality persists by pushing pencils down and removing fixed parts.

## Limits

Existential. Finiteness gives no list-producing algorithm here. The cover cannot give a new small degree above a higher-degree point. No independent proof of the imported arithmetic finiteness theorem.

## Tried on

- Yang–Mills (2026-12-22). ARGUED. No clear gauge-theory use. This applies to inverse problems for closed-point degrees and gonality.
