---
name: Pointwise fixation by coding a rank descent into one trace
does: Upgrades invariance of a rank level under a membership map to pointwise fixation when all smaller rank histories can be recovered from small codes.
use_when: A predicate can select a moved member at every step but Replacement is unavailable for formulas containing the predicate.
kind: rigidity
field: Set theory
status: proved
checked: Codex checked the two directions of moved-member selection and decoding, including empty rows and the successor-cardinal cutoff.
source: https://hexagonmath.org/pdf/2612.07568v1 §§3.4 and 7.1, Lemma 7.1, pp. 12–13 and 26–27
found: 2026-12-28
---

## Statement

PROVED in the graph interpretation. CHECKED sufficient form. Let \(M\) satisfy ZFC without Power Set, with pure Separation, Collection and well-orderability, and have a transitive \(U=V_\kappa\) containing \(\omega\) and closed under pairs. Let the expansion by an injection \(j\) satisfy induction on \(\omega\) with parameters and
\(jx=\{jy:y\in x\}\) in the sense of members. Use either of the following hypotheses in the expanded language with arbitrary parameters.

- Take \(A=U\) and require every definable partial function \(a\to U\) with \(a\in U\) to have graph in \(U\).
- Take \(A=\mathcal P^M(U)\), assumed to exist, and require every definable subclass of \(U\) to be a set of \(M\).

Suppose \(\xi=|A|^+\) and the hierarchy through \(\xi\) exist in \(M\), and \(jX=X\) for \(X=V_\xi\). Then \(jx=x\) for **every** \(x\in X\).

## Why it works

CHECKED. Fix an internal well-order of \(X\). If \(x\in X\) moves, take the first element of \(x\setminus jx\) if possible. It cannot be fixed. Otherwise take the first element of \(jx\setminus x\) and its unique preimage in \(x\), also moved. The differences use ordinary Separation with two set parameters. The set of all moved elements need never be formed.

Start at a moved \(y\). The deterministic rule and induction give unique finite histories, defining successively smaller ranks \(\alpha_n<\beta=\operatorname{rank}(y)+1<\xi\). Take a set injection \(e:\beta\to A\). In the first case collect \(n\mapsto e(\alpha_n)\) directly. In the second, form the one trace
\[
 C=\{\langle n,u\rangle:n\in\omega,\ u\in U,\ u\in e(\alpha_n)\}.
\]
Its positions are small even when a whole row is not. Now test \((n,\alpha)\in\omega\times\beta\) by
\(\forall u\in U\,(\langle n,u\rangle\in C\leftrightarrow u\in e(\alpha))\).
Injectivity identifies even an empty row. Either test is pure with set parameters, hence the rank graph exists. Its nonempty range has no least element, contradicting Foundation.

## Limits

One must have a code for **all** ranks below the starting bound, including in a nonstandard model. The second argument codes total rows. A partial map would need a definedness bit to distinguish an empty row from no row. Pointwise fixation is proved only below the stated level. I did not check the full derivation of cardinal enumerations in the surrounding consistency-strength comparison.

## Tried on

- **Yang–Mills, 2026-12-28. ARGUED · no use identified.** A subspace preserved as a set by a symmetry can carry a nontrivial representation. It has no well-founded member relation on which that action induces a descending rank history.
