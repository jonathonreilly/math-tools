---
name: Packing simultaneous tiling tests into a rotating tile
does: Encode many finite exact covers and one infinite bar partition in a single planar tile.
use_when: The same unknown must solve every test, with rotation acting on the tests.
kind: construction
field: Tiling theory
status: proved
checked: Codex checked subtraction of the lifts, orbit count and the zero-density hole argument by hand. No Lean replay.
source: https://arxiv.org/pdf/2612.35666v1 §3.3 and https://slef.github.io/one-tile-paper/slop.pdf §3 Lemma 10 pp. 13–15
found: 2026-12-26
---

## Statement

PROVED. Let $J(x,y)=(-y,x)$ and let $\pi:\mathbb Z^2\to G$ be a finite quotient with $J$-stable kernel. Take a nonempty finite family of nonempty subsets $T$ of $G$, closed under $J$, and $d\in\mathbb N_{>0}$. Put $H=\{-e_1,0,e_1\}, V=JH$. Write $\oplus$ for a sum with unique representations. Ask for
$$ E_0\oplus T=G\quad\text{for every }T,\qquad \pi^{-1} E_0=\text{disjoint union of translates of }dH,dV.$$
Compute an even $m$ and a finite $S$ invariant under $D(w)=Jw+(1,0)$ such that this is equivalent to tiling $\mathbb Z^2$ by translates and quarter-turns of $S\oplus mdH$. This tile is centrally symmetric and disconnected. Existence with a doubly periodic bar partition corresponds to existence of a doubly periodic tiling. Periodicity of the support alone is automatic.

## Why it works

PROVED. Lift each $T$ to representatives $L$ separated in sup norm by more than $2d+\max_j\|b_j\|_\infty$, where $b_1,b_2$ form a kernel basis. Add two variants replacing one representative $v$ by $v+b_j$. Translate all lifts by a common kernel vector into $x,y>d+6$ and include their formal four-element rotation orbits $L_{Ji}=JL_i$, keeping distinct indices even for repetitions. For bar centers $A,B$ set $e=1_A*1_{dH}+1_B*1_{dV}$. Each equation $1_{L_i}*e=1$ forces $e$ to be binary. CHECKED. Subtract the variant equations to force $e(x-v)=e(x-v-b_j)$. Exactly the quotient problem remains.

PROVED. Partition one representative per residue modulo $m$ between sets $W_i$ such that $W_{Ji}=D W_i$ and
$$ W_i-W_i\supset([-m,m]^2\cap\mathbb Z^2)\setminus m\mathbb Z^2.$$
With $s$ indices, label one base per $D$-orbit independently and uniformly and lift it from $[0,m)^2$ by $mz$, $z$ uniform in $\{-3,\ldots,3\}^2$. Propagate by $D,J$. For even $m$, $D^2 w=w$ has no solutions modulo $m$. For a prescribed difference $u$, at most $2+4+2$ of the $m^2$ pairs $(w,w+u)$ lie within one orbit, by the kernels of $I-J^k$ for $k=1,2,3$. Greedy selection leaves at least $(m^2-8)/16$ independent pairs since each choice uses eight residues, each incident to two pairs. Requiring both labels $i$, zero offset at one residue and the carry in $\{-1,0,1\}^2$ at the other costs at most a factor $(49s)^2$ in inverse probability. Affine rotation adds at most one further carry. Union bound over $s(2m+1)^2$ possibilities gives existence for large $m$. Exhaustive search suffices.

Set $S=\bigcup_i(mL_i+W_i)$. The lifts of $W_i$ have norm at most $4m$, leaving the quadrant clusters separated. Directness follows from residue uniqueness and lift separation. A solution gives centers $mA,mB$ for the two orientations. Conversely from centers $A',B'$ form
$$\Lambda_i=(A'+m(L_i+dH))\cup(B'+m(L_i+dV)).$$
The $\Lambda_i\oplus W_i$ partition the plane lattice. The differences force $\Lambda_i+[0,m)^2$ to pack and any edge neighbors to align. CHECKED. If $h_i$ counts the integer holes in a radius-$N$ box, boundary counting gives $m^2|\Lambda_i\cap\mathrm{box}|=|\mathrm{box}|-h_i+O(N)$ and $\sum_i |W_i||\Lambda_i\cap\mathrm{box}|=|\mathrm{box}|+O(N)$. Thus $\sum_i|W_i|h_i=O(N)$. For each fixed radius the bad centers have density zero. Translate common hole-free boxes of growing size to the origin and take a local subsequential limit of the two center indicators. Exact coverage and packing survive because the constraints are finite. Each square tiling is now one grid coset by edge alignment, common to all indices via any tile center. Translate and divide centers by $m$ to get the simultaneous equations. A periodic solution had no holes to begin with.

## Limits

ARGUED. The search need not be small. The limit gives existence, with no promise of recovering the original center set or preserving its frequencies. Omitting the differences at distance exactly $m$ permits sliding edges.

## Tried on

- Yang–Mills mass gap (2026-12-26). ARGUED, no direct use. Wilson weights allow local overlaps, so the packing implication already fails. A toy hard constraint must first force a common residue grid without excluding positive-weight configurations.
- Undecidability for a connected planar monotile (2026-12-26). ARGUED, open transfer. Joining the quadrant clusters would have to preserve both residue uniqueness and the hole count. A bridge duplicating a residue breaks this construction immediately.
