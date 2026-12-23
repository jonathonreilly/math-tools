---
name: Hitting small sensitive blocks in a Boolean tree
does: Finds a small input-dependent set of leaves meeting every small output-changing perturbation despite exponentially many disjoint perturbations.
use_when: A change can travel along one sensitive child but must branch at insensitive children.
kind: local-to-global
field: Boolean function complexity
status: proved
checked: CHECKED by Codex using a weighted leaf inequality. Lean checked the local changes on all inputs in LocalChecks.gatePairs.
source: https://github.com/anthropics/crypto-notes/blob/a9d52cd52f439085d5bcb306a8c318cd258878e9/notes/000036-goldreich-from-sparse-lpn/tex/predicate.tex#L17-L63 (Sensitive blocks of the iterated function, part b).
found: 2026-12-22
---

## Statement

Work over $\mathbb F_2$. Let $A_0$ be the identity and form $A_h$ by applying
\[
 A(z)=1+z_2+z_3+(z_1+z_3)(z_2+z_4)
\]
to four disjoint copies of $A_{h-1}$. Fix any input. A sensitive block is a set of leaves whose simultaneous flips change the output. Evaluate the original tree and let $d(u)$ count edges to children whose output flip alone would leave their parent unchanged.

**PROVED** in note 36. For integers $h,\ell\ge0$ the leaves with $d(u)\le\ell$ hit every sensitive block of size strictly less than $2^{\ell+1}$. Their number is
\[
 2^h\sum_{j=0}^{\min(h,\ell)}\binom hj\le 2^h(h+1)^\ell .
\]
**CITED** by the note to Ambainis and also proved there, at the same input at least $3^h$ disjoint sensitive blocks exist.

## Why it works

**CHECKED.** The derivatives in positions 1 and 3 are complementary. So are those in 2 and 4. Exactly two children are individually sensitive. Flipping the other two together changes the output because their cross term is one.

Give the root weight one. Pass the full parent weight to each sensitive child, half to each insensitive child. Whenever a parent changes, a sensitive child changed or both insensitive children changed. Induction from the leaves therefore gives the stronger certificate
\[
 \sum_{u\in B}2^{-d(u)}\ge1
\]
for every sensitive block $B$. Outside the proposed set every term costs at most $2^{-\ell-1}$. To count leaves choose the exceptional levels and one of two children at every level. Encode a subset of at most $\ell$ levels by its increasing list padded with zeroes to get the inequality. For the packing, retain the two sensitive subtrees' disjoint blocks and pair the other subtrees' blocks by index, taking each pair's union.

## Limits

**CHECKED.** The size cutoff is strict. Already at height one the two insensitive children give a block of size two missed for $\ell=0$. The set depends on the input. Reconvergent circuits may charge the same leaf more than once. For $\ell\ge h$ this marks the whole tree.

## Tried on

- **Yang–Mills (2026-12-22) · ARGUED, no direct use.** A multiscale bad event would need a deterministic rule forcing at least two disjoint bad descendants whenever no individually sensitive one changes. A single defect shared by two overlapping blocks destroys that count. Even a valid tree bound would need physical-scale probability estimates.
- **Sensitivity versus block sensitivity (2026-12-22) · ARGUED, open direction.** The quantitative extremal separation is a natural test. The certificate separates the number of small witnesses from total packing. A universal upper bound would need a replacement for the tree weights on general Boolean functions.
