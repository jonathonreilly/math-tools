---
name: Realizing a finite diagram scheme by bounding logical depth
does: Transfers a fixed ambient fragment and signed diagram to an internal set model without a truth predicate for the entire ambient universe.
use_when: A small universe has completeness and cut elimination but the outside theory has only partial truth definitions.
kind: logic
field: Proof theory and foundations
status: proved
checked: Codex checked the depth invariant, eigenvariable update and reverse finite-fragment implication. Cut elimination and completeness are cited inputs.
source: https://hexagonmath.org/pdf/2612.07568v1 Definition 10.1, Lemma 10.2 and Theorem 10.3, pp. 39–41
found: 2026-12-28
---

## Statement

PROVED in the paper's comparison theories. CHECKED the following sufficient formulation. Work in a membership universe with a named transitive set \(U\) satisfying ZFC, sharing its natural numbers and finite syntax. Assume induction on those numbers for ambient formulas with parameters, the operations to form and update finite assignments by sets, and the usual finite-depth truth definitions. Let \(F\) be a **fixed standard finite** list of true sentences in a relational membership language with constants including \(U\), and \(\Phi\) a fixed standard finite list of pure membership formulas. For each \(a\in U\) there is, in \(U\), a set structure \(M\models F\) and an injection \(e:a\to U^M\) such that
\[
 U\models\phi(\vec x)\quad\Longleftrightarrow\quad
 (U^M,\in^M|_{U^M})\models\phi(e\vec x)
\]
for each \(\phi\in\Phi\) and appropriate tuple from \(a\). Here \(U^M\) denotes the extension of the interpreted constant. The small universe uses the ordinary set-language completeness and cut elimination theorems. No well-foundedness of \(M\) is required.

## Why it works

PROVED. In \(U\) add a constant for each element of \(a\), membership in the small sort, pairwise distinctness, and for each listed formula and tuple the true sign of the formula relativized to the small domain. This is a set of axioms because each test is written out separately. The ambient intended interpretation satisfies every instance.

CITED by the paper is sequent cut elimination. If \(U\) saw a contradiction, use it inside \(U\) to get a cut-free derivation from the internally finite assumptions used. Replace equality with a binary relation and fixed congruence axioms if needed, then take the equality quotient at the end. The subformula property bounds logical depth by the greatest depth of the finitely many **patterns**, irrespective of the derivation's possibly nonstandard height. In a relational language with constants only variables and constants are substituted for variables.

CHECKED. Unroll ambient truth through that fixed depth. Agreement between adjacent partial truth predicates and assignment update give the substitution law, including extension by an eigenvariable value. Sequent validity at this depth is one formula, so ambient induction checks every proof step. The end sequent has a true antecedent and empty succedent. This contradiction permits completeness inside \(U\). Names give the injection. Conversely a proof about \(U\) using just \(F\) transfers back from a model of \(F\) by taking \(\Phi\) to consist of that one sentence and \(a=\varnothing\). Its assignment is the empty tuple.

## Limits

The result is a scheme. A single assertion covering all internal fragment codes would imply consistency of the ambient theory by collecting the axioms of a putative contradiction. No fixed logical depth works for all fragment codes. I used cut elimination and completeness as inputs and did not verify the paper's proof-code transformations in PA.

## Tried on

- **Yang–Mills, 2026-12-28. ARGUED · no direct use.** Agreement on each separately chosen list of observables does not supply a common continuum state or common gap constant. Here the argument works precisely because a fixed formal proof uses only finitely many assumptions.
