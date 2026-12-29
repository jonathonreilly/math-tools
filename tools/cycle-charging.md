---
name: Charging projected cycles to disjoint exteriors
does: Turns local edge deficits on overlapping graphs into a global spectral gap.
use_when: Cycle spaces split by copies and all later intersections of each copy fit in one small tree.
kind: local-to-global
field: Geometric group theory
status: proved
checked: CHECKED by Codex for attachment packing, rank losses and the coarea constant. The coned geometry supplying the order was not checked.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/An-Irrational-Trace-Counterexample-to-Reduced-Baum-Connes-September-23-2026/paper.pdf §5, deficits and spectral gap
found: 2026-12-28
---

## Statement

PROVED in the graphical application. Let an enabled simple graph on \(U\) have maximum degree \(d\ge3\), and let \(0<c\le1/200\). Assume for every finite vertex set \(Y\subset U\) with induced graph \(A\) its binary cycles admit a linear decomposition as sums of cycles in finitely many ordered finite simple ambient graphs \(P_1,\ldots,P_m\), all edges identified in one common graph. Require the following for each \(P\).

- Girth at least \(\sigma\), \(5/\sigma<c/4\). An induced tree \(B_P\) of diameter at most \(2r\) contains every vertex shared with a later graph, and \(\sigma-2r-2>\sigma/2\).
- For each \(W\subset Y\cap P\), twice the number of edges of \(A\cap P\) internal to \(W\) is at most \((d-c)|W|\).

Then \(d|Y|-2|E(A)|\ge(c/2)|Y|\) and \(dI-\operatorname{Adj}\ge c^2/(8d)\) on \(\ell^2(U)\).

## Why it works

Eliminate cycle coordinates in order by restricting to the kernel of all earlier projections. Rank-nullity sums the dimensions of the successive images. At \(P\), any edge absent from \(A\) in its projected cycle must cancel in a later coordinate. Both its endpoints then lie in \(B_P\), which is induced. Thus bound the image rank in \(B_P\cup(A\cap P)\).

CHECKED. An exterior component \(C\) contributes at most \((d/2-1-c/2+1/\sigma)|C|\) internal cycles by Euler and girth. Its \(\ell\) attachments add \((\ell-1)_+\). Distinct attachment endpoints in \(C\) must be more than \(\sigma/2\) apart, since joining through the tree makes a cycle. If \(\ell\ge2\), disjoint intrinsic balls of radius \(\lfloor\sigma/4\rfloor\) each have more than \(\sigma/4\) vertices along paths to another endpoint. Hence the extra rank is at most \(4|C|/\sigma\). The exterior sets charged across copies are disjoint. Sum and use Euler again.

Integrate the deficit on superlevel sets of \(|u|^2\). Include \(d-\deg x\) edges to zero per vertex. Cauchy–Schwarz on differences times sums costs at most \(2d\|u\|^2\) in the squared sum factor, giving the spectral bound.

## Limits

Pairwise small overlaps do not supply the tree containing their union. Projection can add edges, so counting only cycles visible inside \(A\cap P\) is invalid. In the paper \(U\) excludes the isolated valid components.

## Tried on

- Yang–Mills (2026-12-28) — ARGUED. Ordinary plaquette patches have girth four and cyclic intersections. Reject direct application. A different derived graph would need a genuine cycle decomposition and a killed walk whose gap controls the physical transfer spectrum.
