---
name: Scaled differences and splitting of integer sorts
does: Recover a full direction lattice from a punctured residue cell and force independent coordinate blocks.
use_when: A definable integer relation has affine residue fibers and any mixed direction would define a forbidden copy map.
kind: logic
field: Constraint satisfaction
status: proved
checked: Codex checked simultaneous avoidance, the rational complement and diagonal extraction.
source: https://hexagonmath.org/2612.07590v1 §§2–4, moment-curve avoidance, direction extraction and block splitting
found: 2026-12-28
---

## Statement

PROVED — Use finitely many copies of $\mathbb Z$ with addition and one, optionally finite auxiliary sorts with named pins. A primitive-positive (pp) definition uses conjunction and existential quantification of atomic relations and equalities. Link integer sorts when the numerical diagonal between them is pp-definable. This gives equivalence classes called blocks.

Let nonempty pp-definable $S\subseteq\mathbb Z^d$ have a Boolean description by affine integer equations and congruences with moduli dividing $m\ge1$. Suppose its reductions modulo arbitrarily large primes are affine subspaces. Write $A=\operatorname{aff}_{\mathbb Q}S$, $V=A-A$, $\Lambda=V\cap\mathbb Z^d$. Then
$$m\Lambda\subseteq S-S\subseteq\Lambda,\qquad
w\in\Lambda\iff\exists u,v\in S,\ u-v=mw\quad(w\in\mathbb Z^d).$$
Moreover $V$ is the direct sum of its intersections with the block coordinate spaces. The splitting alone holds for any rational $V$ whose integer lattice is pp-definable.

## Why it works

CHECKED — A cover by $h$ proper hyperplanes of $A$ is impossible. Choose a witness off each and reduce at a good prime larger than $h$ preserving those nonzero evaluations. Each reduced hyperplane covers at most $1/p$ of the affine image. Thus after fixing residues and expanding into cells, one cell has hull $A$ and excludes only finitely many hyperplanes from $a+m\Lambda$. Avoid both the holes and their translates by a desired difference. In rank $b$, substituting $(s,s^2,\ldots,s^b)$ in lattice coordinates avoids $h'$ nonzero affine forms for some $0\le s\le bh'$.

For each block remove the within-block subspace by choosing a rational complement inside that block. If a nonzero mixed part remains in their direct sum, take an integral vector $a$ of minimal block support there. Then $(t_Ba_B)_B\in V$ forces all coefficients on the support equal, since subtracting one multiple of $a$ would shrink support. These equations use only within-block arithmetic. Existentially project onto two $t_B$ to define a forbidden diagonal.

## Limits

Minimal support before taking complements can find only a pure direction. A union such as $\{0,1\}$ fails the affine-image test. PROVED — The paper derives the image condition from cyclic means on finite images under its Taylor hypothesis. I did not verify the full decision algorithm or complexity classification.

## Tried on

- Yang–Mills (2026-12-28) — ARGUED. No direct use. Fusion selection rules can include inequalities, and finite residue images need not be affine. Test the latter before using the decomposition.
