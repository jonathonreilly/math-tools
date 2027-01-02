---
name: Extra generator forced by a quadratic refinement
does: Rule out a basis-sized transvection generating set even when the alternating form is degenerate.
use_when: The target action mixes all nonradical vectors over the two-element field while fixing a radical.
kind: algebraic
field: Mapping class groups
status: proved
checked: Codex checked the invariant and found a direct transvection witness avoiding topological orbit transitivity. No figure-by-figure verification.
source: https://arxiv.org/pdf/2612.35657v1 §5 Lemma 5.1 and Theorem 1.2 pp. 17–18
found: 2026-12-26
---

## Statement

PROVED argument. Let $V$ be finite dimensional over $\mathbb F_2$ with alternating bilinear form $\omega$ and radical $R$, and $\dim V/R\ge4$. A group acting transitively on $V\setminus R$, generated there by maps $T_vx=x+\omega(x,v)v$ and identities, needs at least $\dim V+1$ nontrivial transvections. The same conclusion holds for a group containing every $T_v$, $v\notin R$. For genus $g\ge2$ and $b$ boundary components fixed pointwise the surface application gives $2g+1$ for $b=0$, $2g+b$ otherwise.

## Why it works

CHECKED. All displacements lie in the span of the generator labels. Transitivity forces this span to contain every $v$ by taking $x,x+v$ both outside $R$ (avoid two quotient classes). With all transvections available use $T_vx-x=v$ for $\omega(x,v)=1$. Nonradical vectors span even the radical by differences.

At equality the labels $v_i$ form a basis. Define $q(\sum x_iv_i)=\sum x_i+\sum_{i<j}\omega(v_i,v_j)x_ix_j$. Polarization gives $q(T_vx)-q(x)=\omega(x,v)(q(v)+1)$, so every proposed generator preserves $q$. Take four basis images independent modulo $R$. A nonadjacent pair in their pairing graph sums to a nonradical zero of $q$. If all pairings are one, the sum of three works. This contradicts transitivity. Alternatively the transvection in this zero direction violates the invariant directly.

## Limits

CITED surface inputs. Nonseparating curves realize all nonradical mod-two classes and separating twists act trivially. The quotient has rank $2g$. In rank two the quadratic refinement may be one everywhere off the radical. The paper instead uses abelianization there. The obstruction does not apply to arbitrary generators.

## Tried on

- Yang–Mills mass gap (2026-12-26). ARGUED, no gap estimate. A binary center-flux action could be tested for an overlooked invariant before using an orbit average. Kill on finding one allowed move violating $q$. No such action on the full transfer spectrum has been established.
