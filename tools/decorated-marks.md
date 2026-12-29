---
name: Recovering stabilizer labels from commuting-pair traces
does: Turns twisted fixed-point sums into orbit multiplicities and tests whether the labels detect every period.
use_when: An ordinary fixed-point count forgets the scalar extension carried by each orbit.
kind: counting
field: Affine Weyl groups and equivariant geometry
status: proved
checked: CHECKED by Codex Fourier inversion, stabilizer descent and detection. Geometric trace inputs assumed.
source: https://arxiv.org/pdf/2612.41218v1 Prop. 3.3 pp. 20–21, Thm. 9.5 p. 42, Thm. 11.4 p. 47 and §26 pp. 88–91
found: 2026-12-26
---

## Statement

**PROVED** for cyclic component recovery. **CHECKED** finite formulation. A finite cyclic group $A$ acts on a finite set $Y$. For each subgroup $C$ fix a finite abelian group $D_C$. A point with stabilizer $B$ has a label in the character group $\widehat D_B$, with known compatible restriction maps $r_{BC}:\widehat D_B\to\widehat D_C$ for $C\le B$. Labels transform equivariantly under known $A$-actions commuting with restriction. Given for every $C$ and $d\in D_C$
$$E_C(d)=\sum_{y\in Y^C}r_{A_y C}(\eta_y)(d),$$
one recovers the decorated orbits up to equivariant label-preserving bijection. If $E_C(0)>0$ then the differences (quotients) of restricted labels generate $\widehat D_C$ iff $|E_C(d)|<E_C(0)$ for every $d\ne0$.

## Why it works

**CHECKED.** Character orthogonality gives the number $M_C(\eta)$ of fixed points carrying restricted label $\eta$ as $|D_C|^{-1}\sum_d E_C(d)\overline{\eta(d)}$. In decreasing order of subgroup size compute
$$N_C=M_C-\sum_{B>C}(r_{BC})_*N_B,$$
where pushforward adds entries having the same image. These count exact stabilizers. Sum $N_C$ over each orbit of labels and divide by $[A:C]$. A point with a given exact stabilizer and label generates a uniquely determined decorated orbit. Failure of divisibility falsifies the input. Equality in the triangle inequality at $d$ means precisely that $d$ annihilates all label differences. Apply finite duality.

In the paper a lift commutator evaluates the label. Specialization at a cyclic generator kills nonfixed orbits, leaving fixed-pair Euler characteristics. A second element can be evaluated inside a connected centralizer with the Weyl-index multiplicity.

## Limits

The finite inversion also works for abelian $A$ given **all** subgroup marks. Data only on cyclic subgroups usually omit some stabilizers in the noncyclic case. The geometric realization and the exceptional tables were not verified. Generation by differences does not give all multiplicities.

## Tried on

- ARGUED · Yang–Mills (2026-12-26) — Untested for diagnosing center sectors. For a single cyclic twist, character inversion separates nonnegative electric weights. Check first whether the data are true finite marks or thermal traces with continuous weights. In the latter case division into orbit counts is unjustified. Neutral multiplicity and neutral decay remain separate questions.
