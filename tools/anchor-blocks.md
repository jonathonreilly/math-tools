---
name: Finite anchors obstructing bounded approximation
does: Build a fixed finite test set defeating all finite-rank maps below a prescribed norm on a uniformly discrete free space.
use_when: A finite-dimensional range can depend on the approximation, so a lower bound for a prescribed projection is insufficient.
kind: counterexample
field: Banach space theory
status: proved
checked: Codex checked the parameter slack, common-support perturbation, bump pairing and wedge reduction by hand.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Failure-of-Bounded-Approximation-in-a-Lipschitz-Free-Space-over-a-Uniformly-Discrete-Metric-Space-September-26-2026/main.pdf §§1–4, §6 and final sufficient criterion
found: 2026-12-22
---

## Statement

**PROVED.** For each integer \(p\ge1\) there is a countably infinite pointed metric space \(M_p\) of separation at least one and diameter at most \(B=300p^2+150p+5\) with finite \(A_p\ni o\) such that every finite-rank operator \(T_0\) on its real Lipschitz-free space of norm at most \(p\) satisfies
\[
 \max_{a\in A_p}\|T_0\delta_a-\delta_a\|\ge1/2.
\]
Here the free space is the closed span of evaluations in the dual of real Lipschitz functions vanishing at \(o\), with Lipschitz norm. Each block has \(2B\)-bounded approximation. Identifying the origins with distances across blocks given by the sum of distances to the origin yields a uniformly discrete space whose free space has approximation on compact sets but no uniform norm bound.

## Why it works

**PROVED** construction. Set \(L=10p,\ R=3L,\ K=10p(R+1),\ D=K+2L+5,\ V=1+4pB\). Choose even \(\Delta\ge4\) with \(\Delta>20V\), set \(Q=\Delta^{2L+1}, H=\Delta^{D+1}\), and choose integer \(k>2\Delta QH\). Take disjoint finite regular graphs approaching the independently \(k\)-colored regular tree in every fixed colored-ball frequency. The paper uses \(\Delta/2\) independent random permutations, counts loops twice, and selects a deterministic sequence by one- and two-root exploration and diagonalization.

Label each vertex by the vector of distances to the colors capped at \(D\), including absent colors. Add one anchor per realized label, and take any anchor as origin. Use shortest paths on vertices with original edges of length 1, attachments to the matching anchor of length \(R\), and anchor edges of length \(2R\) plus sup label distance. Thus labels are 1-Lipschitz, diameter is at most \(4R+D=B\), radius-\(2L\) balls have at most \(Q\) points and each label has at most \(H\) uncapped coordinates.

**CHECKED** by hand. A counterexample operator can be perturbed by \(<\min(p,1/(2B))\) in norm by approximating a basis of its range by finitely supported vectors. The result has common finite support \(S\) including the origin, norm \(\le2p\) and anchor error \(<1\). Write \(T\delta_x\) as a signed combination and add mass at \(o\) to total one. Testing signs gives variation \(\le1+4pB\). For label map \(h\), take
\(b_x(j)=L(1-\|h(x)-h(j)\|_\infty/K)_+\).
Its integral is at least \(L-L(2pR+1)/K\ge3L/4\) by comparing with the anchor. Compatibility at label distance \(\le K+2L+1<D\) meets [continuation records](continuation-records.md), and forces the source color into an uncapped coordinate. Now choose a length and a graph with bad fraction \(<1/(20V)\). The edge lower bound exceeds \(11p\), while \(\|T\|\le2p\) and edge length one give at most \(2p\).

## Limits

The infinite graph sequence is essential to this construction. On the block, testing half the coefficient signs bounds the free norm below by half the \(\ell_1\) norm, while diameter gives the upper factor \(B\). Coordinate truncations give the claimed bound. On the wedge, contractive retractions to finite collections of blocks converge uniformly on compacts, so approximate next within those blocks. A common bound would restrict to every block. I did not independently reproduce the random graph construction or the cited nonlinear implication.

## Tried on

- **ARGUED — Yang–Mills (2026-12-22), no direct use.** The blocks warn against taking approximation for each fixed cutoff as evidence for a common norm bound. The free-space obstruction does not apply to orthogonal Hilbert projections.
- **ARGUED — quantitative renorming of \(\ell_1\) (2026-12-22), open as an optimization.** Try to narrow the order-\(p\) versus order-\(p^2\) gap. The current bump requires \(K\) of order \(pR\) with \(R>2L\) and \(L\) of order \(p\).
