---
name: A sign-sector obstruction to transfer compression
does: Bound the mass of a trial subspace from the number of sign characters it uses and the concentration of odd observables.
use_when: Independent measure-preserving involutions flip measured signs but leave proposed coarse variables unchanged or confined to few sign sectors.
kind: counterexample
field: Harmonic analysis and lattice gauge theory, local extension
status: conditional
checked: I derived the Hilbert space and Wilson estimates by hand. Lean checked only the scalar exclusions and volume base in work/Pressure.lean.
source: https://arxiv.org/pdf/2612.35847v1 §5.3 for binary counting inspiration and https://arxiv.org/pdf/2612.35859v1 Supplemental Lemma 1 for the reference test. This result is local.
found: 2026-12-26
---

## Statement

**CHECKED · local extension.** On \(L^2(\Omega,\mu)\) let \(G=(\mathbb Z/2)^r\) act by measure-preserving transformations with unitaries \(U_g\). Suppose \(r\ge1\) measurable real functions \(|X_i|\le1\) transform by \(X_i(gx)=(-1)^{g_i}X_i(x)\) almost everywhere. Write the same symbols for multiplication operators. Let \(A\ge0\) have trace one and \(\sum_i\mathrm{Tr}(A(I-X_i))\le r\delta\). Let \(P\) be any orthogonal projection with range in the sum of \(k\) character spaces of \(G\). There is no restriction on their multiplicities. For \(0<\eta<1/2\),
\[
 \mathrm{Tr}(PA)\le\left(\sqrt{k\,2^{-r}\sum_{j=0}^{\lfloor\eta r\rfloor}\binom rj}
                   +\sqrt{\delta/\eta}\right)^2 .
\]
In particular, if \(r\ge32,\ k\le2^{r/2},\ \delta\le1/256\), the mass is at most \(1/4\).

**CHECKED · single flip.** If a unitary involution \(U\) anticommutes with a self-adjoint contraction \(X\) and \(x=\mathrm{Tr}(AX)\ge1/2\), then \(p=\mathrm{Tr}(A(I-U)/2)\ge1/15\). In particular a trial confined to the invariant functions misses at least \(1/15\) of the mass.

## Why it works

**CHECKED.** Let \(E\) indicate at most \(\lfloor\eta r\rfloor\) nonpositive \(X_i\). Its complement costs at least \(\eta r\) in total defects. Each orbit spends at most the displayed binomial fraction in \(E\), since zeros only increase the count of nonpositive entries. The modulus of a vector in one character space is invariant, so its squared mass in \(E\) is at most this fraction of its norm squared. Sum over characters by Cauchy–Schwarz. This bounds \(\|EP\|=\|PE\|\) by the first square root. Split \(P\sqrt A\) at \(E\) in Hilbert–Schmidt norm. The complement contributes at most the second square root by the trace defect. No independence in the state was used.

At \(\eta=1/16\) the binomial sum is at most \(16^{r/16}(17/16)^r\le2^{3r/8}\), by evaluating the binomial series at \(1/16\) and using \(17^8<2\cdot16^8\). Each square root is now at most \(1/4\). More generally, for any fixed \(\epsilon>0\), \(k\le2^{(1-\epsilon)r}\) forces retained mass to zero as \(r\to\infty,\ \delta\to0\). Choose a fixed small \(z>0\), then a fixed small \(\eta\), with \((1+z)z^{-\eta}<2^\epsilon\).

**CHECKED independently for the single flip.** Write \(v=v_++v_-\) in the two eigenspaces of \(U\). Anticommutation kills diagonal blocks. Hence
\(\langle v,Xv\rangle\le2\|v_+\|\|v_-\|\le\|v_+\|^2/4+4\|v_-\|^2\).
Average against \(A\) to get \(4x\le1+15p\).

## Limits

**ARGUED.** Character support is measured in the trial range. One vector may occupy every character. Small dimension alone gives no exclusion. This test permits arbitrarily high link frequencies, unlike a bandwidth test such as the library entry link-band.md. A projection onto a few irreducible spins at one link and a restriction on many center signs are different conditions.

## Tried on

- **CHECKED · Yang–Mills on SU(2) Wilson rectangles (2026-12-26), undressed path trial failed.** Use the symmetric transfer density \(A=T^D/Z\) on spatial link functions with normalized Haar measure. Assume positive trace class and the Wilson slice marginal. Restricting to the gauge-invariant subspace and extending by zero gives the same tests since central link flips commute with gauge transformations. All four side lengths are at least three. Write \(V\) for site volume, \(S=\sum_p(1-X_p)\) over geometric plaquettes with \(X_p=\mathrm{Re\,tr}(U_p)/2\). Translation invariance and nonnegativity give for each orientation \(1-\mathbb E_\beta X_p\le \mathbb E_\beta S/V\le-\log Z/(\beta V)\). The last step is Jensen applied to \(e^{\beta S}\) under the normalized Wilson law.
- **CHECKED · uniform constants.** Haar probability of eigenangle \(\le u\le1\) on the unit three-sphere is \(2\int_0^u\sin^2 t\,dt/\pi\ge u^3/24\) by \(\sin t\ge2t/\pi\) and \(\pi<4\). Restrict all \(4V\) links to that cap. The operator norm distance of a plaquette from identity is at most \(4u\) by telescoping, and \(1-X_p\) is half its square. Thus \(-\log Z/(\beta V)\le48u^2+4\log(24/u^3)/\beta\). For \(u=1/16\) this is at most \(3/16+68/\beta\), below \(1/2\) at \(\beta\ge256\). For \(u=1/(4\sqrt\beta),\ \beta\ge1\), it is at most \((47+6\log\beta)/\beta\), decreasing and below \(1/256\) at \(\beta\ge2^{16}\).
- **CHECKED · how to reject an embedding.** A link sign change \(U_e\mapsto-U_e\) reverses \(X_p\) on any incident spatial plaquette. A trial depending only on path products that omit \(e\) is invariant. The same holds for a simultaneous flip of two links appearing together once in a path, if every other retained path meets the pair evenly and a fine plaquette meets it oddly. Thus neither [the pinched step](pinched-step.md) nor [the mixed moments](mixed-projector.md) can reach cost \(1/3025\) for a reference supported on this trial space at \(\beta\ge256\). The omitted mass lies in the reference kernel. Dressing by a fine-field weight can break this invariance.
- **CHECKED · selecting many flips.** On a spatial three-torus of \(N\) sites there are \(3N\) binary link variables. Plaquette parity has rank \(2N-2\). A flat sign assignment is determined by a vertex potential modulo a constant and three independent periodic holonomies. To see this, remove the three holonomies with seam signs, then integrate along paths. Plaquette relations allow adjacent coordinate steps to commute, and winding cycles now contribute zero. This gives kernel dimension \(N-1+3\). Choose independent plaquette rows and a right inverse over the binary field to produce \(r=2N-2\) flip masks. The many-flip test applies. It also applies to weak U(1) with the corresponding Haar cap estimate. This rules out a class of trial spaces and gives no lower bound on the actual mass gap.
