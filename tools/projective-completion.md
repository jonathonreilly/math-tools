---
name: Completing coset directions before spectral restriction
does: Bound nonprincipal incidence singular values by adding missing directions and identifying an induced subgraph with controlled spectrum.
use_when: Incidence recursions encode nilpotent matrix increments but one projective chart is missing.
kind: decay-and-gaps
field: Spectral graph theory
status: proved
checked: CHECKED by Codex by multiplying the nilpotent increments and checking zero extension across components.
source: https://arxiv.org/pdf/2612.41063v1 — §§2–7, Lemma 3.1, Propositions 4.3, 5.3, 6.2, 7.1
found: 2026-12-26
---

## Statement

PROVED using a CITED spectral input. Let $q$ be a prime power and $n\ge2$. In $R=\mathbb F_q[T]/(T^n)$ put $K=\ker(\mathrm{SL}_2(R)\to\mathrm{SL}_2(\mathbb F_q))$ for evaluation at zero. For $a\in\mathbb F_q$ put $N_a=(1,a)^T(a,-1)$ and $N_\infty=E_{21}$. Let $H_a=\{I+tTN_a:t\in\mathbb F_q\}$. Join $g\in K$ to each tagged right coset $H_a g$ for the retained directions $a$.

On each connected component of the graph with all $q+1$ directions or with just the $q$ finite directions, every singular value of its unnormalized incidence matrix except the largest is at most $2\sqrt q$. CHECKED extension to any nonempty subfamily of $s$ directions with the same bound. The principal singular value is $\sqrt{sq}$.

## Why it works

CHECKED. $N_a^2=0$ since $(a,-1)(1,a)^T=0$, and all increments have determinant one. For line coordinates the source packs the first three into the traceless coefficient of $T$ and subsequent quadruples into successive matrix coefficients. Sharing a point of first coordinate $a$ becomes left multiplication by $I+tTN_a$. Each determinant fiber is a torsor for $K$.

Adding infinity makes the directions the entire projective orbit. The source identifies the completed incidence with levels 0 and 1 of a principal congruence quotient of the Bruhat–Tits tree. Stabilizer weights there are one since a polynomial of degree at most one congruent to zero modulo $T^n$ vanishes. The CITED Papikian bound for connected induced subgraphs then gives the completed estimate. Extend a centered vector on the retained component's group vertices by zero. It stays orthogonal to constants on the larger component. Deleting coset rows cannot increase its image norm. Biregularity and connectivity identify the principal pair. The covering tower in §2 transfers the bound to intermediate graph dimensions.

## Limits

The normalized estimate is $2/\sqrt{s}$, vacuous for $s\le4$. Arbitrary edge deletion can change the principal vector. The induced-subgraph theorem, the arithmetic quotient theorem and all coordinate recursions were not independently rebuilt.

## Tried on

- Yang–Mills mass gap (2026-12-26) — ARGUED, open for a commutator-based comparison. Bound a full family of Haar subgroup projections, then retain only directions with controlled conditional costs. Test whether the retained set depends on the variable being averaged. Such dependence destroys the fixed projection argument. See [the SU(2) extension](two-axes.md).
