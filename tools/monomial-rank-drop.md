---
name: Rank descent by splitting products or interpolating modulo a factor
does: Cut down a low-pole monomial search space using a small jump in its degree filtration.
use_when: A candidate polynomial evaluation must vanish on many high-degree places but general coefficient interpolation costs too many equations.
kind: algebraic
field: List decoding
status: proved
checked: CHECKED both rank drops, the local codimension and the strict divisor count.
source: https://arxiv.org/pdf/2612.40389v1 §4, Lemmas 4.2–4.6, equations (3)–(6), pp. 18–23
found: 2026-12-26
---

## Statement

**PROVED**, with the counting assumptions separated out. Use a smooth projective geometrically integral curve $X/k$ over a finite field, genus $g$, rational point $P$ and pole spaces $L(aP)$. For positive integers $d,T$ let $m(z)$ be the row of all $v=\binom{d+T}d$ monomials of degree at most $T$ in $d$ variables, constant first. Write $[F]$ for a coefficient column. Search for $z\in L(sP)^d$ with $m(z)\in W\subset L(TsP)^v$, $W$ a $k$-subspace and $s\ge0$ integral.

At a place $Q_*\ne P$ of degree $>\max(vTs,h)$ with integral $h\ge0$, take a row basis $M_*$ of the residue-field span of $W(Q_*)$ with nonzero constant column. Let $P_j$ be nested monomial sets indexing column bases through degree $j$, $b_j=|P_j|$, $b_T=b$. Fix $1\le t\le T$.

1. If $M_*[\ell G]=0$ for nonzero polynomials on $P_1,P_{t-1}$ respectively over the algebraic closure, split $W$ into the two candidate subspaces defined by $w(Q_*)[\ell]=0$ or $w(Q_*)[G]=0$. Their **union covers the candidate rows**, and each has evaluation rank at most $b-1$.
2. Otherwise take distinct other places $Q_i\ne P,Q_*$ where the same column bases hold for a row basis $M_i$ of the span of $W(Q_i)$ and no such product relation holds there. Choose nonzero $\ell_i$ supported on $P_1$ over each residue field. If
\[
 b_t(h+1-g)>(b_t-b_{t-1})\sum_i\deg Q_i,
\]
there is one subspace of evaluation rank at most $b-1$ containing all candidates whose places satisfying $\ell_i(z(Q_i))=0$ have total degree $>h+ts$.

## Why it works

**CHECKED.** In the split case a point evaluation is multiplicative, so one factor vanishes. Neither annihilates the entire row span because its support columns are independent. Extension-field equalities are linear equations over $k$ after coefficient expansion.

In the other case seek $E$ supported on $P_t$ with coefficients in $L(hP)$ such that $M_i[E(Q_i)]=M_i[\ell_iG_i]$ for some $G_i$ supported on $P_{t-1}$. The right image is injective in $G_i$, inside the left image, so costs exactly $b_t-b_{t-1}$ local equations before restriction to global functions. **CITED** Riemann–Roch gives at least $b_t(h+1-g)$ unknowns. Choose nonzero $E$. Candidate rows give $E(z)(Q_i)=0$ at all the specified zeros. The pole budget forces $E(z)=0$. A nonzero coefficient survives at $Q_*$ and the $P_t$ columns are independent there. Intersect $W$ with $w(Q_*)[E(Q_*)]=0$ to get the rank drop.

**PROVED.** A cheap layer exists if $(1-\delta)^{-T}>v$ for $0<\delta<1$, since $b_0=1$ and growth by more than that ratio at every layer is impossible. Then some $b_t-b_{t-1}\le\delta b_t$. The preceding high-degree-place certificate controls where the product condition transfers.

## Limits

The products must use **all** ambient columns after multiplication, even nonpivots. Rank here is over a residue field, not $\dim_k W$. The branch needs geometric nonexistence, or an explicit verified list of good places. I did not verify the full tower algorithm or its running time.

## Tried on

- **ARGUED — Yang–Mills (2026-12-26).** No direct use. The expectation of a product can vanish without either expectation vanishing. A Gibbs functional cannot replace a point evaluation in the splitting step.
