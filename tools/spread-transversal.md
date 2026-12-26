---
name: Independent transversals with joint prescription bounds
does: Choose one compatible vertex per class while bounding every prescribed subchoice and retaining many points on every line.
use_when: A greedy choice must remain sufficiently dispersed for a later union bound even when some pairs have large codegrees.
kind: construction
field: Probabilistic combinatorics
status: proved
checked: Codex checked the extra degree drift, the role of the exceptional set and the factor in the conditioned tail.
source: https://github.com/openai/math/blob/25d68c071b/preprints/Balanced-Counterexamples-to-Rysers-Conjecture-at-Prime-Orders-September-27-2026/paper.pdf §5, selection proposition, stopping argument and cylinder estimates
found: 2026-12-26
---

## Statement

PROVED. Fix $c,C>0$, $0<c_0\le1$. For large integers $q$, partition a finite simple graph into $n=2(q+1)$ independent classes of sizes in $[cq,q]$. Assume degree at most $Cq$ and at most $q^{1/8}$ neighbors in any one class. Each $v$ must admit $J(v)$ of size at most $q^{1/8}$, consisting only of neighbors or members of its class, such that
$$
 |N(v)\cap N(w)|\le q^{1/8}\qquad(w\notin J(v)).
$$
A randomized procedure returns an independent transversal with probability $1-o(1)$. For any $s$ prescribed vertices from distinct classes, the probability of success **and** those choices is at most $(K/q)^s$.

Optionally take two classes per direction in an affine plane of order $q$ and inject each class into its parallel class of lines. Fix $T_\ell\subset\ell$ of size at least $c_0q$ for every line. Except with probability $o(1)$, on success every $T_\ell$ retains at least $\rho q$ points after removing those on selected lines other than $\ell$. All errors are uniform. Permissible constants are
$$
 P=4C/c+4,\quad s_0=e^{-6P},\quad B=2/(cs_0),\quad
 K=\max(1,e^{1/2}B),\qquad \rho=c_0e^{-6B}/4.
$$

## Why it works

PROVED. Pick a uniform remaining class, then a uniform survivor. If $r_v$ is the pre-step probability of conflict, delete each unconflicted vertex independently with probability $(P/q-r_v)/(1-r_v)$. Abort if a rate would be negative or a class has fewer than $cq(1-P/q)^t/2$ survivors at step $t$. Compute survival hypothetically even in the chosen class. Sizes track $(1-P/q)^t$, degrees have an extra factor $h/n$ when $h$ classes remain.

CHECKED. Each neighbor survives before class removal with probability $1-P/q$. The event its own class was picked and it survived has probability at least $(1-P/q)/h$ since it then has no conflict. Subtraction gives the extra drift. A choice in $J(v)$ ends any need to track $v$. Censor that jump and stop its track. For $h\ge aq$ its probability is $O(q^{1/8-2})$, hence accumulated extra drift is $O(q^{1/8})$. PROVED. Also abort on more than $q^{1/8}$ thinning deletions in any tracked neighborhood or class in one step, censoring that update. Factorial moments control these aborts. Bounded increments of order $q^{1/8}$ give simultaneous errors $q^{4/5}$. A line with $T$ points left loses at most one, with probability at most $BT/q$.

PROVED. Stop at $\lceil aq\rceil$ classes for $0<a<\min(1,\rho/2,c/(100(C+1)))$. This tail can cost at most that many points per line. The remaining degree is at most one eighth the minimum class size with high probability. Sample independently uniformly there conditioned on avoiding conflicts. Local lemma weights $2/(L_iL_j)$ per edge between classes of remaining sizes $L_i,L_j$ sum to at most $1/4$ per class. CHECKED. Omitting events touching $s$ fixed classes thus costs at most $e^{s/2}$ via $-\log(1-x)\le2x$ for $x\le1/2$. Fix the random class permutation only now to multiply prescription bounds.

## Limits

PROVED. The drift argument needs a fresh uniform next class. Conditioning on the full permutation or future success there would require a new argument. The constants can be extremely small for occupancy. I did not audit the full geometric construction producing the graph.

## Tried on

- Yang–Mills (2026-12-26) · ARGUED. No direct use seen. Uniform dispersion of a selected sparse set does not estimate the weights of all Wilson surfaces. A test would require a comparison with the physical measure.
