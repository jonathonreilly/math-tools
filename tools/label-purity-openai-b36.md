---
name: From single-label coincidences to the full doubled trace
does: Bound a periodic trace defect by individual label tests, an averaged two-label interaction and a resolution error.
use_when: A full boundary can be encoded by many cheap observations whose collective gain is unknown.
kind: decay-and-gaps
field: Transfer operators and probability
status: conditional
checked: CHECKED by reader the projection argument, slice encoding and negative control. Lean checks the rational summation and thresholds. The Wilson interaction bound is open.
source: §5 class-square accounting, idea only https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/The-weak-inhomogeneous-Duffin-Schaeffer-conjecture-September-25-2026/paper.pdf | https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/The-weak-inhomogeneous-Duffin-Schaeffer-conjecture-September-25-2026/build/sections/tables.tex#L451-L535 | §3 random deletion, idea only https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Squarefree-values-of-quartics-and-power-free-values-of-polynomials-September-24-2026/manuscript.pdf | https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Squarefree-values-of-quartics-and-power-free-values-of-polynomials-September-24-2026/build/sections/03-affine-counting.tex#L236-L348 | LIBRARY label-purity, [C242, §§3–5, 22 December UTC](https://github.com/nihilist-narwhal/yang-mills/blob/89789ccddce611f1d4f8fb92f65bbecbbb62f37c/codex/research/242-records.md) | LIBRARY line-holonomy, Statement 1
found: 2026-12-26
---

## Statement

CITED · This extends LIBRARY's label-purity, originally based on [C242 §§3–5](https://github.com/nihilist-narwhal/yang-mills/blob/89789ccddce611f1d4f8fb92f65bbecbbb62f37c/codex/research/242-records.md), with a different use of its refinement identity. The two manuscripts provide ideas for the accounting. Neither states this transfer test.

CHECKED · Let \(M\) be a real symmetric nonnegative Hilbert–Schmidt kernel on a standard probability space with reference \(dx\), \(K=M^2\) by composition, \(Z=\operatorname{Tr}K>0\). Take \(K(x,x)=\int M(x,y)^2dy\), ignoring zero rows. Put
\[
 P=\operatorname{Tr}(K^2)/Z^2,\quad h=-\log P,\quad
 \mu(dx)=K(x,x)dx/Z,\qquad \nu(dx\,dy)=K(x,y)^2dx\,dy/(PZ^2).
\]
Let \(F_x\) be the orthogonal projector onto the unit vector \(M(x,\cdot)/\sqrt{K(x,x)}\). For \(N\ge1\) finite-valued labels of \(x\), write \(\Pi_S F=E_\mu[F_x\mid\text{labels in }S]\), \(S\subseteq [N]\). The cells \(C\) below are those of that joint label with positive short-period mass. Set
\[
 H(S)=\sum_C\frac{\nu(C\times C)}{\mu(C)},\qquad
 \eta_S=E_\mu\|F_x-\Pi_S F\|_{\rm HS}^2 .
\]
Then \(P H(S)=1-\eta_S\), \(H(\varnothing)=1\), and \(H\) is increasing. In particular \(h\ge\log H(S)\).

CHECKED · For \(r=1,\ldots,N\) choose a uniform set \(S\) with \(r\) labels **remaining**, then a uniformly missing label \(i\). Put \(d_r=E[H(S+i)-H(S)]\). Suppose \(0\le a<1\) and \(e_r\ge0\), \(e_1=0\), obey
\[
 (r-1)(d_{r-1}-d_r)\le a d_r+e_r\quad(2\le r\le N).
 \tag{1}
\]
With \(\eta=\eta_{[N]}\),
\[
 \boxed{\displaystyle h\le\frac{N d_N+\sum_r e_r}{1-a}+\frac{\eta}{1-\eta}.}
 \tag{2}
\]
One may take positive parts of the violations **after** the signed average in (1). The first cost \(N d_N\) is the sum of all individual excesses over one.

## Why it works

CHECKED · The inner product of two projectors is \(K(x,y)^2/[K(x,x)K(y,y)]\). Integrating over independent starts drawn from the same cell gives \(P H(S)=\|\Pi_S F\|_2^2\), where the norm combines the short-period law and Hilbert–Schmidt norm. The squared increment of this conditional mean is exactly \(P\) times the gain in \(H\).

Draw two distinct, uniformly ordered missing indices \(i,j\). Deleting the last of them leaves a uniform history. Thus \(d_{r-1}-d_r\) is the signed mean of
\[
 H(S+i+j)-H(S+i)-H(S+j)+H(S).
\]
For a way to estimate it without subtracting large coincidences, put \(u_i=\Pi_{S+i} F-\Pi_S F\) and \(v=\Pi_{S+i+j}F-\Pi_S F\). The displayed difference times \(P\) is
\[
 \|v-u_i-u_j\|_2^2-2\langle u_i,u_j\rangle .
\]
Indeed \(\langle v,u_i\rangle=\|u_i\|^2\) and likewise for \(j\). This identifies the overlap that can pay for new joint information. There is no automatic sign.

Summing the left sides of (1) gives \(\sum_r d_r-Nd_N\), while the uniform exposure path gives \(\sum_r d_r=H([N])-1\). Use \(\log H\le H-1\) and \(-\log(1-\eta)\le\eta/(1-\eta)\). These calculations also apply with a common initial label by starting at its measured \(H\) and adding \(H(\text{initial})-1\) to (2).

CHECKED · **Short-period version.** If only the one-period law is available, take \(W(S)=\|\Pi_S F\|_2^2=P H(S)\) and replace \(d_r,e_r\) by the corresponding \(b_r,f_r\) for \(W\). The kernel of inner products is the squared affinity of the two conditional midpoint densities \(M(x,z)^2/K(x,x)\) and \(M(y,z)^2/K(y,y)\). No estimate of \(P\) is needed to compute a gain. Since \(W(\varnothing)=P\), (1) with these replacements gives
\[
 1-P=\eta+\sum b_r\ \le\ \eta+\frac{N b_N+\sum f_r}{1-a}.
\]
In particular \(a=1/2,\ \eta\le1/10001,\ N b_N\le1/8000,\ \sum f_r\le1/8000\) imply \(1-P\le3/5000\) and \(h\le3/4997\). The bound \(b_N=P d_N\le d_N\) transfers the individual-label estimate below.

For a fixed old history of positive mass and two missing labels let \(D_I\) be the conditional expectation of \(\|\Pi_{S\cup I} F-\Pi_S F\|^2_{\rm HS}\) for \(I=i,j,ij\). At \(a=1/2\) the minimal \(f_r\) is the positive part of the expectation of
\[
 L_r=(r-1)(D_{ij}-D_i-D_j)-(D_i+D_j)/4 .
\]
Here the history itself is drawn under the short law. Each \(D_I\) lies in \([0,1]\) by conditional orthogonality, so \(L_r\le r-1\). If the mean of \(L_r\) restricted to the good event (with its probability included) is at most \(c_r\ge0\), the remaining cost is at most \((r-1)\Pr(\text{bad history})\). See [predecessor moments](predecessor-moment.md) for a way to transfer these probabilities from coarser tests. The factor \(r-1\) matters.

## Limits

CHECKED · The control of (1) is a substantive extra condition. On \(N\ge2\) independent signs with uniform reference let \(s(x)\) be their product and \(M(x,y)=1+2^{-1/2}s(x)s(y)\). This strictly positive kernel is positive semidefinite of rank two. Then \(K=1+s(x)s(y)/2\) as a kernel, \(P=5/9\), and \(\mu\) is uniform. Every proper set of coordinates has \(H=1\) since the conditional mean of the product vanishes. All labels together have \(H=9/5,\eta=0\). Only \(d_1=4/5\) survives, forcing \(e_2\ge4/5\). A small collection of lower tests cannot prove an upper bound. This gives a fixed-rank version of the obstruction in LIBRARY's cycle-closure.

CHECKED · Directly evaluating every term can be exponentially expensive. The coincidence formula uses both laws and the short-period version needs conditional midpoint laws. The value of (1) would be an analytic bound on conditional responses. It is not a cheaper algorithm for computing \(Z\). An abelian group can also show cheap single labels. The joint estimate must use further structure.

## Tried on

- **Yang–Mills (2026-12-26) · CHECKED reduction, ARGUED open estimate.** Here is an explicit complete set of labels with vanishing total individual cost. Use a periodic SU(2) Wilson box, even time period \(D\ge4\), all spatial lengths \(D\) or \(2D\), \(V\) spatial vertices, \(E=3V\) spatial links. Take \(M=T^{D/2}\) for the gauge-projected symmetric transfer, with half weights for each spatial end. Then \(\mu\) is the short slice law and \(\nu\) the opposite-slice law on the double period, at identical coupling. Constants per plaquette cancel.

  **Encoding.** Choose one spatial axis and a spanning tree of the plane at coordinate zero. Extend by straight segments on every parallel line, omitting each closing link. Tree gauge leaves \(E-V+1\) chord variables \(C_e\), the rooted fundamental loops, up to common conjugation. Choose five different parallel lines, with full products transported to the root by plane paths. Use the first two products \(A,B\) to fix a frame for imaginary quaternions by Gram–Schmidt on \(\Im A,\Im B\), completed by the oriented cross product. The singular case has measure zero by absolute continuity relative to Haar. Use a fixed dummy label there. All quaternion coordinates in this frame are gauge invariant and are obtainable from scalar parts of words by the dot and cross product rules. No inverse angle estimate enters because the bins are applied **after** choosing coordinates.

  Call the last three rooted products \(L_1,L_2,L_3\). Record each as a separate label. For each chord choose deterministically a line among these three whose axial links the fundamental loop avoids. Such a loop uses at most two axial lines. Record \(L_{j(e)} C_e\) as one further label, in the same frame. Bin each of the four coordinates of every recorded quaternion into intervals of length at most \(w\). There are \(N=2V+4\) labels.

  **Single-label estimate.** CITED · Part 1 of LIBRARY's line-holonomy gives a conditional density relative to Haar between \(1-\delta\) and \(1+\delta\) for one straight product of length at least \(D\), even fixing all other links. With \(J=4+6\beta\) one can take
  \[
    \delta=((3\pi e/4)J^{3/2})^2(1-3/(2J))^{D-4}.
  \]
  CHECKED · No plaquette contains two axial links from that line. The remaining frame, transports and chosen chord are exterior data. Multiplication and the rotation into the frame preserve Haar. At the two opposite slices one may bound each line successively. Thus for each single label and cell of Haar bin mass \(b\), \(\mu(C)\ge(1-\delta)b\) and \(\nu(C\times C)\le(1+\delta)^2 b^2\). Sum over cells to obtain \(d_N\le5\delta\) for \(\delta\le1/4\). Therefore \(N d_N\to0\) if \(\beta=O(\log D)\).

  **Missing resolution.** In a common full cell two recorded quaternions differ by at most \(2w\) in Euclidean norm. Undo the product using \(L_{j(e)}^{-1}\) to bound all corresponding chords by \(4w\) in their respective canonical gauges. A link meets at most six plaquettes. Unitary multiplication is isometric, so the log of a half-slab weight changes by at most \(c=24\beta E w\) at fixed other end and interior. The same bound survives integration, and normalizing the row doubles it. Gauge projection allows choosing the endpoint gauges independently. The distance of two normalized rows is at most \(e^{2c}-1\). Half the squared distance of their projectors is one minus squared affinity, at most the squared row distance. Average within cells to get \(\eta\le(e^{2c}-1)^2\). Take \(12288\beta E w\le1\). Then \(2c\le1/256\), \(e^{2c}-1\le1/255\) by geometric summation and \(\eta\le1/10001\).

  **Open test.** For each of the four successive doublings take \(a=1/2\), \(5N\delta\le1/8000\), and require \(\sum e_r\le1/8000\). Then (2) gives \(h\le1/2000+1/10000\). The four weights \(8,4,2,1\) give at most \(9/1000\). A single violation \((r-1)(d_{r-1}-d_r)-d_r/2>1/8000\) kills this allocation. Test pairs that undo the same line product first, retaining their frequency in the average. The encoding deliberately puts almost all information into joint measurements. No bound on those interactions for Wilson theory is claimed.

  CHECKED · [Lean](../work/Checks.lean) and [output](../work/kernel-final.log) cover the rational recurrence, scalar implications and thresholds, and the rank-two numerical comparison. The projection, group, analytic and limit arguments are by hand. The recurrence proof over the reals is the same finite telescoping above.
- **Reconstruction on trees (2026-12-26) · ARGUED, untested.** For collective inference from weak leaves use the signed second differences of posterior squared norm. A parity constraint already defeats a test using only individual leaves.
