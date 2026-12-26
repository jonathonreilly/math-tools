---
name: Area-preserving compression of thin ordered chains
does: Turns a linear bound on directed chain rewards into a small selected-tail bound at the weak second-moment threshold.
use_when: Selection biases large values, yet candidate sets are nearly ordered in a thin strip.
kind: concentration
field: Planar first-passage percolation
status: proved
checked: CHECKED here by the matching, collision exponent and the integrated sparse-list estimate.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Strict-convexity-and-differentiability-of-the-planar-exponential-first-passage-limit-shape-September-24-2026/main.pdf — Part II, §12, thin diagrams and selected tails
found: 2026-12-22
---

## Statement

**PROVED** (fixed coordinates version). On a full-rank planar lattice let $Y_z\ge0$ be iid, possibly with laws varying in a family. Fix a closed convex cone $K$ of nonempty interior strictly within the positive quadrant except at zero, and $r_0>0$. In each translate of $[-L,L]^2$, $L\ge1$, suppose the expected maximum reward $\sum Y_z$ of chains with consecutive increments in $K$ and both components $\ge r_0$ is $\le C_0L+C_1$ uniformly, including singletons.

Fix $c,H>0$, multiplicity bound $m$ and deterministic $E$ with positive determinant. Consider sequences $z_i$ of multiplicity $\le m$ whose coordinates $E^{-1}z_i$ lie in $[-H,cN+H]\times[-H,\delta N+H]$, with $E^{-1}(z_j-z_i)\ge(-H,-H)$ for **all** $i<j$. Require a path visiting their distinct sites with starting distance from zero plus length at most $c(N+1)$. For $N,F,T\ge1$ and $0\le\delta\le F^{-2}$,
$$\mathbb E\sup_{\text{such sequences}}\sum_iY_{z_i}1_{Y_{z_i}>T}
\le CN/F+C_F(N+1)/T+C_F.$$
Constants are uniform in the laws, $C$ independent of $F$.

## Why it works

**CHECKED.** Testing singletons on a square containing $1/P(Y>t)$ sites gives $P(Y>t)\lesssim t^{-2}$. To avoid the divergent square-root tail integral, map the strip by $A=(\det E/\det U)^{1/2}U\,\mathrm{diag}(1/F,F)E^{-1}$ with positively oriented columns of $U$ strictly inside $K$. Match the transformed fundamental tiles to old ones by positive-area intersection. Equal areas give Hall's inequalities on both sides, local finiteness gives a perfect matching by compactness. The induced lattice permutation differs from $A$ by a bounded error. Thus all sufficiently separated pairs in order map into the target cone with the required margins. One deterministic permutation works for every sequence and preserves the iid law.

Greedily retain large values in descending order with mutual distances $>R_F$, enough for that margin. Restored to sequence order these fit one chain in a square of radius $O(N/F)+O_F(1)$. A discarded site has a different neighbor within $R_F$ worth at least as much. Its collision variable therefore has tail $O_F(t^{-4})$ and bounded dependence range. For independent indicators of density at most $p$, lists of $\ell$ distinct marked sites under path budget $O(N+1)$ have union bound $(C(N+1)\sqrt p/\ell)^{2\ell}$ by counting successive displacements of length $d$ in $O(d+1)$ ways. Summing gives expected count $O((N+1)\sqrt p)$. Split into finitely many independent sublattices, integrate from $T$ and include the threshold term to get $O_F((N+1)/T)$. Multiplicity costs at most $m$.

## Limits

Choose $F$ first, then $T$, then $N$. A separate permutation chosen by the sample invalidates the law comparison. The linear chain bound in the paper requires a separate routing argument, not checked here. Generic weak $L^2$ tails alone are insufficient for this proof.

## Tried on

- **ARGUED · Yang–Mills (2026-12-22), failed for raw plaquettes.** Area-preserving relabeling does not preserve plaquette incidence or nonabelian Bianchi constraints. A sparse expansion would first need independent envelope variables and a linear reward bound with uniform constants.
- **ARGUED · Strict convexity for general continuous passage laws (2026-12-22), untested.** The compression itself is distribution free. Check whether the linear chain estimate survives the new local resampling law.
