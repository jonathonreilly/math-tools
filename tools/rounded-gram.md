---
name: Finite records of a Gram matrix without a conditioning assumption
does: Compress rounded pair observations to three reference columns and scalars, then compare dependence of two records with that of the underlying SU(2) slices.
use_when: The data give vectors only up to a common orthogonal map, some directions may nearly vanish and a fixed error budget must survive many coordinates.
kind: comparison
field: Matrix approximation and lattice gauge theory, inspired by group theory
status: claimed
checked: CHECKED (Codex) by hand, including the rounding errors, orbit alignment, likelihood comparison and dyadic quantifiers. This is a proposed extension. The source paper does not state it. Lean verified selected constants including the six-step bound.
source: https://github.com/SalienceCassandra/palomar-dihedral-covers/blob/f54c76628698e21604709b420d220d5e8d77deaf/paper/DihedralCovers.pdf pp. 5–6, §§4–5 for the original dihedral question. New derivation here with orientation-decoder.md and CITED LANE cmtev-skeleton-r1.md, rows S1a and S12.
found: 2026-12-28
---

## Statement

ARGUED new application. For $M\ge1$ unit quaternions $H_i=(a_i,v_i)$, take integers $K\ge1$ and round **down** to multiples of $h=K^{-2}$ the singles $a_i$ and pair scalars $\operatorname{Re}(H_iH_j)$, $i\ne j$. There is a deterministic record of at most $4M$ such numbers and at most three reference indices. Equal records imply that for some $O\in\mathrm O(3)$
$$\max_i\left|(a_i,Ov_i)-(a'_i,v'_i)\right|\le32/K.$$
No lower bound on a singular value is required. Construction may inspect **all** pairs. The output has size $O(M\log(2K)+\log(2M))$ bits. It contains no triple trace.

ARGUED Wilson consequence. In the four-dimensional periodic SU(2) model use normalized Haar per link and $e^{-\beta(1-\operatorname{Re} U_p)}$ per geometric plaquette. Let $\beta\ge32$, $D\ge6\beta+5$ even. Double the axes of the $D$-cube in order. At each step, **before** doubling, look at two slices perpendicular to that axis separated by $D/2$. On each use the tree below and record its chord loops with $K=2^{30}D^4$. Write $\tau_j$ for total variation (supremum over events) between the joint record law and the product of its two marginals in that shorter rectangle. Define $\Phi=16\log Z(D)-\log Z(2D)$ at common $\beta$. Then
$$
\max_j\tau_j\le1/16000\ \Longrightarrow\ \Phi\le 60/7999<1/100,
\qquad \max_j\tau_j\le 3\sqrt{\Phi}.
$$
The reverse estimate loses a square root. With the propagation and calibration hypotheses below, existence of a passing physical scale is equivalent to existence of one passing these **finite** tests, allowing a change of scale.


## Why it works

**1. Select reference columns without inverting a noisy matrix.** CHECKED. Form $\widehat G_{ij}$ from the product of rounded singles minus the rounded pair, and $1-\widehat a_i^2$ on the diagonal. The error per entry from $G_{ij}=v_i\cdot v_j$ is at most $3h$. In a fixed order try subsets $P$ of $r\le3$ indices, including the empty set. Accept the first for which, for each $i$, some $c\in([-1,1]\cap K^{-1}\mathbb Z)^r$ has
$$\widehat G_{ii}-2c^\top\widehat G_{Pi}+c^\top\widehat G_{PP}c\le57h.$$
Store $P$, the singles and only pairs touching $P$. This finite test uses at most $3(1+r)^2h\le48h$ error in each squared residual.

A maximum-volume basis of the actual span works. Replacing one basis column by $v_i$ multiplies volume by the absolute value of its corresponding coefficient, so all coefficients are at most one in absolute value. Rounding them to the grid costs at most $3/K$ in Euclidean residual. Thus $9+48=57$ suffices. Rank zero uses no columns. For equal records the same witnesses $c_i$ work on both sides, and the true squared residuals are at most $105h$.

Let $B,B'$ be the two $3\times r$ reference matrices. With $A=(B^\top B)^{1/2},A'=(B'^\top B')^{1/2}$, the operator norm of $A^2-A'^2$ is at most $6rh$. For a unit eigenvector of $A-A'$ with eigenvalue $s$, its quadratic form against $A^2-A'^2$ equals $s$ times that against $A+A'$, of absolute value at least $s^2$ by positivity. Hence $\|A-A'\|_{\rm op}\le\sqrt{18h}$. Write $B=UA,B'=U'A'$ with isometries from $\mathbb R^r$ into $\mathbb R^3$, extending across any kernels. Choose $O$ taking $U$ to $U'$. For each column the two residuals, reference error and scalar error cost at most
$$2\sqrt{105h}+\sqrt{18h}\sqrt3+h\le32/K.$$

**2. Exclude the wrong orientation with a margin.** CHECKED using the separate hand derivation in [orientation-decoder](orientation-decoder.md), steps 1–3. On a spatial slice of periods $X,Y,Z\in\{D,2D\}$ take a tree of the plane $x=0$, attach all straight $x$ arms without wrapping, and mark the squares at $x=X-1$ with lower $y,z$ coordinates even. At each square replace the last arm edge at its upper left corner by the left side. Use positive chords closed along tree paths to a common root. There are $M=2XYZ+1$ chords and $m=YZ/4$ marks. With tree links set to one, let $S$ be the sum of the true marked defects $1-\operatorname{Re}(ABC)$, and $S'$ their sum after simultaneous chord inversion.

The input from that card is $\mathbb E\exp(2S-\sum_p D_p)\le(8/9)^m$, where $D_p=|\operatorname{Im} A\times\operatorname{Im} B|^2$ and $\sum_p D_p\le S+S'$. Indeed the first two square edges use separate sets of random arm links with conditional exponential cost $25/32$ per square, and the marked action tilt costs $(16/15)^2$ per square. Thus
$$\Pr(S'-S\le m/32)\le[e^{1/32}(8/9)]^m\le(15/16)^m=:\eta.$$
Use $e^{1/32}\le32/31$. Call the complement good. Equal records at two good points force the orthogonal match to be proper. Otherwise simultaneous inversion followed by a rotation matches the chords within $\delta=32/K$. Each marked product of three unit quaternions then changes by at most $3\delta$ from its reversed candidate, in both directions. The two positive margins would sum to at most $6m\delta<m/16$. A proper rotation is realized by conjugation, so the good parts of every record cell have gauge-orbit diameter at most $\delta$ in maximum chord distance.

**3. Bound the loss of total variation.** CHECKED. Write $\tau_*$ for total variation of the underlying joint **orbit** law from the product of its marginals, for one rectangle. Use reference Haar pushed to orbits. On the good part of a joint record cell, the joint density varies by a factor at most $e^L$, $L=12\beta M\delta$. The same holds for the product density. To see this, put both endpoint states in tree gauge, aligning each independently. In the integral over all other links a gauge transformation on either slice is a change of variables. Each changed chord affects six plaquettes at most, and the absolute change in a real part is bounded by the sum of changes in its unit factors. There are two endpoints. The marginal bound uses one endpoint twice. This compares the integrals at fixed endpoint values and needs no volume-dependent lower bound on the densities.

On each good portion replace each density by its average there, omitting null portions. Their combined half-$L^1$ change costs at most $e^L-1$. The half-sum of the absolute good-cell mass differences is at most $\tau_j$ plus half the combined bad masses. The bad portions themselves cost at most the same extra half. Each law has bad mass at most $2\eta$ by its endpoint marginals. Thus
$$\tau_j\le \tau_*\le\tau_j+4\eta+e^L-1<\tau_j+1/16000.$$
Here $M\le17D^3$, $\beta\le D/6$, $L\le1088/2^{30}<1/500000$, $e^L-1\le2L$, and $m\ge240$ gives $\eta\le2^{-20}$ by $(15/16)^{12}<1/2$.

**4. Relate dependence to the trace.** CHECKED. For the transfer step $R$ in the doubling direction, the opposite-slice orbit density is the pointwise square of the nonnegative symmetric kernel $q=R^{D/2}/\sqrt{Z_{\rm short}}$ by the two half cylinders. Here the positive projected step comes from integrating transverse gauge links between the square roots of the slice weights, as in the companion card. Write $\rho$ for either marginal density. The Hilbert–Schmidt norm of $q$ is one. The doubled ratio $P=Z_{\rm long}/Z_{\rm short}^2=\operatorname{Tr}(q^4)$ satisfies
$$1-\tau_*\le\langle\sqrt\rho,q\sqrt\rho\rangle\le\|q\|_{\rm op}\le P^{1/4}.$$
The first inequality integrates $\min(u,v)\le\sqrt{uv}$ for the two densities. In the other direction a unit nonnegative top eigenfunction $w$ exists by compactness and replacing a maximizer by its absolute value. Its eigenvalue $\lambda$ satisfies $\lambda^2\ge P$ by summing fourth powers. The joint law and $w^2\otimes w^2$ have affinity $\lambda$, hence total variation at most $\sqrt{1-\lambda^2}$ by factoring the density difference into the sum and difference of square roots and using Cauchy–Schwarz. Each marginal is at most this far from $w^2$. Triangle inequality gives $\tau_j\le\tau_*\le3\sqrt{1-P}$.

Now $\Phi=\sum_{j=1}^4 2^{4-j}(-\log P_j)$, with each term nonnegative. Thus $1-P_j\le\Phi$. If all record tests pass, $\tau_*\le1/8000$ on each rectangle. The displayed upper bound on $\Phi$ follows from $-\log(1-u)\le u/(1-u)$.


## Limits

ARGUED. The finite record still has exponentially many possible values in the slice volume. The event in total variation may depend jointly on both records. Control of each loop, or even every product of one bounded function on each side, need not bound this distance uniformly. No estimate of $\tau_j$ at weak coupling has been obtained. The step eliminating the second orientation would fail for real traces of U(1). The specific record uses SU(2).


## Tried on

- Yang–Mills (2026-12-28) — ARGUED conditional equivalence to the full-trace entrance on a calibrated family. Fix a witness and refinement. For cofinally many periods $P_{\rm box}$, take arbitrarily fine good meshes at each, $d=1/a\ge1$. Assume on these meshes eventually $32\le\beta\le C d$ with a common finite $C$. Use exactly the same $\beta$ on all compared tori. Ask for one fixed $r>0$ independent of period and mesh, with some $3\le D\le\min(rd,P_{\rm box}d)$ satisfying $\Phi\le1/100$ at each selected mesh. CITED propagation from LANE S12, $\Phi(2D)\le70\Phi(D)^2$ whenever $\Phi(D)\le1/100$ for $D\ge3$, is an explicit premise. Double at least six times and continue until $D'\ge6\beta+5$. Then $\Phi(D')\le(7/10)^{64}/70<1/(9\cdot16000^2)$, so every finite record test passes. Also $D'\le\max(64r,12C+10)d$, by minimality after six steps. Restrict to sufficiently large periods. Conversely the finite tests at an admissible even side already imply the desired seed there. This changes the allowed physical radius by a constant and preserves the order of limits. I have not checked the calibration or replayed S12 in Lean.
- Quick rejection (2026-12-28) — CHECKED criterion. Find any event of two finite records whose probabilities under true and independently paired slices differ by more than $1/16000$. This rejects the proposed sufficient test at that size. It need not reject the pressure bound there. Use the binary determinant in the companion card for a direct pressure obstruction.
