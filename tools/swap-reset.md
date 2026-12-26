---
name: Resetting mutual information with a localized replica swap
does: Convert a finite information budget into inverse-polynomial information between shrunken cores of a gapped system.
use_when: A separation estimate must be reused many times and both regions can surrender a thin boundary.
kind: decay-and-gaps
field: Quantum lattice systems
status: proved
checked: Codex checked the overlap, two-sided Gaussian filter and polar error. Locality constants and the full PEPS construction were not verified.
source: OpenAI math, [§3, information reset](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Polynomial-PEPS-approximation-of-gapped-square-grid-ground-states-September-24-2026/build/sections/02-information.tex#L318-L632)
found: 2026-12-22
---

## Statement

**PROVED.** On the open $L\times L$ square grid place a $q$-dimensional spin, $q\ge2$, at each vertex. Take a Hamiltonian with one Hermitian term of norm at most $J$ per vertex and nearest-neighbor edge, supported there. Assume a unique normalized ground state $\Omega$ up to phase and global gap at least $\Delta>0$. For fixed $p>0$ there is $C_p$ depending only on $p,q,J,\Delta$ such that for sufficiently large $L$ the following holds. For disjoint regions $R,C$ with $I_\Omega(R:C)\le b,\ b\ge0$, take $R_0\subset R,\ C_0\subset C$ each at ambient sup distance greater than $C_p(1+b+\log L)$ from the physical complement of its parent. Then $I_\Omega(R_0:C_0)\le L^{-p}$, in nats.

## Why it works

**PROVED.** Write $\Psi=\Omega^{\otimes2},\ \Phi=F_R\Psi$ with $F_R$ the replica swap on $R$. **CITED** relative entropy versus fidelity and purification give an isometry splitting the purifying buffer into two parts such that the resulting purification has product overlap at least $e^{-b/2}$ across the extended cut. Pull the swap of the first auxiliary part back through this isometry to a buffer contraction $W$.

**CHECKED.** Now $z=\langle\Phi,W\Psi\rangle$ is a purity at least $e^{-2b}$. For the doubled Hamiltonian $K$ and $K'=F_R K F_R^*$, average $e^{itK'}We^{-itK}$ over centered Gaussian time of variance $h$. The resulting $M$ obeys both $\|M\Psi-z\Phi\|,\|M^*\Phi-z\Psi\|\le e^{-h\Delta^2/2}$ by spectral calculus. Only crossing terms change. **PROVED** by localizing the evolved buffer and the generator of $e^{itK'}e^{-itK}$, the paper retains these two estimates up to $O(e^{-10b}L^{-2p-10})$ with $h$, time cutoff and radius each a sufficiently large multiple of $1+b+\log L$.

**CHECKED.** For the localized map divided by $z$, call it $D$, $\|(D^*D-I)\Psi\|$ costs at most $(1+\|D\|)$ times the new two-sided error. The unitary extension of its polar factor changes the vector by at most this defect since $|x-1|\le|x^2-1|$ for $x\ge0$. It misses the cores, where the swapped state has product marginal. The [adjoint argument](local-restoration.md) also bounds the polar error directly by the sum of the two vector errors. Entropy continuity costs at most order $L^2\log q$ times trace distance plus binary entropy.

## Limits

**CHECKED.** The width depends on the global gap. A one-way filter has no such polar guarantee. A width comparable to the system size makes the conclusion empty. No gap on individual regions is assumed.

## Tried on

- **ARGUED · Yang–Mills (2026-12-22), failed as a direct gap proof.** The Gaussian suppression already needs the missing spectral separation. Testing a swap on a restricted band would still require controlling the unfiltered low modes and the physical width.
- **ARGUED · Three-dimensional area law (2026-12-22), untested.** Check whether a starting information bound is smaller than the available linear width. An area-sized budget in three dimensions is too large for this reset.
