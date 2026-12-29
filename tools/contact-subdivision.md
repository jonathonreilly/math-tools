---
name: Stopping a binary split inside an edge
does: Transfer a bound certified only at boundary continuations to a whole tree even when one step jumps across the boundary.
use_when: A separately affine majorant fails outside a safe region and boundary certificates depend on the continuation law.
kind: comparison
field: Martingale inequalities
status: proved
checked: CHECKED by Codex by composing the two barycentric kernels.
source: https://github.com/diegoxfx/quantum-spin-preprints/blob/aa09278d736df9a3bc8766fed7d20906d8c2c20f/papers/unitary-graphs/unitary-graphs.pdf §1.1, Corollary 1.2, pp. 2–3
found: 2026-12-28
---

## Statement

PROVED in the binary argument. Consider a finite binary martingale changing one block per step in a convex product. Start in an open region $O$. Suppose a separately affine $H$ bounds terminal rewards on paths staying inside. At each split reached without previous contact truncate each directed parent-child segment at its first point outside $O$, if any. Assume at each such mark $H$ bounds the expected reward of the following continuation — randomize to the two original endpoints with weights barycentric at the mark, then run their original subtrees. Then expected reward is at most $H$ at the root.

## Why it works

CHECKED parameterize the original segment by $[0,1]$, parent $t$, retained endpoints $a\le t\le b$. The first split to $a,b$ followed by resolving marks gives probability $a(b-t)/(b-a)+b(t-a)/(b-a)=t$ of the right endpoint. Constant and zero-weight moves can be removed. Thus the law is preserved and induction uses affinity only within the truncated tree. In the source take $O$ defined by $\max_{\lambda\in\mathrm{spec}(X_0X_1X_2)}|\lambda|\cos^3(\arg\lambda/3)<1$ and $H=1-\Re\operatorname{tr}(X_0X_1X_2)/2$ for the two-by-two cross blocks. At zero eigenvalues take the term zero. At unitary hits with product $-I$, $H=2$, so a root with zero cross blocks gives probability at most $1/2$ under the contact hypotheses.

## Limits

The source certifies only certain classes of contacts. A bound for the outward subtree alone is insufficient. I have not checked all the contact certificates.

## Tried on

- Yang–Mills (2026-12-28) — ARGUED a possible test of boundary-only interpolation inequalities. First verify that the artificial mixtures are still admissible Wilson boundary data and the payoff is affine in the split variable. Log partition functions generally fail the latter test. No direct application.
