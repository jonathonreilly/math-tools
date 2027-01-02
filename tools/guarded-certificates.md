---
name: Evaluating negative antecedent queries by guarded descent
does: Replace a circular truth parameter by lower-level evaluations without changing truth on the guarded instances.
use_when: A certified implication tests truth of its own antecedent negatively, and the same formula may have several presentations.
kind: logic
field: Proof theory
status: proved
checked: CHECKED by Codex for the abstract restriction argument and the finite predecessor example, without replaying the host formalization.
source: https://arxiv.org/pdf/2612.36035v1 §§3.3–4.5, (6)–(7), Lemma 4.2 and Theorems 4.1 and 4.3, pp. 15–26
found: 2026-12-26
---

## Statement

PROVED (semantic step, abstracted to its hypotheses). Index antecedent instances by rank and formula, identifying equal presentations at the same rank. Give each index $i$ a canonical point $p_i$ in a well-founded strict order. Let $E_i(L)$ be global truth at parameter set $L$ of true antecedents, and $E_i^-(L)$ its version admitting only constants up to the rank of $i$. Require both to be antitone in $L$, with $E_i^-(L)\Rightarrow E_i(L)$. Require the following locality on true instances. If $E_i(L)$ and $L'$ agrees with $L$ on $j$ with $p_j<p_i$, then $E_i^-(L')$ holds. Define recursively
$$b_i=E_i^-(\{j:p_j\not<p_i\text{ or }b_j\}),\quad L_*=\{i:b_i\}.$$
Then $E_i(L_*)\iff b_i$. The recursion consults no truth at the current point.

## Why it works

CHECKED. The parameter passed to the restricted test contains $L_*$, so antitonicity gives one direction. It agrees below the point, so locality gives the reverse. In particular, if a proof certificate requires $b_i\Rightarrow B$ and global truth supplies the antecedent, elimination yields $B$.

PROVED. In the paper a rule implication also requires numeral-valued slots and a host derivation from the instantiated antecedent. The parameter occurs in the premise of a truth implication. A syntactic comparison guard, correctness of its evaluated order test, and accessibility on actual same-rank descent establish locality. Ranks descend first. Among same-rank presentations use a minimal level, breaking ties numerically. On accessible calls, negative transitivity takes a lower presenting level to a lower canonical one. The numerical fallback for a set with no minimal element cannot license a descent.

## Limits

ARGUED. The abstract criterion requires a locality proof for the chosen syntax, usually the difficult part. It does not establish consistency of a new host automatically. CHECKED. Without descent, even the single antitone equation $b=\neg b$ has no solution. For the predecessor pattern starting with a true base and negating the preceding value, well-founded recursion instead alternates. I have not replayed the paper's HOL development or checked its ordinal applications.

## Tried on

- **Yang–Mills (2026-12-26)** — ARGUED, no direct analytic use. Can flag a circular conditional proof whose purportedly smaller premise is another presentation of the same estimate. A dependency ordering supplies no numerical bound.
