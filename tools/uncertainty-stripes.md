---
name: Two-axis correction with value-independent error sets
does: Shrink corruption in a product array even if separate output computations use different corrupted values.
use_when: Row and column decoders work relative to one reference, and queried coordinates may repeat.
kind: local-to-global
field: Coding theory
status: proved
checked: Codex checked the support recursion, slice losses and quantifier order for multiple completions.
source: https://github.com/openai/math/blob/25d68c071b/preprints/The-PCP-for-PPAD-conjecture-a-quasilinear-reduction-September-25-2026/paper.pdf §8, one-axis and two-axis support contraction, §3, outer uncertainty shrinkage
found: 2026-12-26
---

## Statement

PROVED. Each axis is the edge set of a finite $d$-regular bipartite multigraph (parameters may vary by axis). Assume the fraction of edges between sets of side densities $x,y$ is at most $xy+\lambda\sqrt{xy}$. On every one-axis slice a fixed reference array satisfies star codes of Hamming distance at least $2t-1$, where $\theta=t/d\ge1/8$, $\lambda\le\theta/8$. Decode each star uniquely up to $t-1$ errors, with a fixed default on failure. Alternate sides synchronously. Put $z=1/256$.

If initial uncertainty density is at most $z^2/4$, for any $\delta_1,\delta_2>0$ run $h_i\ge1$ half-rounds on axis $i$ in order, with $8z\,16^{1-h_i}\le\delta_i$. Then a set of density at most $2\delta_1/z+\delta_2$, determined by initial positions alone, contains all possible errors. Each output can even use its own completion, provided repeated initial reads within that computation agree and all known positions retain their reference values.

## Why it works

PROVED. Mark stars hitting at least $t$ uncertain edges and pass uncertainty to all their edges. From density $\zeta\le z$ the first marked fraction is at most $8\zeta$. Consecutive marked fractions satisfy $\theta y\le xy+\lambda\sqrt{xy}$, so $x\le\theta/2$ implies $y\le x/16$. Keep the at most $z/4$ fraction of bad first slices as whole stripes. Off them the mean residual density is at most $\delta_1$. Except on $2\delta_1/z$ of transverse slices the additional residual is at most $z/2$, so the second correction starts below $z$.

CHECKED. Any consistent assignment in a single dependency cone extends to a full assignment by using reference symbols elsewhere. The output bound is simultaneous over all these extensions. No common completion across outputs is needed.

## Limits

Different scalar actions on the two axes are harmless. Both slice constraints must hold for the same reference. The proof gives a density guarantee, not recovery of a preselected coordinate. No verification of the manuscript's expander construction or gate counts here.

## Tried on

- Yang–Mills (2026-12-26) · ARGUED. Failed for ordinary nearest-neighbor lattice blocking. A macroscopic slab has almost all its interior stars bad after one step, so the dimension-independent contraction is unavailable. A different scrambling mechanism would need to preserve the Gibbs law.
