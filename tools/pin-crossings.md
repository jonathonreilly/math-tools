---
name: Simultaneous pinning of sign clusters
does: Turn a boundary partition ratio into product bounds on crossings and exponential spin decay.
use_when: A powered union bound needs many disjoint crossings and arbitrary exterior conditioning is too expensive.
kind: decay-and-gaps
field: Ferromagnetic spin systems
status: proved
checked: CHECKED here by conditioning on the sign clusters and recounting separated boxes.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Exponential-decay-in-two-dimensional-classical-On-models-September-23-2026/paper.pdf §4, pinning comparison through conditioning to three components
found: 2026-12-22
---

## Statement

**PROVED.** On any finite graph with free \(S^2\) spins, uniform product reference and weight \(\exp\sum b_{xy}s_x\cdot s_y\), \(0\le b_{xy}\le\beta<\infty\), independently open edges given spins with probabilities \(1-e^{-2b_{xy}(s_x^1s_y^1)_+}\). Fixing any set of spins to \(e_1\) increases the probability of every increasing bond event.

On a nearest-neighbor subgraph of \(\mathbb Z^2\), take integer \(N\ge2\). Suppose for every restricted annulus \(N\le|x-z|_\infty\le2N\), pinning the outer layer to \(e_1\) and the inner to \(\pm e_1\) gives \(1-Z_-/Z_+\le p\), \(0<p<4^{-25}\). Then the probability of simultaneous internal open crossings of \(j\) such annuli with disjoint outer boxes is at most \(p^j\). For \(d=|x-y|_\infty>4N\) and \(\alpha=4p^{1/25}\),
\[
 P(x\leftrightarrow y)\le p^{1/25}\alpha^{\lceil d/N-1\rceil}/(1-\alpha).
\]
This also bounds the first-coordinate two-point function. If the ratio hypothesis holds for every choice of strengths in the interval, the same spin bound holds for free \(S^{n-1}\) spins, every \(n\ge3\), with factor \(n\) for the dot product.

## Why it works

**PROVED, with CITED antecedents in §4.1.** Write \(r=|s^1|,\ q=\sqrt{1-r^2}\). The amplitude density factors as the Ising partition function with couplings \(b r_xr_y\) times the circle partition function with \(b q_xq_y\). Each has nonnegative mixed log derivatives in distinct amplitudes. Edge means and covariances are nonnegative in each model by doubling, and the two derivatives of the decreasing couplings occur in pairs. Conditional bonds are random cluster with weight \(2^{\#\text{components}}\), increasing stochastically in \(r\). Conditional covariance decomposition gives joint association of amplitudes and bonds.

**CHECKED.** Requiring \(r_x\ge1-\epsilon\) and positive signs on \(B\) multiplies this joint law by the cap indicator times \(2^{-k_B}\), where \(k_B\) counts clusters touching \(B\). Merging can only lower \(k_B\). Association and the cap limit give the comparison. Under equal pins, changing one layer's signs deletes exactly the configurations with a crossing. Pin *all* layers first. Their disjoint interiors are then independent by locality. This avoids conditioning the free law on previous crossings.

Follow a connecting path through boxes \(z+[0,N)^2,\ z\in N\mathbb Z^2\), and erase loops of boxes. At each visited box one endpoint is outside radius \(2N\), so the original path crosses its annulus. A length \(k\) simple path has \(k+1\) centers. One residue class mod \(5N\) contains at least \((k+1)/25\) and separates their closed boxes. Count at most \(4^k\) paths. Conditional sign averaging inserts \(r_xr_y\le1\) on connectivity. Freezing coordinates after the third in higher dimensions only multiplies strengths by the two remaining radii.

## Limits

The ratio must cover deleted edges and truncated annuli. The smallness threshold is severe. The [rotation estimate](commutator-twist.md) supplies it for fixed \(\beta\), without a useful uniform physical length here. I did not reprove the general correlation inequalities outside these two conditional laws.

## Tried on

- **ARGUED · Yang–Mills (2026-12-22), failed for a direct sign projection.** Fix three links of a plaquette. Its weight as a function of the fourth is a linear tilt of the unit quaternion by the staple. Replacing a staple by its negative reverses the preferred sign. Arbitrary exteriors therefore do not give the required ferromagnetic law. An averaged sector would need a new association proof before multiplying crossing probabilities.
