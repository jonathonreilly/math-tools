---
name: Liftable divisor tests for Weil pairings
does: Reduce rationality against all complementary Lefschetz classes to powers of special divisors.
use_when: Specialization creates many divisors but only a restricted family lifts with the extra endomorphisms.
kind: algebraic
field: Arithmetic geometry
status: conditional
checked: CHECKED here, degrees and the polarization identity only. Lifting and sufficiency are CITED.
source: https://arxiv.org/pdf/2612.32557v1 §§1.3 and 1.6–1.11 pp. 2–4, especially §1.10
found: 2026-12-22
---

## Statement

CITED reduction in this survey. Fix a polarized CM abelian variety $A/\overline{\mathbb Q}$ of dimension $g$ with good reduction $A_0$ at a place over $p$. Assume a CM field $E$ acts by rational endomorphisms, its Rosati involution is complex conjugation and the tangent space is free over $E\otimes\overline{\mathbb Q}$. Put $2r=\dim_E H^1(A_\mathbb C,\mathbb Q)$ and take Weil classes $\gamma$ from $\bigwedge_E^{2r}H^1$ with the degree-$2r$ Tate twist. Use the specialization of the action and polarization, with class $\xi$. For
\[
 U=\{u\in\operatorname{End}^0(A_0): u^\dagger=u,\ ue=\bar e u\ (e\in E)\},
\]
let $D_u$ be the rational divisor class corresponding to $u$ via the polarization. The stated test is that rationality independent of $\ell\ne p$ of the top-degree pairing of every specialized $\gamma$ with every rational combination of divisor products in codimension $g-r$ is equivalent to that assertion for $D_u^r\xi^{g-2r}$ for invertible $u\in U$.

## Why it works

The test retains the part reversing the two CM actions. For a successful simultaneous lift preserving the two cohomology classes and comparison maps, the pairing is an intersection of absolute Hodge classes in characteristic zero and is rational. CHECKED $g=r[E:\mathbb Q]$ gives $g-2r\ge0$. If $U$ contains a unit $u_0$, then $u+tu_0$ is invertible off finitely many rational $t$. Interpolation of the degree-$r$ pairing gives the assertion for all $u\in U$, then polarization gives mixed products in these directions.

## Limits

That interpolation alone says nothing about the remaining divisor directions or existence of a unit. The survey refers sufficiency and lifting to Madapusi (2026, hexagon 2610.00226v1) and Kisin–Zhou. I did not verify those arguments. Treat the reduction as conditional here. The Picard surface nonvanishing needed for the different Hodge argument in §2 is also external.

## Tried on

- Yang–Mills (2026-12-22) — ARGUED no direct use. A restricted family of fields would need a separate totality theorem before controlling the full spectrum.
- Hodge conjecture for general abelian varieties (2026-12-22) — ARGUED the stated test concerns rationality of pairings. It constructs no algebraic cycle for a general non-CM Hodge class.
