---
name: Randomly crossed gauge projections on two copies
does: Bound every nonconstant eigenvalue of an averaged compression by a power of the girth.
use_when: Gauge constraints at each vertex can be reconnected independently between two copies.
kind: decay-and-gaps
field: Tensor ranks and lattice gauge theory
status: claimed
checked: CHECKED by Codex by hand. Lean checked two scalar inequalities in work/Transfer.lean.
source: https://hexagonmath.org/2612.09572v1 pp. 4–5, Theorem 4 and (7) for the projection comparison. The gauge estimate is a new derivation.
found: 2026-12-28
---

## Statement

**CHECKED by hand · New application.** Fix a finite simple graph with no cycle shorter than \(g\ge3\). Orient the edges arbitrarily. Use probability Haar and let \(H_0\) be the gauge-invariant subspace of \(L^2(SU(2)^E)\). Vertex rotations act by left multiplication at tails and inverse right multiplication at heads. In two copies let \(P\) be projection onto \(H_0^{\otimes2}\), by two independent rotations per vertex.

Independently mark each incident half-edge with probability \(1/2\). At each marked end, exchange which of the two rotations acts on the two copies of the link. Leave the other ends unchanged. Haar average these modified actions, with the marks \(s\) fixed, to get \(Q_s\). These are orthogonal projections since the two ends commute. On \(H_0^{\otimes2}\) put \(\Theta=P(E_s Q_s)P\) and let \(\Pi\) project onto the joint constant. Then
\[
 0\le \Theta-\Pi\le (5/8)^g(I-\Pi).
\]
The exponent and base are attained on a cycle of length \(g\). No upper cutoff on spins is required.

## Why it works

**CITED** Peter–Weyl decomposition and irreducible tensor duality. Fix the irrep on each edge of each copy. Regroup the representation spaces at their respective ends. In this block the vertex spaces form a tensor product. All projections preserve the block.

**CHECKED · One vertex.** For one pattern of marks, decompose the marked and remaining ends separately into irreducibles in each copy. Keep their multiplicity spaces. To survive \(P\) the two resulting labels in a copy must be dual. To survive both tests the marked labels in the two copies must also agree. For a common dimension \(d\), in dual bases the two normalized pairing tensors have entries \(\delta_{ij}\delta_{kl}/d\) and \(\delta_{il}\delta_{kj}/d\). They have \(d\) common terms. Compression therefore gives \(1/d^2\) times the original projection, tensored with identity on all multiplicities.

If a fixed end \(e\) in one copy is nontrivial, let \(E_S\) select total spin zero on the marked subset \(S\) in that copy. Locally
\[
 P Q_S P\le \tfrac14P+\tfrac34 P E_S P.
\]
Pair subsets differing by \(e\). For \(e\notin S\), \(E_{S\cup\{e\}}\) requires the representation on \(S\) dual to that of \(e\), orthogonal to the trivial representation. Hence \(E_S+E_{S\cup\{e\}}\le I\), giving the average bound \(5/8\). On a cycle carrying dimension two on every edge of both copies, two of the four choices give one and two give \(1/4\) at each vertex.

**CHECKED · Globalization.** In either copy a nonempty support of nontrivial labels has no degree-one vertex if \(P\) survives. It contains a cycle. Independence of the marks multiplies at least \(g\) local savings. The all-trivial block is exactly \(\Pi\). Take the Hilbert direct sum.

## Limits

**CHECKED · Abelian control.** On a graph containing a cycle, identical nonzero divergence-free integer flows in both \(U(1)\) copies survive every switch. The full-space estimate fails. On the antisymmetric subspace, however, two flows have to differ since each flow space has dimension one. Their difference is divergence-free. At a vertex with a differing end, toggling that end permits at most one of the two choices to satisfy the crossed constraint. Thus even \(2^{-g}\) works there. An argument using just the antisymmetric contraction would pass this gapless control.

The contraction concerns auxiliary gauge projections. It gives no decay rate for the transfer operator. **CHECKED** [Lean source](../work/Transfer.lean) and [log](../work/Transfer.log) cover the cleared singlet inequality and final rational budget only. No representation theory or trace estimates are formalized.

## Tried on

- **CHECKED** Yang–Mills (2026-12-28) — worked as a finite-volume comparison. The centered upper bound remains open. On a periodic box take even time length \(D\ge4\), with each of the three spatial lengths \(D\) or \(2D\). For the symmetric Wilson time kernel \(T\) on \(H_0\), put \(\rho=T^D/\operatorname{Tr} T^D\). This kernel splits the spatial weight equally across the two ends and integrates time links. It is bounded at fixed volume, symmetric by time reversal, with nonnegative even powers. Gluing gives \(B=\operatorname{Tr}\rho^2=Z_{\rm double\ time}/Z^2\). For copy swap \(S\), \(W=(I-S)(\rho\otimes\rho)\ge0\) has trace \(1-B\) and kills the constants. Thus with \(q=(5/8)^4\),
\[
 (1-q)(1-B)\le J:= E_s\operatorname{Tr}[(I-Q_s)W]\le1-B .
\]
Here extend \(W\) by zero off the invariant space. If \(J\le1/1800\) at each of four successive axis doublings, \(-\log B\le(1/1800)/(1-q-1/1800)\) since \(-\log B\le(1-B)/B\). The weights \(8,4,2,1\) then give total defect at most \(1/100\). Estimating \(J\) directly still requires essentially the original precision.

- **CHECKED** Quick rejection test (2026-12-28) — failed for the shortcut \(W\le2\rho\otimes\rho\). The uncentered trace with \(\rho\otimes\rho\) is at least \((1-q)(1-p_0^2)\), \(p_0=\langle1,\rho1\rangle\). In isotropic weak coupling \(p_0\to0\) uniformly in these volumes. Indeed write the plaquette cost as \(1-\operatorname{tr}(U_p)/2\). Keeping each link within distance \(\beta^{-1/2}\) of identity costs at most \(O(V\log\beta)\) in negative log probability by the dimension-three Haar ball estimate, and gives action \(O(V)\) by the triangle inequality and quadratic cost. Hence \(-\log Z=O(V\log\beta)\) for normalized weights. Its derivative is the expected total cost, decreasing by the variance identity. Translation invariance in each orientation now bounds the mean cost of a fixed spatial plaquette by \(O(\log\beta/\beta)\).

  Its event \(E\) of cost \(\le\epsilon\) has slice probability \(\mu(E)\to1\) at each fixed \(\epsilon>0\), while spatial Haar mass \(h(E)\to0\) as \(\epsilon\downarrow0\). By gluing, \(\mu(F)=\operatorname{Tr}(\rho\,1_F)\) for invariant events. Split the constant on \(E,E^c\). Bound the first term using \(\|\sqrt\rho\|\le1\) and the second using the Hilbert–Schmidt norm of \(\sqrt\rho\,1_{E^c}\) with the indicator acting by multiplication. This gives \(\sqrt{p_0}\le\sqrt{h(E)}+\sqrt{\mu(E^c)}\). Taking the limits in order proves the claim. A useful upper estimate must preserve the cancellation against the swapped trace.

- **CHECKED** Local version (2026-12-28) — the [antisymmetric collision bound](wedge-collisions.md) reduces the comparison to one vertex at sufficiently large coupling. It also shows that summing the individual losses costs a factor proportional to spatial volume.
