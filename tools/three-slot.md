---
name: Three-slot commutator test for tensor coercivity
does: A weighted frame and projected swaps give a strict quadratic deficit on symmetric tensors of degree at least three.
use_when: Projection estimates are sharp at degree two and higher-order equality would have to respect incompatible subspaces.
kind: rigidity
field: Random regular graph eigenvectors
status: proved
checked: CHECKED by Codex — quantitative hand derivation, degree-two counterexample and separate Lean check of the metric slot estimate. Did not check the complete entropy expansion.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/GOE-bulk-universality-for-fixed-degree-random-regular-graphs-September-23-2026/build/sections/03-entropy.tex#L429-L584 §3, tensor coercivity and Gaussian criterion
found: 2026-12-22
---

## Statement

**PROVED.** Let \(d\ge3\), \(p^2<4(d-1)/d^2\). In \(\mathbb R^d\) take a unit \(w\) and unit regular simplex vectors \(a_1,\ldots,a_d\) in \(w^\perp\) with pairwise inner product \(-1/(d-1)\). Set \(v_i=pw+\sqrt{1-p^2}a_i\). Work on \(\mathbb R^d\otimes\mathbb R^\ell\) for finite \(\ell\ge1\), extending spatial maps by the color identity. Let \(P_i\) project onto the colored plane spanned spatially by \(w,v_i\), and \(\sigma_i\) interchange those two unit vectors there. For fixed \(j\ge3\) there is \(c_j>0\) such that for every symmetric tensor \(H\) of order \(j\) with each \(P_i^{\otimes j}H\) fixed by \(\sigma_i^{\otimes j}\),
\[
 \|H\|^2-\tfrac12\sum_i\|P_i^{\otimes j}H\|^2\ge c_j\|H\|^2.
\]

## Why it works

**PROVED.** Form the unit bisectors \(e_\pm=(w\pm v_i)/\sqrt{2(1\pm p)}\) and the swapped orthonormal pair \((e_+\pm e_-)/\sqrt2\). Their squared \(w\)-components are \((1\pm\sqrt{1-p^2})/2\), strictly bracketing \(1/d\). Weight each pair positively to average \(1/d\) with weights summing to one. Summing the weighted rank-one projections over the simplex gives the identity by zero sum and isotropy. Apply in slot one and project every other slot into the corresponding plane. The swap equalizes the two projected contributions.

**CHECKED.** Equality forces \(P_i^{(s)}H=P_i^{\otimes j}H\) in every slot. Move \(P_k\) from slot 1 to 2, commute past \(P_i\) in slot 1, move \(P_i\) to 3, move \(P_k\) back, then \(P_i\) back. Thus each first-slot commutator kills \(H\). Spatially it is \(\langle a_i,a_k\rangle(a_i a_k^T-a_k a_i^T)\), invertible on that pair's span. Only the center survives, excluded by the swaps. Compactness gives strictness. In §3 this controls the first unmatched Hermite tensor after small Gaussian smoothing, since its squared norm leads the relative entropy expansion.

**CHECKED · Quantitative extension by hand.** For fixed \(d,p\) the same constant works for all \(j\ge3\) and all \(\ell\). Write \(\Delta\) for the left side, \(G_i=P_i^{\otimes j}H\), \(e_i^2=\|P_i^{(1)}H\|^2-\|G_i\|^2\). Put
\[
 b=\tfrac12\left(1-\frac{d-2}{d\sqrt{1-p^2}}\right),\quad
 q=-1/(d-1),\quad \lambda=dq^2(1-q^2),\quad
 c_j=\frac{b(1-|p|)\lambda}{16d+b(1-|p|)\lambda}.
\]
The smaller frame weight is \(b>0\), so \(\Delta\ge b\sum e_i^2\). In two different slots the projections commute and their joint range contains the all-slot range. Symmetry thus gives
\(\|(P_i^{(s)}-P_i^{(t)})H\|^2\le2e_i^2\).
The four moves above cost at most \(2\sqrt2(e_i+e_k)\) in norm, hence \(16(e_i^2+e_k^2)\) in squared norm.

Let \(T^2\) be the squared norm transverse to \(w\) in slot one. Summing commutator squares gives
\(\lambda T^2\le16(d-1)\Delta/b\).
Indeed each spatial commutator squared in the sense \(C^*C\) is \(q^2(1-q^2)\) times the projection onto the corresponding pair span. The sum of those projections is \(d I\) on \(w^\perp\) by permutation symmetry of the simplex and trace. In \(G_i\) the first-slot squared projections onto \(w,v_i\) are equal and sum to at most \((1+|p|)\|G_i\|^2\). Its component along \(a_i\) therefore has squared norm at least \((1-|p|)\|G_i\|^2/2\), at most the corresponding squared norm in \(H\). Sum and use the simplex identity to get
\((1-|p|)(\|H\|^2-\Delta)\le dT^2/(d-1)\).
Combining proves the displayed choice. The paper uses compactness for this step.

## Limits

**CHECKED.** With one color and \(j=2\), the identity tensor has squared norm \(d\) and each compression has squared norm 2. Equality is real. The explicit estimate deteriorates at the bulk edge and as the number of planes grows. It assumes exact projected swaps.

## Tried on

- **CHECKED · SU(2) (2026-12-22), worked for a related four-leg test, failed uniformly over spins.** Replace the planes by rays in each of the three pair-coupling bases and average the three sums of all-slot squared norms. On four equal positive spins this loses at least \(1/96\) of the squared norm for \(j\ge3\) by a separate overlap argument. On \((1/2,s,s,2s-1/2)\) the loss can be at most \(5j/[3(4s+2)]\) even with multiplicity two. Thus a sector-by-sector uniform claim fails.
- **ARGUED · Wilson blocking (2026-12-22), open, priority.** Identify the actual quadratic form on a blocked link after removing scalar and quadratic modes. Test first for a comparison with these ray losses and a cutoff-uniform exclusion or suppression of the nearly aligned sectors. A sequence of normalized fluctuations concentrating there without another loss kills this application.
- Yang-Mills mass gap (2026-12-29), row 2756, gpt-6.3-astra max, four sessions, author only, not checked. Worked out on the Wilson field, one trial. Withheld boundedly many links far away for each nearby angular contrast, leaving all other links revealed. Outcome: PROVED (146)–(150). A definite part of the late response is lost at logarithmically growing distances. The exterior constant at the much larger cutoff may still see every withheld link. Numbers in brackets are equations of the [write-up](https://github.com/jonathonreilly/qubit-lattice-axiom-framework/blob/claude/ym4d-hard-route/.claude/science/physics-loops/ym4d-hard-route-20261030/library/astra63-toolkit-chains.md).
