---
name: Encoding relation quantifiers by fresh team columns
does: Translate second-order quantification into supplementation while preserving arbitrary tests on whole relations.
use_when: The ambient semantics can duplicate assignments with fresh values but must keep all old projections.
kind: logic
field: Mathematical logic
status: proved
checked: CHECKED by hand the multi-column construction, empty branch and nonempty-team requirement.
source: https://arxiv.org/pdf/2612.36758v1 §4 pp. 15–18 Proposition 4.1 and Theorem 4.2
found: 2026-12-29
---

## Statement

PROVED. Fix a nonempty domain and relational language with possible constants. A property symbol $P$ of arity $k$ specifies a family of subsets of $M^k$. A team $X$ is a set of assignments. $X(\bar u)$ denotes the relation of values. $P(\bar u)$ tests membership of that relation in the family. Given a second-order formula $\Theta(R)$ with only the $n$-ary relation $R$ possibly free, allowing tests $\widehat P(S)$ of relation variables by these families, one can effectively express $\Theta(X(\bar x))$ on every nonempty team with $n$ distinct named columns $\bar x$, by quantified logic of team properties.

## Why it works

PROVED recipe. Use Boolean connectives at team level, equality on all rows, and fresh-column supplementation (each row gets a nonempty set of extensions). Quantify individuals with a constancy constraint. Store each nonempty relation in fresh columns. Translate membership of a constant tuple by existence of a matching row, equivalently existence of a nonempty subteam satisfying the equality. Use $P$ directly on the stored columns for a family test.

For an existential relation use Boolean disjunction. In one branch mark it empty, replace membership by false and test $P$ on the empty subteam with fresh columns. In the other, supplement its columns successively. CHECKED. To realize any nonempty relation independently on each old row, extend each current prefix by exactly the next entries that admit completion. This preserves every earlier projection, so no coherence between different stored relations is needed. Arity zero uses the empty tuple.

## Limits

CHECKED. Supplementation cannot turn an empty team into a nonempty one. Omitting the separate empty-relation branch loses even the assertion that an empty relation exists. I did not check the full normal-form conversion.

## Tried on

- Yang–Mills (2026-12-29) — ARGUED no use seen.
