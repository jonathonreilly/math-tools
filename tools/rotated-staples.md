---
name: Overlap threshold for local commutator rotations
does: Price rotations of conditional spherical fields and locate the number of plaquette commutators that destroy Wilson overlap.
use_when: An exterior-dependent change of variables preserves the length of each tilt and has no Jacobian cost.
kind: comparison
field: Mathematical physics
status: claimed
checked: Codex derived the affinity bounds and threshold by hand, using the single-link argument in LIBRARY commutator-tail.md. Only the indicated algebra is formalized.
source: https://hexagonmath.org/2612.06693v1 §5 motivates the compensated tilt, with https://hexagonmath.org/2612.06694v1 §3 for affinity. Separate derivation below. Neither paper claims this result.
found: 2026-12-26
---

## Statement

CHECKED by hand here. On a rectangular periodic four-dimensional $SU(2)$ Wilson lattice with lengths at least three use normalized Haar links and weight $\exp[-\beta\sum_p d_p]$, $d_p=1-\operatorname{Re\,tr}(U_p)/2$ per geometric face. Select a deterministic set of $k\ge1$ positive links, no two on one plaquette. At the tail of each such $e$ choose two distinct geometric elementary plaquettes, based there in fixed orientations, using **none** of the selected links. Let their holonomies be $B_e,C_e$. Make the simultaneous change
$$
 U_e\mapsto [B_e,C_e]U_e,\qquad [B,C]=BCB^{-1}C^{-1}
$$
only on these links. It is gauge covariant. For Wilson probability $\mu$, its pushforward $\nu$ and Hellinger affinity $A=\int\sqrt{d\mu\,d\nu}$, at $\beta\ge24$,
$$
 e^{-384k/\beta}\ \le A\ \le
 1-\tfrac12(1-e^{-3k/(2048\beta)}).
$$
Also if $n$ selected pairs have mutually edge-disjoint plaquette supports,
$$
 A\le 2^{-n}+e^{-n}+e^{-3n/(8192\beta)} .
$$
One can always take $n\ge k/2500$. Thus as $\beta\to\infty$ the loss $1-A$ is of order $\min(1,k/\beta)$, and $A\to0$ if $k/\beta\to\infty$. The law includes the exterior.

## Why it works

**CHECKED · Exact cost on a sphere.** Conditional on unselected links, the selected quaternions are independent with densities $e^{h\cdot u-H(|h|)}$ on Haar $S^3$. Here $h$ is $\beta$ times the sum of the six three-link detours oriented as the link, $H(r)=\log\int e^{ru_0}d\sigma(u)$, $r=|h|\le6\beta$. This follows by writing each incident normalized trace as a dot product. The change preserves the exterior and rotates $h$ to $h'=[B,C]h$. For **any** such exterior-dependent length-preserving field rotation put $s=|h+h'|/2$. The one-factor negative log affinity is $L=H(r)-H(s)$. Then
$$
 w=\frac{H'(r)}{8r}|h-h'|^2\le L\le 2w,\qquad
 A=\mathbb E_{\rm ext}\exp(-\sum_e L_e).
$$
At zero use the continuous quotient $1/4$. Indeed $H'(r)/r$ is decreasing. Expand $e^{H(r)}=\sum_{j\ge0}(r^2/4)^j/(j!(j+1)!)$ by the Haar moments. The quotient is the weighted average of $1/(4+2j)$ with these summands as weights. Differentiation in $\log r$ gives twice the nonpositive covariance with $j$. Integrate $H'(t)\ge tH'(r)/r$ from $s$ to $r$ and use $r^2-s^2=|h-h'|^2/4$. For the upper bound integrate $H'(t)\le H'(r)$ by convexity. This also gives a sharp centered log moment bound $H(|h+v|)-H(r)-H'(r)h\cdot v/r\le H'(r)|v|^2/(2r)$ by concavity in squared radius. It is an equality for every $v=h'-h$.

**CHECKED · Upper bound on loss.** For $D_e=|\operatorname{Im} B_e\times\operatorname{Im} C_e|^2$, the commutator has real part $1-2D_e$ since $BC-CB$ is twice the cross product and has norm $|[B,C]-1|$. Thus $w_e=rH'(r)D_e/2\le12\beta d_B d_C$. Here $|\operatorname{Im}B|^2\le2d_B$. Cauchy and the [second moment](plaquette-moments.md) give $\mathbb E L_e\le384/\beta$. Apply Jensen to the exponential.

**CHECKED · The lower tail of the cross product.** The following version needs just one fresh edge in each plaquette. Conditional on all other links, either holonomy is a rotated spherical tilt of strength $\kappa\le6\beta$ when its chosen edge lies outside the other face. For a fixed imaginary unit vector $v$ the squared transverse coordinate $z=|\operatorname{Im}U\times v|^2$ then obeys
$$
 \Pr(z\le u)\le(1+3\beta)u \qquad(u\ge0).
$$
Here is the single-edge argument from LIBRARY commutator-tail.md. Under Haar, splitting into two orthogonal planes makes $z$ uniform, with two independent uniform angles. Write $a$ for the squared transverse fraction of the tilt direction. Integrating both angular exponential series weights $z$ by the sum over $j,l\ge0$ of $(\kappa^2/4)^{j+l}(az)^j((1-a)(1-z))^l/(j!l!)^2$. Integrating each term gives a mixture with total index $N=j+l$ of weights proportional to $(\kappa^2/4)^N/(N!(N+1)!)$. The conditional beta law with parameters $j+1,l+1$ is the $(j+1)$st smallest of $N+1$ uniform draws. Its lower tail is at most $(N+1)u$. The series gives $\mathbb E[N(N+1)]=\kappa^2/4$.

For a second check on the inverse moment, average the axis $v$ uniformly on $S^2$. Given $y=|\operatorname{Im}U|^2\ge u>0$ the chance is $1-\sqrt{1-u/y}\ge u/(2y)$. Let $u\downarrow0$ to get $\mathbb E(1/y)\le2(1+3\beta)$, since the law has no pole atoms. Condition first on all but a private edge of $B$, taking $v$ along $\operatorname{Im}C$, then average using a private edge of $C$. This proves
$$
 \Pr(D_e\le u)\le2(1+3\beta)^2u .
$$
It still holds multiplied on both sides by the indicator of any event avoiding the two private edges, with probability of that event on the right. This means the bound can be iterated across disjoint pairs.

**CHECKED · Accumulation.** A small cross product $D_e\le1/(512\beta^2)$ costs probability at most $1/16$. A small field $r<3\beta$ requires $\sum_{p\ni e}d_p>3$ by the dot product, hence costs at most $3/\beta$ by the first moment. Else $H'(r)\ge1-3/(2r)\ge1/2$ by monotonicity of the rescaled constant eigenvalue in [plaquette-moments](plaquette-moments.md). Therefore $w_e\ge3/(2048\beta)$ with probability at least $1/2$. Convexity gives $\exp(-\sum w_e)\le k^{-1}\sum_e e^{-kw_e}$. This proves the first upper bound.

For $n$ disjoint pairs, the chance that at least half have small cross product is at most $2^n(1/16)^{n/2}=2^{-n}$. If at least a quarter have small fields the $6n$ distinct incident faces have total deficit above $3n/4$. The general-set Laplace bound at $t=1/4$ gives probability at most $e^{-3\beta n/16}2^{9n/2}\le e^{-n}$ for $\beta\ge24$. Otherwise more than $n/4$ terms pay the displayed positive cost. Finally a pair uses vertices at coordinate distance at most one from its base. Conflicting bases therefore lie in a periodic cube with at most $5^4$ vertices, each with at most four selected tails. Greedy selection gives the claimed packing.

## Limits

The estimates use fixed choices of distinct faces. Equal holonomies commute. Adaptive selection can bias the small-ball step. Marginalizing hidden variables can increase affinity, so the upper bound does not exclude high overlap after averaging. In $U(1)$ every commutator is the identity and $A=1$. The spherical part alone supplies no nonabelian gain. The proofs of the integrals and field disintegration are by hand.

## Tried on

- Yang–Mills mass gap (2026-12-26) — CHECKED, worked for sparse costs and failed for a direct comparison on a dense slice. For example select parallel links at separated transverse sites and use two transverse plaquettes based at each tail. At a positive density in a three-dimensional slice with $D^3/\beta\to\infty$ the full overlap vanishes. Test a proposed lift by counting its affected links and checking that the change really has this commutator form. This law is not the law from changing the torus period. An integrated boundary comparison is still needed.
