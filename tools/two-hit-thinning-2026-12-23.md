---
name: Simultaneous avoidance by repeated separated trials
does: Selects one affine parameter and thins finite choice tables so every surviving path eventually misses a sparse cover.
use_when: Each pair of separated trials has few common bad parameters but single trials can hit at different precisions.
kind: logic
field: Set theory and geometric measure theory
status: proved
checked: CHECKED by Codex — two-hit square count, simultaneous batches, restart costs and final norm inequality
source: https://github.com/Javilop/erdos-1154-hausdorff-dimension/blob/a2835531b12bcc5edd661c32f4cd25faaeec82b1/paper.pdf §§2–4, Lemma 5 and Theorem 6, pp. 2–7
found: 2026-12-26
---

## Statement

PROVED (combinatorial lemma). All logs base two. Let $0<t<1$, $Y\subset[-C,C]^2$ with $\dim_H Y>2t$, and $O_n$ a union of at most $\lfloor2^{tn}\rfloor$ closed dyadic intervals of length $2^{-n}$. Set $N_0=2^{16}, N_{k+1}=2^{N_k}, B_k=\sqrt{N_k}$. At level $k$ an option contains at most $2^{B_k}$ binary words of length $N_k$. For a nonempty family $\mathcal A$ its norm $w$ is the least size of a set of words contained in no member.

Moves $(i,k)$ are ordered lexicographically on a nonempty countable well-order times $\mathbb N$, with first coordinate $i_*$. Each offers a nonempty family by a table of finitely many earlier choices. A path makes all choices. Coordinate $i$ is deterministic until level $L_i$, with at most $k+1$ coordinates active by $k$. Uniformly on all legal histories, active moves have $\log w\ge B_k/2$ for all large $k$. Each prefix of a binary real $x\in[0,1]$ is read from finitely many choices. From a common level onward its length-$N_k$ prefix is absent from the option at $(i_*,k)$ on every path.

Then some $(u,v)\in Y$ and nonempty subfamilies given by finite earlier-choice tables, with uniform decrease $o(B_k)$ in log norm, ensure $ux+v\notin O_n$ on every remaining path for all $n$ beyond one common cutoff.

## Why it works

Group $n$ between successive $\lfloor q^j\rfloor=m$ and $\lfloor q^{j+1}\rfloor$ for $q>1$. Truncate $x$ at $\lceil qm\rceil+3$ bits and enlarge targets by $(C+1)2^{-m}$. Choose $2qt+4\epsilon<b<b'<\dim_H Y$. Two inputs separated by $2^{-\epsilon m}/2$ leave at most $2^{bm}$ parameter squares at level $m$ by inverting the two affine equations. Of any list of pairs, mark squares hit by at least a fraction $2^{-(b'-b)m}$. There are at most $2^{b'm}$. Outside these, $K>(2q+2)/(b'-b)$ successive restrictions empty the list. Apply this to **all** prior sublists of length at most $K$.

Group buckets $AN_\ell\le m<AN_{\ell+1}$ with $A>4/\epsilon$. Write $J$ for their count, $H$ for the product of option counts at earlier active levels, $Q_k=2^{N_k^{1/4}}$. In the finite hit game the hitter chooses freely below $\ell$, from an avoider's subfamily of norm $\ge w/Q_\ell$ at $\ell$, and subject to containing up to $\lfloor w/Q_k^2\rfloor$ specified words above. A win outside marks fixes low choices, a requirement of size $<w/Q_\ell$ at level $\ell$ (witness against losing choices), and a thinning costing at most $2\log Q_k$ higher up. Only apply that last change. Restart all higher groups on each win.

CHECKED. Within one epoch $C_\ell=KJ^3H^2+1$ wins would have compatible requirements since $C_\ell/Q_\ell<1/4$. Make $J+1$ batches, varying earlier choices and forcing the first coordinate to contain all previous prefixes and their neighbors. Prefix exclusion separates batches. Each win repeats a bucket in two batches, so among $\le J^3H^2$ pair choices one survives $K$ wins, impossible. Restarts multiply earlier bounds by $\prod_{j<k}(1+C_j)=N_k^{o(1)}$, leaving $o(B_k)$ cost. After stabilization the exceptional limsup has dimension at most $b'$. For a parameter outside it, merge the avoidance strategies using $w/Q_k-kw/Q_k^2\ge w/(2Q_k)$, since requiring $d$ words costs at most $d$ in norm.

## Limits

Finite dependencies, prefix exclusion and the rapid growth are essential. This tool is the finite-table implication. I did not audit the cardinal preservation or the cited Furstenberg estimate. The subring application is in a forcing extension.

## Tried on

- Yang–Mills (2026-12-26) · ARGUED. No use seen. The Wilson law has no free thinning operation preserving its expectations.
- Erdős–Volkmann subring question (2026-12-26) · PROVED in the source's model only. The finite argument cannot by itself change a consistency result into a ZFC exclusion.
