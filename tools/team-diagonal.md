---
name: Diagonalizing against definable families with relation parameters
does: Separate unrestricted property semantics from every uniform substitution even with arbitrary finite parameter lists.
use_when: Families can be indexed by subsets and one binary pairing can encode all finite contexts.
kind: logic
field: Mathematical logic
status: proved
checked: CHECKED by hand the finite truth-table coding and the diagonal substitution with parameters.
source: https://arxiv.org/pdf/2612.36758v1 §6 pp. 28–30 Lemma 6.3 and Theorem 6.4
found: 2026-12-29
---

## Statement

PROVED. On finite nonempty domains every interpretation of a $k$-ary property predicate (a family of $k$-ary relations) can be realized on teams by Boolean combinations of fresh ordinary predicate atoms with suitable interpretations. On unrestricted domains there is a sentence with a single unary property predicate which holds for every substitution by ordinary Team Logic formulas yet fails for some interpretation on each infinite cardinality.

Concretely let $\mathcal F$ consist of families of subsets of $M$ definable in full ordinary second-order logic with finitely many relation parameters on $M$. The test below can hold of $I\subseteq\mathcal P(M)$ on every infinite $M$ but forces $I\notin\mathcal F$.

## Why it works

PROVED. Choose $0\ne1$ and a bijection $j:M^2\to M$, $p(j(a,b))=a$. Code $A\oplus X=j[\{0\}\times A]\cup j[\{1\}\times X]$. Require the collection of sections $U_A=\{X:A\oplus X\in I\}$ to contain $\{X:\exists a,\ X\subseteq H_a\}$ for each binary $H$ with rows $H_a$ and be closed under complement, intersection and $\mathcal A\mapsto\{p[Y]:Y\in\mathcal A\}$. These are second-order tests with access to $I$.

PROVED via Lemma 6.3. These operations cover all of $\mathcal F$. Encode assignments recursively by $j$, atomic truth and constancy by the row tests, supplementation by projection, Boolean operations directly. Conversely each operation preserves definability with parameters. At most $2^{|M|}$ definitions with parameters exist, so index $\mathcal F$ by all $A$ allowing repetitions to realize the test. CHECKED. If $I$ were definable, so would $\{X:X\oplus X\notin I\}$ using $j,0,1$ as parameters. Equality to $U_A$ contradicts evaluation at $A$. Negate the translated test from [team columns](team-columns.md) and allow the empty team.

## Limits

CHECKED. In finite domains the negation of the flat atom for the complement of one tuple detects that tuple. Truth tables therefore suffice, possibly enormous. The infinite construction uses full second-order quantification. I did not reprove the split-free normal form used by Lemma 6.3.

## Tried on

- Yang–Mills (2026-12-29) — ARGUED no use seen.
