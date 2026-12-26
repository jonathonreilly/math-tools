---
name: Isolating a marked pair by completing its projective line
does: Turn failure of total equimodularity into an ordinary five-point line minor over a fixed field.
use_when: A minor obstruction depends on a distinguished basis and adding all test rows at once creates false positives.
kind: algebraic
field: Matroid theory
status: proved
checked: CHECKED by Codex for the pivot witness, determinant expansion and false positive.
source: https://arxiv.org/pdf/2612.40926v1 §§2–3, Theorem 1.2 and Lemma 3.1, pp. 2–5
found: 2026-12-26
---

## Statement

PROVED. For $A\in\{0,\pm1\}^{m\times n}$, total equimodularity means that for each independent row subset its nonzero maximal minors have equal absolute value. For every $i<j$ form a separate stack of $I_n,A,e_i+e_j,e_i-e_j$. Take its row matroid over $\mathbb F_5$ (independence means linear independence). Then $A$ is totally equimodular iff no stack admits a minor of five pairwise nonparallel nonzero points of rank two, obtained by contractions and deletions. Equivalently use the direct sum with separate labels.

## Why it works

CITED pivot criterion and power-of-two minors for totally equimodular sign matrices. PROVED. Starting on a bad independent row set, use Gaussian pivots deleting pivot row and column, scaling all-even nonzero rows by $1/2$ while possible. The criterion allows the defect to persist until one row contains both magnitudes one and two. CHECKED. The two rows just before that pivot on the relevant three columns can be signed and ordered as $(1,1,1),(1,-1,0)$. Surviving coordinate units remain units throughout. Contract away extra coordinates and the first row. In the stack for the two surviving coordinates, the units and added rows give both axes and both diagonals. The second row gives $(2,1)$ up to sign, a fifth point.

Conversely expand minors along the units and the two added rows. There are at most two nonzero terms on the same original row set, of equal magnitude when both occur. Nonzero results remain signed powers of two. The labeled matroid therefore agrees over fields of orders three and five. A ternary projective line has only four points, including after taking minors.

## Limits

Putting all pairs together fails already for $A=(1,1,1)$. Contract that row, making $e_3=-e_1-e_2$. The three units together with $e_1-e_2,e_1-e_3$ give five directions. I did not reprove the pivot criterion.

## Tried on

- Yang–Mills (2026-12-26). ARGUED, no use seen. Wilson weights have no apparent signed-minor representation with this normalization.

- Fixed-field minor recognition (2026-12-26), open in the paper. A polynomial recognition algorithm for this five-point minor would settle the corresponding total equimodularity test (§4).
