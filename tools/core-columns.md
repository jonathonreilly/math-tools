---
name: Distance columns after pruning trees
does: Compute vertex or edge metric dimension by an exact optimization on the 2-core.
use_when: Many pendent trees meet a small cyclic core at individual roots.
kind: local-to-global
field: Graph theory
status: proved
checked: CHECKED here by hand, entering edge and reverse charging argument
source: https://arxiv.org/pdf/2612.31371v1 §2 pp. 2–4, Lemmas 2.1–2.2 and Theorem 2.3
found: 2026-12-22
---

## Statement

PROVED. Let $G$ be finite, simple, connected and unweighted with nonempty 2-core $H$. Landmarks are vertices. Resolve all vertices, or all edges using distance to the nearer endpoint, by distinct vectors of distances. Remove the core edges and root each tree $T_v$ at its core vertex. At node $u$ let $m(u)$ count child branches which are paths to a leaf. Put $L_v=\sum_{u\in T_v}(m(u)-1)_+$, $L=\sum L_v$, $A=\{v:L_v>0\}$. Let $\ell_v$ be the shortest such path length at the root, zero if absent.

Try $Z\subseteq V(H)$ with $S=A\cup Z$ of size at least two. Put $t_v=0$ on $Z$ and $\ell_v$ elsewhere. Compute distance vectors $R(v),F(e)$ in $H$ to $S$. Keep $Z$ iff the relevant indexed list has no duplicate entries.
- Vertices use $R(v)+h\mathbf1$ for $0\le h\le t_v$.
- Edges use every $F(e)$ and $R(v)+h\mathbf1$ for $0\le h<t_v$.

The answer is $L+\min|Z|$ with integral heights. Subtract the smaller height in a tie across two columns. The remaining height is at most the diameter, as is any height tying a core edge. One can therefore cap $\ell_v$ at $\operatorname{diam}(H)+1$.

## Why it works

Leave one leg per node empty, a shortest one at the root, selecting the other terminal leaves. Fill the remaining root leg at $Z$ or mark a singleton root. Two empty legs would tie. Equal depths separate at a branching point. CHECKED a marked branch saves at least one on its internal landmark even for its entering edge, while an outside landmark gives the opposite weak inequality. Only empty legs retain the core distances plus a common height. Conversely charge one extra for every newly occupied tree and every active root with legs all occupied. Each other positive residual column fits in an actual empty leg. A tie between two columns survives subtracting the lesser height.

## Limits

The two-root condition is essential since with one root its core neighbors tie. The optimization can be exponential in core size. I did not replay the separate theta graph case analysis.

## Tried on

- Yang–Mills (2026-12-22) — ARGUED no use seen. Periodic boxes have no attached trees.
- Cyclomatic bound for arbitrary connected graphs with cycles (2026-12-22) — ARGUED open here. Test the two minima on cores with three independent cycles and long subdivided chains.
