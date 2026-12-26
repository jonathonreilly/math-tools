---
name: Controlled transfer through large finite fibers
does: Lift base operators by arbitrary controlled transports and compress to fiber constants to recover a homomorphism.
use_when: Neighboring fibers can exchange constants locally even though a uniform choice of representative fails.
kind: local-to-global
field: Operator algebras
status: proved
checked: Codex checked the sandwich error and the separate finite-support and fixed-propagation steps in the maximal norm.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/A-counterexample-to-the-coarse-Novikov-conjecture-September-23-2026/paper.pdf §5, transfer criterion and child maps | https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Failure-of-rational-injectivity-for-maximal-coarse-assembly-October-5-2026/paper.pdf §§4.1 and 5, transport defect and splitting
found: 2026-12-26
---

## Statement

PROVED. Use countable uniformly discrete bounded-geometry spaces B and $Y=\coprod_{u\in B} F_u$ with nonempty finite fibers. The algebraic Roe algebra on $\ell^2\otimes H$, H separable infinite dimensional, uses bounded finite-propagation matrices with compact H entries. Propagation bounds the distance of nonzero entries. Write $\xi_u$ for the normalized constant on $F_u$, $V(\delta_u\otimes h)=\xi_u\otimes h$, $P=\bigoplus|\xi_u\rangle\langle\xi_u|$ before amplification.

1. Suppose scalar contractions $P_n\to P$ in operator norm have propagation $d_n<\infty$. At base distance ≤ R suppose contractions $O_{uv}:\ell^2(F_v)\to\ell^2(F_u)$ carry $\xi_v$ to $\xi_u$ with propagation ≤ $s_R<\infty$. Then $T\mapsto VTV^*$ maps the reduced Roe algebra into the reduced Roe algebra. For T of propagation R put $L(T)_{uv}=O_{uv}\otimes T_{uv}$, $b_R=\sup_u|B_R(u)|$. Omitting identity amplifications,
$$
 \|P_nL(T)P_n-VTV^*\|\le2(2b_R-1)\|T\|\|P_n-P\|,
 \quad \mathrm{prop}\le 2d_n+s_R
$$
where propagation refers to the approximant.
2. For the maximal (universal) version additionally assume the projection $f:Y\to B$ is coarse, a fixed finitely generated property (T) group acts transitively within each fiber by permutations of uniformly bounded displacement per generator, and the O's intertwine the actions with $O_{vu}=O_{uv}^*$. Require every defect $L(T)L(T')-L(TT')$ to have finite vertex support for algebraic inputs. Then $\Phi(T)=P_{\max}L(T)$ extends to the maximal Roe algebras and $f_*\Phi_*=\mathrm{id}$ on K-theory. Here $P_{\max}$ is the invariant projection in the multiplier algebra.

## Why it works

CHECKED. Split the bipartite support greedily into ≤ $2b_R-1$ matchings. Within one, disjoint sources and targets give norm ≤ $\|T\|$. Compressing each block gives exactly $|\xi_u\rangle\langle\xi_v|\otimes T_{uv}$. Changing the two contractions in turn gives the error. Finite sums of compact entries give local compactness even though $P\otimes1$ generally lacks it.

CITED. Property (T) with Kazhdan constant $\kappa$ for a finite symmetric S gives maximal-norm convergence of powers of $(1+|S|^{-1}\sum_{s\in S}s)/2$ with error ≤ $(1-\kappa^2/(4|S|))^n$. CHECKED. These approximants preserve each fiber, so their products with the defect live on a common finite set where the concrete and universal norms agree. Their concrete limit vanishes since the lift acts exactly on constants. Thus the compressed product is exact. After pushing down by a covering isometry J over f, propagation stays ≤ R, and the concrete limit is conjugation by JV over the identity. For fixed propagation the same matching bound controls the maximal norm because each matching has diagonal adjoint square. CITED. Coverings over the identity act trivially on K-theory.

## Limits

The manuscript realizes the defect hypothesis by flat horizontal permutations on sufficiently large tori. It is extra. Reduced convergence by itself cannot be promoted with a growing propagation bound. I did not reprove property (T) or coarse functoriality.

## Tried on

- ARGUED · Yang–Mills (2026-12-26) · Failed as a direct route to the pressure. An operator error $\epsilon$ on N orthogonal modes can cost $N\epsilon$ in trace, attained by $\epsilon I_N$. Gauge averaging controls redundant directions and leaves the invariant excitations. A usable version would need a summable, cutoff-uniform error on the physical trace.
