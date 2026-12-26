---
name: Charge a small staple sum to the other faces of twelve cubes
does: Turn cancellation of six short transports into a volume-uniform exponential upper bound for a rare Wilson event.
use_when: A conditional estimate loses its sign only if the vector sum of the surrounding staples is small.
kind: concentration
field: Lattice gauge theory and geometric inequalities
status: claimed
checked: Codex derived the cube count, spherical comparison and replication argument by hand. The incidence audit and integer identities are in ../work/Cubes.lean.
source: Independent extension of tilted-sphere-gap.md, motivated by https://arxiv.org/pdf/2612.41220v1, §5, pp. 25–28. No lattice assertion in that paper.
found: 2026-12-26
---

## Statement

CHECKED by hand. Use periodic four-dimensional SU(2) Wilson measure, Haar probability per link, density proportional to \(\exp(-\beta\sum_p e_p)\), \(e_p=1-\tfrac12\Re\operatorname{tr}U_p\) once per geometric plaquette. Let \(\beta\ge1\), lengths \(D_j\ge8\) with \(j=0\) along a given link, \(V=\prod_j D_j\). Let \(q_i\) be the six three-step detours between its endpoints, oriented the same way, identified with unit quaternions. Write \(s=|\sum_i q_i|\). Define
\[
 F(z)=\sqrt{(1+\sqrt{(1+z)/2})/2},\quad
 C=6+48(1-\cos(\pi/8)),\quad w=(3,4,4,4),\quad
 n_j=2^{\lfloor\log_2(D_j/w_j)\rfloor},\quad N=\prod_j n_j .
\]
For \(0\le u\le\sqrt{24}\),
\[
 \Pr(s\le u)\le
 \exp\!\left[-\beta\{6-u+48(1-F(u^2/24))\}
 +\frac VN\{6+4\log(3\pi^3/8)+6\log(8\beta)\}\right].
\]
In particular for fixed \(L>0\), the chance that \(\beta s\le L\) is at most \(\exp[-C\beta+O_L(\log\beta)]\), uniformly in the lengths. Here \(C\) is about 9.65. The loss from the partition function is large at moderate coupling.

## Why it works

CHECKED local geometry. The six incident faces cost at least \(6-s\) since their normalized traces are dot products with the common link. Of the fifteen unordered pairs of detours, three are opposite pairs. For the twelve perpendicular pairs,
\[
 \sum_{i\perp j,\ i<j}q_i\cdot q_j
 \le (s^2-6)/2+3=s^2/2.
\]
Each such pair bounds a loop on a unit cube. The other four faces fill that loop. Explicitly deform the detour along \(i,0,-i\) to one along \(i,j,0,-j,-i\), interchange the first two steps and then the last two, and collapse the middle three to \(0\). Each of the four moves costs the round angle of one other face because translation, inversion and conjugation preserve the metric. Those faces comprise the two end squares and the two parallel squares displaced from the central link. All 48 are distinct as the signed perpendicular pair varies.

If \(\theta=\arccos(q_i\cdot q_j)\), the four angles sum to at least \(\theta\). Reduce angles until the sum equals \(\theta\le\pi\). Replacing two by their average increases the cosine sum, by the cosine addition formula since their sum is at most \(\pi\). Equalization therefore gives a cost at least \(4(1-\cos(\theta/4))\). The quarter-angle cosine is \(F(q_i\cdot q_j)\), increasing and concave by the nested square roots. Jensen over the twelve pairs gives the stated cost together with \(6-s\). A simpler independent bound follows from the chord triangle inequality and Cauchy. The four-face cost is at least \((1-q_i\cdot q_j)/4\), giving \(9-s-s^2/8\) in total.

CHECKED replication on a single torus. Put the patch strictly inside a block of widths \(w\), the central link from coordinate 1 to 2 along direction zero and at coordinate 2 in the other directions. Slice along coordinate \(j\), using the links within each slice as the state with Haar probability reference. The one-step kernel \(T\) integrates the crossing links and splits the internal slice actions equally between its two ends. It is symmetric and positive semidefinite. Indeed with crossing variables set to identity the cross factor is a product of positive kernels \(e^{-\beta}e^{\beta x\cdot y}\) on quaternions, by the tensor-power series. Integrating the crossing links applies the vertex gauge average to one endpoint. This orthogonal projection commutes with the product kernel by simultaneous gauge invariance. Multiplying on both sides by the same square root of the internal Boltzmann weight preserves positivity.

Write \(D_j=2m+\epsilon,\ \epsilon\in\{0,1\}\). Translate the marked block to start at slice zero and fit within the first \(m\) steps. Let \(K\) integrate these steps with the mark and let \(E=T^\epsilon\) with \(T^0=I\). Put \(Z=\operatorname{Tr} T^{D_j}\). Cauchy applied to \(K E^{1/2}\) and \(T^m E^{1/2}\) gives
\[
 \left(\frac{\operatorname{Tr}(K E T^m)}{Z}\right)^2
 \le \frac{\operatorname{Tr}(K E K^*)}{Z}.
\]
This new probability imposes the original and reversed marks, joined at slice zero. The possible extra step is at the far end. Reversal inverts crossing links, preserving the action and Haar. The two blocks are contiguous across zero. Translate the union and repeat while twice its width fits. This gives \(n_j\) copies. Marks already present in other directions are carried together. After four directions the original probability raised to \(N\) is at most the probability of all \(N\) reflected marks in the **same box**. Their charged faces are disjoint. For the local cost \(B=6-u+48(1-F(u^2/24))\), the latter probability is at most \(e^{-N\beta B}/Z\) by Haar normalization.

If every link lies within angle \(r=(8\beta)^{-1/2}\) of identity then \(e_p\le8r^2=1/\beta\). Each link has Haar mass at least \(8r^3/(3\pi^3)\) by integrating \(2\sin^2\theta/\pi\). There are \(4V\) links and \(6V\) faces. This gives \(-\log Z\le V(6+4\log(3\pi^3/8)+6\log(8\beta))\). Take the \(N\)-th root and use \(V/N<16\prod_j w_j=3072\). The expansion at \(u=0\) costs only \(O(\beta u^2)\) beyond \(\beta u\).

## Limits

CHECKED. The lower bound on the partition function must be paid per replicated block. Changing lengths during the reflections could introduce uncontrolled ratios of partition functions. The same length on both sides of Cauchy avoids this. A single fixed exterior can enforce exact cancellation. The estimate concerns the full periodic measure. The geometric argument also works for circle-valued links, so this rarity alone cannot provide a mass gap.

## Tried on

- SU(2) Wilson theory (2026-12-26) CHECKED for bounded tests. Use \(L=54/\sqrt{35}\) in [the angular estimate](tilted-sphere-gap.md). For \(M\) such link forms with \(|f|\le1\), sum the expected negative parts of their conditional integrals. This costs at most \(M\delta\exp(-C\beta+O_L(\log\beta))\) by orthogonality of the exceptional projections. No independence between links is needed. For a slice of order \(D^3\) links the bound vanishes when \(\limsup 3\log D/\beta<C\). For \(D^4\) links the test requires \(4\log D\) in place of \(3\log D\). ARGUED, open. Check the actual scale law and the norms of the test functions before using this in a transfer estimate.
