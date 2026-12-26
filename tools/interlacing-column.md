---
name: One relation for interlacing invariant factors
does: Realizes several finite abelian quotients by switching a single relation on a fixed presentation.
use_when: One free generator is available and the target factors interlace the torsion factors.
kind: algebraic
field: Integral homology
status: proved
checked: Codex checked the determinantal divisors, including the skipped diagonal row
source: https://hexagonmath.org/2612.08098v1 §3.1, one-slot presentation and minor lemma
found: 2026-12-26
---

## Statement

**PROVED.** Write $a_{r+1}=1$ and take positive integers $a_{j+1}\mid b_j\mid a_j$ for $1\le j\le r$. Start with $\mathbb Z z\oplus\bigoplus_j(\mathbb Z/b_j)y_j$. Put $c_j=\prod_{h>j}a_h/b_h$ for $0\le j\le r$ (product through $r$). Killing $c_0 z+\sum_j c_j y_j$ gives $\bigoplus_j\mathbb Z/a_j$. Options with the same $b$ use the same generators. For $k>0$ and $a_{h+k}\mid b_h\mid a_h$ on descending divisibility lists padded by ones, split positions by residue modulo $k$ and apply independently.

## Why it works

**CHECKED.** Put $\alpha_j=v_p(a_j),\ \beta_j=v_p(b_j)$. For a minor of order $r-\ell+1$ with $1\le\ell\le r$, the new column at row $\ell$ and all later diagonals attain valuation $\sum_{h>\ell}\alpha_h$. An earlier pivot (including $z$ as zero) costs at least as much. A later pivot $q$ saves at most $\sum_{\ell<h\le q}(\alpha_h-\beta_h)\le\beta_\ell-\beta_q$, exactly covered by having to replace diagonal $q$ with an earlier one. Diagonals alone cost enough by interlacing. The full determinant is $\prod a_j$, giving all Smith factors including one unit.

## Limits

**ARGUED.** Empty lists give the relation $z=0$. Multiple options imposed in the same slot can interact. Realizing the matrix with actual simplex faces needs the separated registers and size bound of §§4–6, not checked here.

## Tried on

- **Yang–Mills (2026-12-26), no use seen.** Changing abelian flux relations can prescribe torsion but leaves neutral eigenvalue multiplicities uncontrolled.
