---
name: Joint plaquette tails with the exact one-face normalizer
does: Charge a changed coupling only on the marked faces, uniformly in both box size and coupling.
use_when: A plaquette tilt can be assigned to directions or a fractional cover of the marked set.
kind: concentration
field: Mathematical physics
status: claimed
checked: Codex rederived the comparison by a harmonic integral and checked the exact normalizers and fractional cover by hand.
source: https://hexagonmath.org/2612.06693v1 §5 averaging under a compensated tilt motivates the test only. Extends LIBRARY plaquette-moments.md and tilted-link-jets.md, Why it works. Earlier motivation from https://arxiv.org/pdf/2612.40498v1 Appendix D. Neither source paper claims the Wilson extension.
found: 2026-12-26
---

## Statement

CHECKED by hand here. This is a separate Wilson result. On any four-dimensional rectangular periodic lattice with integer lengths at least three use normalized Haar links in $SU(2)$ and density proportional to $\exp(-\beta\sum_p d_p)$ with $\beta>0$, $d_p=1-\tfrac12\operatorname{Re\,tr}U_p$ once per geometric face. If all faces in a deterministic set $B$ contain edges parallel to one common coordinate direction, write $c_b=\int_{SU(2)}e^{-b(1-\operatorname{Re\,tr}U/2)}dU$. Then for $0\le t_p\le1$,
$$
 \mathbb E_\beta\exp\!\left(\sum_{p\in B}t_p\beta d_p\right)
 \le \prod_{p\in B} \frac{c_{\beta(1-t_p)}}{c_\beta}
 \le \prod_{p\in B}(1-t_p)^{-3/2}.
$$
Only the second upper bound is infinite at $t_p=1$. This retains the normalizer discarded by the power estimate in the library. The first bound gives $\mathbb E d_p\le -c'_\beta/c_\beta$. In particular $\mathbb E\beta d_p\le3/2$, $\mathbb E(\beta d_p)^2\le16$ and
$\mathbb E\prod_{p\in B}d_p\le(6/\beta)^{|B|}$. No independence assumption. The first estimate improves the single-link input in [link-band](link-band.md).

## Why it works

**CHECKED · The power comes from the sphere.** Identify the group with the unit quaternions. On Haar $S^3$ put $K_b(x,y)=e^{-b(1-x\cdot y)}$. For $0<a\le b$ the integral operators satisfy
$$
 0\preceq K_a/c_a\preceq K_b/c_b,\qquad
 0\preceq a^{3/2}K_a\preceq b^{3/2}K_b .
$$
Here is a derivation. For a homogeneous harmonic polynomial $P_n$ of degree $n$ and a standard four-dimensional Gaussian $G$, completing the square gives $\mathbb E[P_n(G)e^{z x\cdot G}]=z^n P_n(x)e^{z^2/2}$ for $|x|=1$. Gaussian averaging acts by $\exp(\Delta/2)$ on polynomials, hence fixes harmonics. Separate the radial moment $\mathbb E|G|^{2n+2k}=2^{n+k}(n+k+1)!$ and compare powers of $z$. Thus the eigenvalue on $P_n$ is
$$
 e^{-b}\sum_{k\ge0}\frac{(b/2)^{n+2k}}{k!(n+k+1)!}
 = c_n e^{-b} b^n\int_{-1}^1 e^{bs}(1-s^2)^{n+1/2}\,ds
$$
with $c_n>0$ independent of $b$. For the equality, match the constant after removing $e^{-b}b^n$, then consecutive even coefficients have ratio $1/[4(k+1)(n+k+2)]$ by a beta integral. Multiplying by $b^{3/2}$ and setting $v=b(1-s)$ leaves
$$
 c_n\int_0^\infty e^{-v}v^{n+1/2}(2-v/b)_+^{n+1/2}\,dv ,
$$
increasing in $b$. CITED the orthogonal spherical harmonic decomposition of $L^2(S^3)$. As a check, for $n=0$ this is the ordinary radial Haar integral. Its positive finite limit shows why a smaller uniform exponent fails already on constants as $b/a$ grows.

**CHECKED · Stronger normalization.** Write $\lambda_n(b)$ for the eigenvalue above, $\lambda_0=c_b$. Differentiate the series to get $\lambda_{n+1}/\lambda_n=(\log(e^b b^{-n}\lambda_n))'$. The integral formula identifies the latter with the mean of $s$ under the density proportional to $e^{bs}(1-s^2)^{n+1/2}$. Its derivative is a variance. Multiply these increasing nonnegative ratios to get the first order comparison, including $a=0$ by continuity. Constants attain equality in this normalized comparison. The harmonic integral proof of the power bound is independent of this ratio argument.

**CHECKED · Keep the same torus.** Use the common direction as time, with length $L$. A slice consists of spatial links, with weight $V$ the product over spatial faces. Without the crossing links each step uses a tensor product of $K_\beta$, one per spatial edge. Inserting and integrating the crossing links gauge-rotates one slice by independent Haar matrices at its vertices. This applies an orthogonal projection $P$ commuting with every such tensor product, since each factor is invariant under simultaneous left and right translations of its two arguments. The ordinary step is $T=V^{1/2}(\bigotimes K_\beta)P V^{1/2}$.

In step $j$ replace each marked factor by $c_\beta K_{\beta(1-t_p)}/c_{\beta(1-t_p)}$. Positivity, tensor product order, the commuting projection and congruence give $0\preceq T_j\preceq T$. These are Hilbert–Schmidt by compactness. Gluing and CITED Schatten Hölder give
$$
 Z_\beta\prod_{p\in B}\frac{c_\beta}{c_{\beta(1-t_p)}}\ \mathbb E_\beta e^{\sum t_p\beta d_p}
 =\operatorname{Tr}(T_1\cdots T_L)
 \le\prod_j(\operatorname{Tr} T_j^L)^{1/L}
 \le\operatorname{Tr}T^L=Z_\beta .
$$
The last step compares ordered eigenvalues. No operator product monotonicity is used. Differentiate at zero for the mean. At $t=1/2$ use $x^2\le8(e^{x/2}-1)$, $x\le2e^{x/2}$ for $x\ge0$, and $2^{3/2}<3$.

**CHECKED · Arbitrary faces.** Pick directions with probabilities $w_i>0$ summing to one on the chosen directions. For each face put $s_p=\sum_{i\parallel p}w_i$, summing over its two edge directions with absent weights zero. For $0\le t_p\le s_p$, ignore zero tilts. Use Hölder with exponents $1/w_i$ on the direction tests at tilts $t_p/s_p$ for the faces containing direction $i$. The resulting bound is
$$
 \prod_p (c_{\beta(1-t_p/s_p)}/c_\beta)^{s_p}
 \le\prod_p (1-t_p/s_p)^{-3s_p/2}.
$$
Uniform weights give $s_p=1/2$. In particular for integers $r_p\ge1$,
$\mathbb E\prod d_p^{r_p}\le\prod 2^{3/4}(4r_p/(e\beta))^{r_p}$ by maximizing $x^{r_p}e^{-x/4}$. For just three cyclic pairs of directions use equal weights on those three to get $s_p=2/3$.

## Limits

Operator order is essential. The scaled kernels do not obey that order pointwise at antipodes for large $b$. Pins and arbitrary inhomogeneous starting laws lose the common comparison step. A Laplace comparison alone does not order all Taylor coefficients.

## Tried on

- Yang–Mills mass gap (2026-12-26) — CHECKED on the actual periodic law. The bounds apply to all four rectangles, including odd lengths. They control local errors in [rotated-staples](rotated-staples.md). Reject any proposed use that pays a fixed power of $1/\beta$ independently at every site of an exponentially growing slice without an additional cancellation. This estimate does not control long-range dependence. The joint exponential bound pays for every prescribed subset of opposite hemispheres in [link-band](link-band.md).
- Large connected defects (2026-12-26) — CHECKED recovery of the prior library test. On a side-$D$ cube, a face has at most 20 neighbours sharing an edge. Each connected set of $m$ faces admits a spanning tree walk of length $2m-2$, hence at most $6D^4\,400^{m-1}$ possibilities. Mean $\beta d_p\ge32$ costs at most $(2^{3/4}e^{-8})^m$ per set. Since $400\cdot 2^{3/4} e^{-8}<1/4$, summing from $\lceil8\log D/\log 4\rceil$ gives probability at most $8D^{-4}$. Deleting this event at both sizes increases the upper bound for the full defect over the restricted defect by at most $128/(D^4-8)$, using $-\log(1-u)\le u/(1-u)$.
- Weak-coupling lattice gauge theory (2026-12-26) — ARGUED. For another compact matrix group first test the scaled Fourier coefficients on each irreducible representation. Even the circle has a constant-mode obstruction to the intrinsic exponent $1/2$. Its rescaled constant is proportional to $\int_0^{2b}e^{-v}v^{-1/2}(2-v/b)^{-1/2}dv$, approaching its limit from above. On $[0,b]$ the extra factor relative to its limit exceeds $1+v/(4b)$, which beats the omitted exponential tail.
