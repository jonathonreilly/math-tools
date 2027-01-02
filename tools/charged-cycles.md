---
name: Testing charged modes with inconsistent cycles in a neutral periodic box
does: Bound every charged trace by a neutral trace ratio and a lower bound on sign disagreements measured on a short ring.
use_when: A finite symmetry splits a positive transfer and one-step shifts can be deterministic given their endpoints.
kind: decay-and-gaps
field: Reversible kernels and lattice gauge theory
status: conditional
checked: CHECKED by Codex by hand with an exact four-state example. Rational and integer checks in work/PeriodicCycles.lean and work/TransferChecks.lean.
source: https://doi.org/10.5281/zenodo.25645701 §7, pp. 21–22 for modulus control. https://doi.org/10.5281/zenodo.25645084 §3.3, p. 5 for compression. Periodic criterion derived here.
found: 2026-12-28
---

## Statement

**PROVED in the first paper** is the use of even-sector contraction to control the modulus of a slow odd eigenfunction of Ising dynamics. **CHECKED here** is a conditional trace criterion. Neither paper asserts it.

Let a nonzero real positive semidefinite transfer \(T\) on \(L^2(Y\times H)\) commute with translations of \(H=(\mathbb Z/2)^b\), with \(Y\) standard Borel of probability measure \(\mu\) and uniform probability on \(H\). For some integer \(u\ge1\) suppose \(T^u\) is Hilbert–Schmidt and acts by
\[
 (T^u f)(x,g)=\int\sum_h K_h(x,y) f(y,g+h)\,d\mu(y)
\]
with nonnegative symmetric densities, including the factor \(1/|H|\). Write \(K=\sum_h K_h,\ K_\chi=\sum_h\chi(h)K_h\), using the same notation for integral operators. Define one probability measure on oriented edges with a marked increment,
\[
 p_{16}(dx,dy,h)=
 \frac{K_h(x,y)K^{15}(y,x)}{\operatorname{Tr}K^{16}}\,d\mu(x)d\mu(y).
\]
Here the superscript denotes operator composition. This is one step of a 16-step neutral loop. No ground state is needed to specify it.

Suppose
\[
 R_0=\frac{\operatorname{Tr}K^{32}}{(\operatorname{Tr}K^{16})^2}\ge\frac{32}{33},\qquad
 \inf_{s:Y\to\{-1,1\}}p_{16}\{s(x)\chi(h)s(y)=-1\}\ge\frac17
\]
for **each** nontrivial character and all measurable signs. Then for every integer \(D\ge256u\), with \(\lambda_0=\|T\|\),
\[
 0\le\frac{\operatorname{Tr}T^D}{\lambda_0^D}-1
 \le |H|\frac{64}{63}(19/20)^{240}.
\]
For \(|H|\le8\) this is below \(1/3200\).

**Sufficient cycle test.** For a character sample a random finite closed walk in the base, \(x_0,\ldots,x_k=x_0\), with increments \(h_i\). It may have any joint law. Require
\[
 \Pr\{\textstyle\prod_i\chi(h_i)=-1\}\ge d,\qquad
 E\sum_i 1_B(x_{i-1},x_i,h_i)\le C p_{16}(B)
\]
for every measurable \(B,\ 0<C<\infty\). It suffices that \(d/C\ge1/7\). Every negative walk must have at least one disagreeing edge since the vertex signs cancel. Each character can use its own law.

## Why it works

**CHECKED.** All blocks are positive semidefinite and \(|K_\chi f|\le K|f|\), so \(\|K\|=\lambda_0^u\). Divide all blocks by this number to get \(P,A_\chi\), leaving \(p_{16}\) unchanged. Take a nonnegative unit top eigenvector \(\phi\) of \(P\), available by the modulus inequality and compactness. Put \(B=\operatorname{Tr}P^{16}\). The eigenvalues of \(P^{16}/B\) sum to 1 and have squared sum \(R_0\). Their largest is \(q=1/B\), so \(R_0\le q\) and \(R_0\le q^2+(1-q)^2\). Hence
\[
 2(32/33)(1-q)\le1-R_0\le1/33,\quad
 B\le64/63,\quad r^{16}\le B-1\le1/63<(7/9)^{16}
\]
for the norm \(r\) off \(\phi\). In particular the top eigenvalue is simple.

For a real unit charged eigenfunction \(A_\chi f=l f\), set \(a=\langle |f|,\phi\rangle^2\). Domination gives \(l\le a+r(1-a)\). Round to \(s=\operatorname{sign} f\), assigning \(+1\) at zeros, and let \(D_s\) multiply by \(s\). **Keep the entire periodic complement of this edge.** Since \(P^{15}\succeq|\phi\rangle\langle\phi|\) and \(D_s A_\chi D_s\succeq0\),
\[
 la\le \langle D_s\phi,A_\chi D_s\phi\rangle
 \le\operatorname{Tr}(D_s A_\chi D_s P^{15})
 =B E_{p_{16}}[s(x)\chi(h)s(y)]\le320/441.
\]
The first inequality retains just the spectral projection onto \(f\). If \(l\ge19/20\), then \(a\ge31/40\) and \(la\ge589/800>320/441\), a contradiction.

Pointwise kernel domination under composition gives \(\operatorname{Tr}A_\chi^{16}=\|A_\chi^8\|_{\rm HS}^2\le B\). Spend 16 block powers on multiplicity and the remaining 240 on contraction, including the neutral complement. Extra single steps only decrease normalized positive eigenvalues. This proves the bound without \(u\mid D\).

**CHECKED separation.** On four uniform vertices with one bit, stay with probability \(1/2\) and move to each other vertex with probability \(1/6\). Flip the bit exactly on moves. The two transition matrices are \((2I+J)/6,(4I-J)/6\), \(J\) all ones. They are positive semidefinite, \(r=1/3\), charged norm \(2/3\). Here \(R_0=(1+3^{-31})/(1+3^{-15})^2>32/33\). Every oriented off-diagonal edge has mass \((1-3^{-15})/[24(1+3^{-15})]\) under \(p_{16}\). Uniform oriented triangles on three distinct vertices give \(d=1\), expected use \(3/12\) per such edge, hence \(C=6(1+3^{-15})/(1-3^{-15})<7\). All conditional increment laws are point masses. The library's sector-bridge test using one-step shifted affinity gives zero overlap at this step.

### A quantitative abelian control

**CHECKED here by hand.** For the compact U(1) Wilson weight \(\exp(\beta\cos\theta)\), \(\beta\ge1\), take a straight spatial winding loop of length \(L\) and the character detecting its center flip. On a slice let \(F\) be the sign of the real part of its holonomy. Its restriction to representatives gives a sign \(s\). In the neutral 16-block ring,
\[
 p_{16}\{s(x)\chi(h)s(y)=-1\}
 \le \sqrt{\frac{1-(1-1/\beta)^{uL}}2}\le\sqrt{\frac{uL}{2\beta}}.
\]
In particular the sign test fails for \(\beta>49uL/2\). This rules out transferring a uniform lower bound to those abelian boxes. It does **not** reach boxes with \(uL\) growing faster than \(\beta\).

To see this, average the unnormalized twisted closures over the three sign bits and normalize once. Place the twist at the far seam. The first step in this ensemble has marked law \(p_{16}\) after quotienting. A common continuous phase on one spatial cut at all times preserves the action and rotates both loop holonomies uniformly. Zero real part has probability zero. With principal relative angle \(\delta\), the disagreement probability is \(E|\delta|/\pi\le\sqrt{E(1-\cos\delta)/2}\). Commutativity telescopes the holonomy ratio to a product of \(A=uL\) plaquettes with exponents \(m_p=\pm1\) on the strip.

Here is the Fourier bound including the twist sum. Write \(I_n(t)\) for the coefficient of \(e^{in\theta}\) in \(e^{t\cos\theta}\). Each plaquette phase, including its seam sign, is a character of the compact abelian group of links and twist bits. Haar integration therefore retains exactly an additive subgroup \(\mathcal L\) of integer arrays. Absolute convergence follows from the positive series with sum \(e^t\). Inserting the strip gives
\[
 E e^{i\delta}=\frac{\sum_{n\in\mathcal L}\prod_p I_{n_p-m_p}(\beta)}
 {\sum_{n\in\mathcal L}\prod_p I_{n_p}(\beta)} .
\]
Pair \(n\) and \(-n\) in the numerator. The arithmetic-geometric mean bound gives a factor at least \(1-1/\beta\) per changed plaquette relative to the denominator by the following calculation.

For fixed integer \(j\), put \(z=I'_j/I_j,\ W=I_{j-1}I_{j+1}/I_j^2=z^2-j^2/t^2\). Indeed differentiation and angular integration by parts give \(2 I'_j=I_{j-1}+I_{j+1}\) and \(2j I_j/t=I_{j-1}-I_{j+1}\). Differentiating again gives
\[
 z'=1+j^2/t^2-z/t-z^2,\qquad W'=2z(1-W)-2W/t.
\]
For \(t\ge1\), put \(b=1-1/t\). At \(z=b\) the right side is \(1/t+j^2/t^2\ge b'\). At \(W=b^2\) it is at least \(2b/t\ge(b^2)'\) using \(z\ge b\). Both variables start positive at 1, so successive scalar comparison gives \(W\ge b^2\). This proves the strip estimate. The character identity is the step lost for noncommuting holonomies.

## Limits

The edge bound includes the closing step. Conditioning a diffuse path to return does not establish domination. A coarse table of observed signs cannot by itself bound the infimum over all signs from below. A sign with disagreement below \(1/7\) rules out this sufficient test only. Increments given by differences of vertex labels have no negative cycles and retain a copied bit. Conversely, a uniformly refreshed bit with a copied neutral label passes the sign test but can fail the neutral bound arbitrarily badly.

**CHECKED stationary variant.** For a reversible positive Markov transfer with \(u=1\) and constant top vector, replace \(p_{16}\) by the stationary step law \(\mu(dx)K_h(x,y)d\mu(y)\). The first quadratic form above equals the signed expectation directly. If \(r\le1/2,\ d/C\ge1/6\), then \(la\le2/3\), excluding \(l\ge8/9\) since that forces \(a\ge7/9\). A separate \(\operatorname{Tr}P^2\le512,\ |H|\le8\) then gives excited trace at power 256 below \(4096(8/9)^{254}<1/3200\). [First scalar checks](../work/2026-12-26/b29/TransferChecks.lean) cover this variant. [Periodic checks](../work/2026-12-26/b29/PeriodicCycles.lean) cover the rational implications, integer power comparisons, example congestion and scalar telescope of the main version. The real operator proofs are hand derivations.

## Tried on

- **CHECKED finite Wilson setup (2026-12-28).** On a finite rectangular spatial slice of SU(2) links with product Haar measure, use the three spatial center flips, each multiplying links piercing one transverse cut by \(-I\). These commute, act freely on raw links, and preserve every spatial plaquette. A measurable representative, for example the lexicographic minimum in a fixed real coordinate embedding of each finite orbit, gives the product description. The one-step transfer has the form \(T=A\Pi_G L A\) with \(A\) multiplication by half the spatial Boltzmann weight in the exponent, \(\Pi_G\) averaging site gauge transformations, and \(L\) the product over links of kernels \(\exp[-\beta(1-\operatorname{ReTr}(UV^*)/2)]\), \(\beta>0\). Integrating temporal links gives the gauge average. Each kernel is positive semidefinite by the exponential series of the real matrix inner product, taking tensor powers termwise. The product commutes with gauge transformations, hence with their orthogonal average. This gives positivity, center symmetry and a bounded nonnegative kernel. Closing the time direction gives the untwisted trace.
- **ARGUED, open for Yang–Mills.** At each of the four successive axis doublings, use \(u=\lfloor D/256\rfloor\) for \(D\ge256\), keeping the other lengths and coupling fixed. The neutral traces are averages over the eight center twists at the temporal closure. First test \(R_0\), then try a sign of a winding loop to disprove the sign condition for one of the seven characters. A candidate sign must be expressed on the chosen representatives. The finite tests require estimates uniform in the cutoff. Neither condition has been proved for the required Wilson boxes. Weak U(1) admits the same order-two shifts, so any separation must enter those estimates. Groups with trivial center require another argument.
- **CHECKED control at \(\beta=0\).** The Haar transfer refreshes the entire slice. Then \(R_0=1\) and for each nontrivial character the increment is uniform, giving disagreement \(1/2\) for every sign. This control provides no continuation to weak coupling.
- **CHECKED conditional budget.** Each single-axis cost \(2\log Z_D-\log Z_{2D}\), with other lengths unchanged, is at most \(2\log(1+1/3200)\) by keeping the top eigenvalue in the doubled trace. The four costs have weights \(8,4,2,1\) and total below \(30/3200<1/100\).
- Signed graph lifts (2026-12-28), CHECKED for the four-state walk only. The cycle law works even when every edge determines its own increment.
