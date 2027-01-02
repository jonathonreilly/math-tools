---
name: Fixing noncommuting local frames at small log partition cost
does: Replace a Wilson integral by one with two prescribed holonomies per spatial block and a deterministic lower bound on spatial adjoint energy.
use_when: A calculation needs a legal choice of color axes on every slice and control of the error in the full positive integral.
kind: local-to-global
field: Gauge theory and operator estimates
status: conditional
checked: CHECKED local derivation including the four-box cost and a negative curvature example, with scalar bounds in Frames.lean
source: https://arxiv.org/pdf/2612.36478 §5 Lemmas 5.6 and 5.10 pp. 29, 33–35 for Gram degeneracy only. Local construction using line-holonomy.md and the loop energy idea in LIBRARY plaquette-pinning.md
found: 2026-12-27
---

## Statement

**CHECKED local extension, not a claim of the paper.** Take the four-dimensional periodic SU(2) Wilson integral, one Haar probability per link and factor $e^{\beta\operatorname{Re} U_p}$ per unoriented square, with $\operatorname{Re}$ half the fundamental trace and $\beta\ge0$. Choose a time axis. Use spatial coordinates $x,y,z$. All periods are at least three. Set
$$\ell=\max(1,\lceil 9\pi^2\beta\rceil),\qquad L\ge\max(4,\ell)\ \text{integer},\qquad \epsilon=2^{-\lfloor L/\ell\rfloor}.$$
Assume the $x$ period is at least $L+1$. There is a slice constraint of two loop values per block for which, with volume $V$ and partition functions $Z$ and $Z^\#$,
$$|\log Z^\#-\log Z|\le2V\epsilon.$$
The constraint fixes **values with Haar density normalization**. It is imposed by solving for one link in each loop, with the other links still integrated. No vanishing event is assigned positive probability.

Every configuration in $Z^\#$ obeys on each slice, for every real three-vector field $u$,
$$\sum_v|u_v|^2\le270L^2\sum_{e=(v,w)\ \mathrm{spatial}}|u_v-\operatorname{Ad}(U_e)u_w|^2.$$
In fact only edges parallel to $x,y$ are needed. The same statement holds on any periodically repeated cover.

**CHECKED pressure budget.** In a succession of four doublings from side $D$ to $2D$ take $L=\max(4,\ell\lceil20+4\log_2 D\rceil)$ and require $D\ge L+1$. Within each pair use the axis being doubled as time and the same spatial construction on the two boxes. The four pairs can use different spatial constraints. Let $d_j^\#=2\log Z_{j,\mathrm{short}}^\#-\log Z_{j,\mathrm{long}}^\#$, $j=0,\ldots,3$, with $j$ transverse periods already doubled. Then
$$\left|16\log Z(D)-\log Z(2D)-\sum_{j=0}^3 2^{3-j}d_j^\#\right|\le 1/4096.$$
At $\beta=O(\log D)$ one has $L=O(\log^2 D)$. The size condition holds eventually. One may increase $L$ to make the log cost vanish.

## Why it works

**CHECKED construction.** At every $z$ and time partition $x$ into intervals of $s\in[L+1,2L+1]$ vertices, $y$ into intervals of 3 to 5 vertices. In each case take intervals of minimum size and put the remainder into the last one. Ignore wrapping edges in a block. Choose its second row as spine and the left end of that row as base. For each of its two neighboring rows step to that row, traverse it to the right, step back and return along the spine. Fix these two based products to the quaternion units $i$ and $j$ respectively. This is an insertion in the integral, not a gauge choice eliminating physical variables.

The $s-1$ forward horizontal links on the chosen neighbor row are private. No square contains two from this list. A square can meet lists from two different loops. By [line-holonomy](line-holonomy.md), the joint density of the $m$ words lies between $(1-\epsilon)^m$ and $(1+\epsilon)^m$, also at this tuple. Solving for the last private link in every word is a Haar change of variables with unit Jacobian. The density there equals $Z^\#/Z$. Now $m\le V$, $\epsilon\le1/2$ and $-\log(1-\epsilon)\le2\epsilon$. The $j$th rectangle error is at most $8\cdot2^jD^4\epsilon$. Weight by $2^{3-j}$ and sum to obtain $256 D^4\epsilon\le1/4096$.

**CHECKED coercivity.** Write $E_B$ for the energy on internal edges of one block, $v$ the field at the base. The two holonomies act by half-turns in the adjoint. Thus
$$4|v|^2\le |v-\operatorname{Ad}(i)v|^2+|v-\operatorname{Ad}(j)v|^2\le12LE_B.$$
Indeed telescope along each simple loop of at most $4L+2\le6L$ steps with orthogonal transports and use Cauchy–Schwarz separately. Each vertex is reached by a simple path of length at most $6L$, so its squared field is at most $2|v|^2+12LE_B\le18LE_B$. There are at most $15L$ vertices. Sum the disjoint block energies.

**CHECKED transfer.** At one time slice take the Haar product of all unsolved variables as reference. Substitute the solved links into the *ordinary* gauge-averaged transfer kernel at both endpoints, with half the spatial action on either side. The resulting kernel is symmetric, strictly positive pointwise and positive semidefinite. Before restriction the temporal-identity kernel is the product of $e^{\beta X_e\cdot Y_e}$ times the two spatial weights. Its exponential series consists of positive Gram kernels. Averaging over temporal links inserts the commuting orthogonal projection onto gauge-invariant functions. Equivalently average its feature vectors separately at both endpoints. Evaluating those averaged feature vectors on constrained configurations preserves positivity even on a null set. Gluing gives $Z^\#=\operatorname{Tr}((T^\#)^t)$ for a period $t$. Use the same pins on every slice.

## Limits

**CHECKED counterexample to convexity.** Set all links to identity except the last private links set to $i,j$ as prescribed. At an interior column away from these links set one $z$ link to $-1$. No pinned word uses it. The other edges of its six squares are identities. Perturb to $-\exp(it)$ in quaternion notation. The six terms in the negative log weight have second derivative $-6\beta$ at zero. Thus for positive coupling even this deterministically controlled ensemble allows negative action curvature. The adjoint energy is a bound on a field on vertices. It does not control the gauge-invariant transfer spectrum. A central sign is invisible to these half-turns. In U(1) every adjoint action is trivial, so the field inequality fails.

**CHECKED scope.** Work file Frames.lean checks the two-axis inequality, vertex and block arithmetic, signed rectangle errors and final constants. The geometry, integrals and operator argument are hand proofs. The hard constraints change the law, and only the displayed partition comparison is asserted.

## Tried on

- Yang–Mills (2026-12-27) — CHECKED reduction, open estimate. Apply [open-slab-residual](open-slab-residual.md) to each constrained transfer. A normalized excited sum at most $1/4096$ for each short period gives total cost at most $(30+1)/4096<1/100$. First test the three open partition functions in that card, then a center-even observable. Reject any intervening estimate requiring a uniformly positive raw Hessian by the example above.
- Other compact simple groups (2026-12-27) — ARGUED. Choose a finite tuple whose adjoint actions have no common fixed vector. Such a tuple exists since intersections of fixed spaces strictly descend until they reach the Lie algebra center, which is zero. Use one row per generator plus a spine, allowing longer transverse connectors. Recalculate the smallest eigenvalue of the summed squared displacements and the block constants before use.
