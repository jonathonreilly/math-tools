---
name: Closed interval tables with balanced cylinder derivatives
does: Certifies intervals in an arithmetic sum of constrained continued-fraction Cantor sets.
use_when: Refining both tails at every step loses coverage but refining one side risks never resolving the other.
kind: computation-to-proof
field: Diophantine approximation
status: proved
checked: Codex · Checked denominator comparability, infinite descent and the separator step. No interval tables replayed.
source: https://arxiv.org/abs/2612.39774 §3 Lemma 3.8, §4 Lemmas 4.2–3 and §5 covering criterion
found: 2026-12-26
---

## Statement

**PROVED.** Fix a finite forbidden list of digit words. For a legal finite positive-digit prefix $a$ let $K(a)$ consist of continued fractions $[0;a u]$ with infinite tail over $\{1,2,3\}$ avoiding the list throughout. Use nonempty cylinders. Put $F_a(x)$ equal to the composition of $x\mapsto1/(d+x)$ in digit order, first digit outermost. For $(a,b)$ mark any closed relative subinterval $[\alpha,\beta]\subset[0,1]$ of the hull of $K(a)+K(b)$, using the increasing affine parametrization.

Suppose a family of these marked intervals has a finite table of states specifying admissibility. Every admissible pair has reference points $\xi,\eta\in[0,1]$ with $0<c\le|F'_b(\eta)|/|F'_a(\xi)|\le C<\infty$ uniformly. Each admissible interval is covered by finitely many admissible intervals obtained by appending digits from the tail alphabet to either or both words, adding at least one digit. Then every marked admissible interval lies in the actual sum.

## Why it works

**CHECKED.** Follow one point through the covers. Only the hulls must nest. With $q_a$ the denominator and $r_a=q_{\rm previous}/q_a$, $|F'_a(\xi)|=[q_a(1+r_a\xi)]^{-2}$. Hence $\sqrt c/2\le q_a/q_b\le2\sqrt C$. At least one word grows without bound, so both denominators diverge. The two limiting words are legal and the hull width is at most $q_a^{-2}+q_b^{-2}$.

**PROVED.** Record forbidden-prefix suffix, parity, final two digits, intervals for $r_a,r_b$ and a derivative ratio range. Certify overlap chains uniformly over each row. Delete failed rows and repeat until every surviving row has successors still present.

## Limits

This does not control maxima away from the chosen central digit. For Lagrange values the paper repeats longer central blocks with separator 2. Reversal-closed forbidden words using only 1 and 3 protect the joins, provided the target also dominates all legal background values.

## Tried on

- Yang–Mills (2026-12-26) — **ARGUED, untested.** A finite table might certify adaptive refinement of two box sizes only if every permitted transition preserves a common bound and neither size can stall. Check a cycle that advances one size alone. The table supplies no physical contraction.
- Structure of intervals below Hall's ray — **ARGUED, open beyond certified intervals.** Search for stable rows with variable relative endpoints and check the noncentral maxima separately.
