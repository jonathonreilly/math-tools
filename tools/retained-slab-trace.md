---
name: Recovering a transfer trace from incomplete slabs
does: Bound the loss in an excited trace after omitting independent columns of spatial links.
use_when: Hidden time chains contract in both directions and the full shorter trace is bounded.
kind: decay-and-gaps
field: Lattice gauge theory and probability
status: conditional
checked: Codex hand derivation. Lean checked the cross-ratio inequality and finite spectral loss estimate. Small covariance remains open.
source: https://doi.org/10.5281/zenodo.25655678 §§3–4, pp. 5–9 motivate the question. The geometry and estimate below are separate work.
found: 2026-12-26
---

## Statement

ARGUED, conditional application. On a finite periodic spatial lattice in three dimensions with sides at least four and infinite time, take a stationary, time-reversible, gauge-invariant $SU(2)$ Wilson law with Haar reference, plaquette weights proportional to $e^{\beta\Re\operatorname{tr}(U)/2}$, $\beta>0$, and the finite-set Gibbs condition. Use the vacuum path law. Assume the time-zero gauge-invariant $L^2$ space is the physical space, the normalized one-step transfer $0\le T\le I$ is self-adjoint with $T1=1$, and time correlations use its powers. On the centered space require $\operatorname{Tr}T^{m/2}<\infty$ for an even integer $m\ge2$.

Take a slab $[0,2l+1]$, $l\ge1$. Retain all its time links and all spatial links except copies, on **every** slice, of a set of $k\ge1$ spatial edges. No spatial plaquette may contain two of these edges. Let $B$ take a centered gauge-invariant retained observation to its physical class, as a contraction from path $L^2$. Require $B^*f=E[f_0\mid\text{retained slab}]$ for spatial states, and $B^*T^h B$ to represent covariances between the reflected slab and the same observation space translated by $h$ steps. These are the usual site-reflection identities, taken here as hypotheses.

Let $H_m=\|B^*T^{m/2}B\|_{\rm HS}^2$. Equivalently, take the two **gauge-orbit** records on those slabs and integrate the square of their joint density relative to the product of their marginal laws, after subtracting one from that density. The equivalence follows by expanding in marginal orthonormal bases with constant first vector. All traces below are on the centered space. Set
$$q=\tanh\beta,\qquad \eta=4k\beta q^l,\qquad
 C=\left(\sqrt{2l}+\frac{e^\eta}{\sqrt{1-q}}\right)^2.$$
Then
$$
0\le \operatorname{Tr}T^m-H_m
 \le 2C\operatorname{Tr}((I-T)T^m)
 \le \frac{2C}{m/2+1}\operatorname{Tr}T^{m/2}.
$$
There is no multiplicative factor counting the hidden columns in the conditional correlation bound. Their count enters through $\eta$.

## Why it works

**ARGUED · Conditional chains.** Condition on every link except the $k(2l+2)$ hidden ones. Call this information $\mathcal F$. The conditional density splits by column. Spatial plaquettes give single-site factors, temporal ones give nearest-neighbor factors $w(u,v)\in[e^{-\beta},e^\beta]$ after dropping constants. Time links in a plaquette are fixed. At the middle pair of slices each column therefore has joint density proportional to $a(u)w(u,v)b(v)$ with positive integrable fields.

For either conditional transition, the likelihood ratio between two rows varies by a factor at most $e^{4\beta}$. For every event their probabilities $x,y$ satisfy $x(1-y)\le r^2 y(1-x)$ by integrating over the event and its complement, $r=e^{2\beta}$. Hence $(r+1)(x-y)\le r-1$, and the reversed inequality follows by exchanging rows. **CHECKED in Lean** [Slab.cross_ratio](../work/CrossRatio.lean) proves this scalar implication in an ordered ring, with [kernel log](../work/cross.log). The row variation in total variation distance is at most $q$.

**ARGUED · Tensorization.** A transition and its reverse each contract the oscillation of bounded real functions by $q$. The corresponding conditional expectation $K$ between marginal $L^2$ spaces has bounded density kernel relative to the product marginals, by the bounds on $w$. Thus $K^*K$ is compact and each nonzero eigenvalue has a bounded eigenfunction. On nonconstant real eigenfunctions the oscillation test gives eigenvalue at most $q^2$. Complexification preserves the norm. Splitting each marginal into constants and its orthogonal complement, the product transition has norm at most $q$ on the whole centered space, since every nonconstant tensor summand pays at least one factor.

For a centered spatial unit vector $f$ write $d=1-\langle f,Tf\rangle$, $V_i=\operatorname{Var}(f_i\mid\mathcal F)$. The conditional mean difference contributes a nonnegative square. The conditional covariance in absolute value is at most $q\sqrt{V_l V_{l+1}}$. Consequently
$$2d=E|f_l-f_{l+1}|^2\ge(1-q)E(V_l+V_{l+1}).$$
Reflection around the middle of the slab interchanges the two conditional variances in law. Thus $EV_l\le d/(1-q)$.

**ARGUED · Remove the exterior.** Form a reference law for the hidden columns using only plaquettes inside the slab. At either end of one column the extra boundary weight from the exterior has log oscillation at most $2\beta$. Propagating a message through one time edge contracts the oscillation of a log ratio by $q$. Indeed interpolate between two messages by $b(a/b)^t$, $0\le t\le1$. The derivative of the log of its integral against $w(u,v)$ is a row expectation of $\log(a/b)$. Comparison at two values of $v$ uses exactly the row estimate above. Integrate in $t$. Common one-site factors cancel in the ratio.

At slice $l$ the two boundary contributions travel $l$ and $l+1$ edges. Summing their bounds over columns gives log oscillation at most $\eta$. Normalization puts the conditional middle-slice law $\mu$ between $e^{-\eta}\pi$ and $e^\eta\pi$, where $\pi$ is the reference middle law for the same retained record. For $g=\pi f_l$, computed by integrating just the missing middle variables with that law,
$$
 E[|f_l-g|^2\mid\mathcal F]\le e^\eta\operatorname{Var}_\pi f_l
 \le e^{2\eta}V_l.
$$
The second inequality follows by minimizing over constants. The integral is a gauge-invariant retained observation by Haar invariance. Approximate first with bounded functions or use the comparison for square integrability. Subtracting the overall mean only improves the error for a centered target.

**ARGUED · Sum every mode.** By positivity, $E|f_0-f_l|^2=2\langle f,(I-T^l)f\rangle\le2ld$. Projecting $f_0$ onto the retained record minimizes mean-square error. The triangle inequality therefore yields
$$1-\|B^* f\|^2\le C d,\qquad 0\le Y=I-BB^*\le C(I-T).$$
For $A=T^{m/2}$ the loss is $2\operatorname{Tr}(A^2Y)-\operatorname{Tr}(AYAY)$. The subtracted term is $\|Y^{1/2}AY^{1/2}\|_{\rm HS}^2$. The loss is nonnegative by contractivity.

**CHECKED · Finite spectral inequality.** Put $n=m/2$. For eigenpairs $(t_i,f_i)$ of $T$ with an orthonormal eigenbasis and $x_i=\|B^*f_i\|^2$, the hand identification
$$H_m=\sum_{i,j}t_i^nt_j^n|\langle B^*f_i,B^*f_j\rangle|^2\ge\sum_i t_i^{2n}x_i^2$$
follows by expanding the Hilbert–Schmidt square of a sum of rank-one operators. [Slab.trace_loss](../work/TraceLoss.lean) proves for any finite list of $(t_i,x_i)$ with $t_i\ge0$, $C\ge0$, $1-x_i\le C(1-t_i)$ and any $H$ dominating the diagonal sum that
$$(n+1)\left(\sum_i t_i^{2n}-H\right)\le2C\sum_i t_i^n.$$
It uses $1-x_i^2\le 2(1-x_i)$ and $(n+1)(1-t)t^n+t^{n+1}\le1$. [Kernel log](../work/trace.log). ARGUED, apply with $H=H_m$ on increasing finite sets and use trace summability. Only the scalar and finite-list steps were formalized.

## Limits

ARGUED. This does not cover deletion of entire stars or deletion of time links. Sharing a spatial plaquette destroys the product argument. A bound on just the largest observed covariance misses multiplicities. The norm is for the stationary infinite-time law on a finite spatial section. A periodic slab from a finite temperature trace cannot simply be substituted. The argument also works with analogous bounded interactions in a compact abelian theory.

## Tried on

- Yang–Mills mass gap (2026-12-26) — ARGUED, open. Omit the first-direction edges at even transverse parity on an even torus, one sixth of the spatial links. Take $l=\lceil\log(\max(e,4k\beta))/(1-q)\rceil$. The loss tends to zero if $e^{2\beta}(1+\log^+(k\beta))=o(m)$ and the shorter trace stays bounded. [The box test](../work/yang-mills.md) gives the four shapes and sufficient thresholds. A single normalized observed covariance already contributes its square. Check a winding loop and a centered plaquette sum before seeking a small upper bound. The observation estimate alone cannot distinguish a photon.
- Slow modes of reversible Gibbs chains (2026-12-26) — ARGUED. On the spectral subspace $T\ge1-u$ the same proof gives $\|B^*f\|^2\ge(1-Cu)\|f\|^2$. It is useful only for $Cu<1$.
- Two hidden spins (2026-12-26) — CHECKED by [exact enumeration](../work/check_slab.py). Two independent stationary binary chains stay put with probability $3/4$ and independently report the correct spin with probability $4/5$. Retain six reports per chain. With $z=E|E[\sigma_0\mid\text{six reports}]|^2$ for one end spin $\sigma_0=\pm1$, the two-chain covariance sum should be $(1+2^{-m}z^2)^2-1$. Direct joint probabilities agree at $m=8,16$. At $m=8$ the observed sum is about $0.00127$ versus the full $0.00783$. The [coarse upper bound](../work/slab-model.log) is uninformative there. This checks normalization and lost weight in a small model only.
