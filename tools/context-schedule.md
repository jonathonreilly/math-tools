---
name: Ordering commuting tests under intervening noise
does: Compute survival of a product identity from partial products and schedule shared measurements at fixed times.
use_when: One needs compatible marginals across several tests, with visibility depending on the measured Pauli weights.
kind: algebraic
field: Quantum contextuality
status: proved
checked: Codex checked the partial-product recursion for arbitrary length, the timing constraint and the matching convex decomposition. No physical implementation checked.
source: https://arxiv.org/pdf/2612.35674v1 §VI pp. 14–18 (32)–(46), Prop. 9 and App. E pp. 23–24
found: 2026-12-26
---

## Statement

PROVED for triples with depolarization. CHECKED generalization. Measure commuting Hermitian involutions $O_1,\ldots,O_r$ with $\prod O_i=sI$, $s=\pm1$, by binary Lüders instruments. Suppose the channel in each gap has adjoint $\Lambda_i^*$ with
$$\Lambda_i^*(O_{i+1}\cdots O_r)=a_i O_{i+1}\cdots O_r.$$
The expected product of outcomes is $s\prod_{i<r}a_i$ for every initial state. For three Pauli strings under identical independent qubit depolarization with single-site visibility $\eta\in[0,1]$ each interval, this is $s\eta^{w_1+w_3}$ where weight counts nonidentity sites.

PROVED. For the following array, use its three rows and three columns as contexts, summing the product means with minus on the last column only. Juxtaposition inside an entry denotes a tensor product.
$$\begin{pmatrix} L&M&N\\ l&m&n\\ \lambda&\mu&\nu\end{pmatrix}
=\begin{pmatrix}ZI&IZ&ZZ\\ IX&XI&XX\\ ZX&XZ&YY\end{pmatrix}.$$
With each observable at the same time in both its contexts the maximum is $2\eta^2+2\eta^3+2\eta^4$. Attain it with orders $(N,L,M),(m,n,l),(\lambda,\mu,\nu),(\lambda,L,l),(m,\mu,M),(N,n,\nu)$.

PROVED different noise model. Use these orders, a noiseless first interval and any single-qubit channel $G$ on the first qubit only in the second interval. Let $d=\|G(Y)\|_1/2$. Choose $U$ with $UG(Y)U^\dagger=dY$, replacing the last readout of $\nu$ by $U^\dagger YU\otimes Y$ in both contexts. Then the score is $4+2d$ on every input. The minimum over inputs of the contextual fraction is exactly $d$. This fraction is one minus the maximum weight of a family of context laws coming from a joint law of all nine signs in a convex decomposition with consistent shared marginals.

## Why it works

CHECKED. Propagate the final observable backwards. Each signed measurement maps $X$ to $\{X,O_i\}/2$, multiplication on a commuting suffix. For depolarization, earlier unrecorded measurements fix later observables in the adjoint picture, so equal times give equal marginals. At most one of $N,n$ and one of $\lambda,\mu$ can be in the middle by their shared column and row. Thus at most two of the four mixed contexts can avoid a weight-two endpoint. The displayed orders attain both savings.

PROVED. With only $G$, the four mixed contexts end on the untouched qubit. In either global context the first two outcomes $a,b$ fix a joint eigenstate with $YY$ eigenvalue $sab$. Every other Pauli term in the pulled-back final observable anticommutes with one of those two, so its conditional mean is zero. The $YY$ coefficient is $d$, giving conditional mean $sab d$ and the same final marginal in both contexts. A joint sign assignment scores at most four by even parity of the six unsigned products. The algebraic maximum is six, forcing contextual fraction at least $d$.

CHECKED. At the maximally mixed input every context law is $(1+abc\,t)/8$ with $t=1$ in mixed contexts and $d,-d$ in the two global ones. At zero take independent fair $L,M,l,m,\nu$ and assign $N=LM,n=lm,\lambda=Ll,\mu=Mm$. These give the required pairwise independent signs. Mixing this joint model with the $d=1$ model in weights $1-d,d$ realizes the lower bound.

## Limits

ARGUED. Optimizing each order separately may spoil marginal consistency. For example a weight-two test at the first versus last time has a relative factor $\eta^4$. A scalar measure of total coherence cannot replace the surviving axis. Dephasing along $X$ or $Y$ gives respectively $d=0$ or $1$.

## Tried on

- Yang–Mills mass gap (2026-12-26). ARGUED, no direct use. A closed loop product could telescope if transfer acted diagonally on every suffix. Test a two-plaquette suffix first. Mixing into another representation invalidates scalar propagation, and the bare lattice visibility has no uniform physical bound here.
