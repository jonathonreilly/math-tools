---
name: Crossing pairings and monotone covariance envelopes
does: Bound every even polynomial covariance by the square of one spin correlation and expose a bounded detector of the leading odd sector.
use_when: A positive pairing expansion survives recoloring but the mixed-component conditional means are not monotone.
kind: decay-and-gaps
field: Ferromagnetic O(3) and O(4) models
status: proved
checked: CHECKED the crossing count, two-sided envelope and overlap inequality here. Conditional sign inputs taken from the papers.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/An-Isolated-Particle-Pole-for-the-Two-Dimensional-O3-Spin-Field-October-4-2026/o3-particle-pole.pdf §4, even transfer sector | https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Exact-mass-asymptotics-for-the-two-dimensional-O4-lattice-model-October-5-2026/exact-mass-o4.pdf §2, finite-graph sector comparison
found: 2026-12-22
---

## Statement

**PROVED.** On a finite graph take independent uniform sphere reference on \(S^{n-1}\), tilted by \(\exp\sum J_{xy}q_x\cdot q_y\) with finite nonnegative couplings, no fields or pins. For coordinate monomials \(P,Q\) of positive degrees \(r,s\) (repetitions allowed), let \(G=\max_{x\in P,y\in Q}E q_x^1q_y^1\), using the two site lists. For \(n=3,4\) and even \(r,s\),
\[
 |\operatorname{Cov}(P,Q)|\le C_{r,s}G^2,\qquad G\ge0.
\]
For \(n=4\) and odd \(r,s\) the bound is \(C_{r,s}G\). Opposite parities give zero. The constants depend only on the degrees for each stated model.

For the corresponding homogeneous finite-width cylinder with normalized compact symmetric positive transfer \(T\) having a strictly positive continuous kernel, unit vacuum \(\Omega\), and second eigenvalue \(0<\tau<1\), the norm on the even vacuum complement is at most \(\tau^2\). A real unit \(\tau\)-eigenfunction \(\psi\) can be chosen odd under one component flip, and \(F=\operatorname{sgn}\psi\) has \(|\langle\Omega,F\psi\rangle|^2\ge\tau/(1+\tau)\).

## Why it works

**PROVED.** Expand the interactions and contract sphere moments. The coefficient of each pairing of labeled external legs is nonnegative and independent of external colors. A crossing between even lists forces a second crossing. Mark two crossing pairs with distinct colors and all other legs a third color. Split the vector into a plane of radius \(\cos\alpha\) and an independent conditional sign or plane of radius \(\sin\alpha\), \(0\le\alpha\le\pi/2\). The conditional couplings are the old coupling times the two radii. The angle law is associated. Within the first plane, opposite component correlation signs allow removal of the spare monomial. The two retained pair means move in opposite directions with \(\alpha\), so their product averages to at most \(G^2\). A single mark suffices for odd lists. Comparing equal-color and different-color lists cancels exactly the noncrossing part for single-component covariances.

**CHECKED · Mixed components.** In either plane replace sine factors by cosines. For even color counts this replaces each Fourier coefficient by a nonnegative majorant, giving conditional covariance domination by the cosine inequalities. If the actual conditional factors \(b_L,b_R\) have modulus at most one and their increments are dominated by the decrements of \(B_L\) and increments of \(B_R\) (the replaced means), then \(D=B_R-B_L\) satisfies \(D\pm b_L b_R\) increasing. Apply association to both equal and opposite sign pairs, then add. This gives \(|\operatorname{Cov}(Y,Y')|\le\operatorname{Cov}(D,D')\) for \(Y=b_L b_R\). Expanding the right side returns only single-component comparisons. This avoids inferring a covariance sign for an arbitrary monomial.

On the cylinder \(G\le\tau^j\) across \(j\) rows. Polynomial density and positive spectral measures exclude even spectrum above \(\tau^2\) off the vacuum. Choose simultaneous component parities. By kernel positivity \(\tau\le\langle|\psi|,T|\psi|\rangle\le b+(1-b)\tau^2\), \(b=|\langle\Omega,|\psi|\rangle|^2\). Rearranging gives the stated detector.

## Limits

No uniformity in polynomial degree, hence no trace bound. I did not independently prove all conditional Ginibre inequalities. The detector controls a row, which may not be a fixed local observable. In the O(3) paper §5, **CITED** planar crossing comparison plus association glues an arbitrary path to clusters with positive normalized smeared weight at both ends. The [weighted attachment argument](visible-clusters.md) makes this step uniform in the cutoff.

## Tried on

- **ARGUED · Yang–Mills (2026-12-22), failed for literal spin parity.** An SU(2) center flip on a closed dual plane leaves every contractible plaquette trace unchanged. Thus a local glueball probe need not see an odd flux state. Test the desired even-sector estimate on two separated plaquettes before using any odd detector. A positive kernel alone supplies no such estimate.
