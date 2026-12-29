---
name: The marginal logarithm from nearly commuting holonomies
does: Measure the cost of simultaneous near-commutation by separating the largest quaternion vector from transverse motion.
use_when: An expansion about the identity misses configurations close to a common one-parameter subgroup.
kind: bound
field: Compact gauge integrals
status: proved
checked: Codex checked the radial integral, the link count and pressure signs by hand and extended the integral to any fixed number of holonomies.
source: https://zenodo.org/records/25653821/files/01_The_Yang_Mills_Mass_Gap.pdf?download=1 (Paper I pp. 52–54, equations (12)–(13))
found: 2026-12-26
---

## Statement

PROVED for \(q=4\), CHECKED for all fixed integers \(q\ge1\). Write independent probability-Haar SU(2) elements as unit quaternions \(g_i=(a_i,v_i)\), and \(J=\sum_{i<j}|v_i\times v_j|^2\). For \(h\ge2\),
\[
 E e^{-hJ}\asymp_q
 \begin{cases}
 h^{-(q-1)}&q<4,\\
 h^{-3}\log h&q=4,\\
 h^{-3q/4}&q>4.
 \end{cases}
\]
PROVED application. On the periodic four-dimensional lattice of \(V\) sites with sides at least four, product Haar probability and Wilson weight \(e^{-\beta S}\), \(S=\sum_f(1-\operatorname{tr}U_f/2)\), uniformly in \(\beta\ge2\),
\[
 \log Z=-(9V-3)\log\beta/2+\log(1+\log\beta)+O(V).
\]

## Why it works

CHECKED. The commutator chord squared is \(4|v_i\times v_j|^2\). Choose the largest radius \(r=|v_i|\), paying at most \(q\) choices, with density proportional to \(r^2/\sqrt{1-r^2}\) for that variable. All radii at most \(h^{-1/4}\) contribute order \(h^{-3q/4}\), since \(hJ\) stays bounded. Between that radius and \(1/2\) each other vector contributes at most \(Cr/(hr^2)\) by its axial length and a transverse Gaussian. For a lower bound start at \(2h^{-1/4}\), take axial component at most \(r/2\) in magnitude and transverse norm at most \(1/(4\sqrt h\,r)\). Every cross product then costs \(O(1)\) in the exponent. The middle integral has scale
\[
 h^{-(q-1)}\int_{2h^{-1/4}}^{1/2}r^{3-q}\,dr .
\]
For \(r\ge1/2\) the two transverse coordinates of each remaining Haar point are uniform on the unit disk, giving \(O(h^{-(q-1)})\) in total. These estimates are for large \(h\), with bounded \(h\) covered by compactness.

PROVED lattice step. A tree leaves \(3V+1\) free links. Use four based generators and \(3V-3\) triangular face coordinates. Fix nonwrapping lines in the first direction and recurse on layer zero. Recover transverse links by successive strips, then seam links from the generator out along the transverse tree. Each replacement preserves Haar. Peeling a generator rectangle and applying Cauchy–Schwarz gives \(J\le CV S\). Spend half the action there and half on the independent faces for an upper bound \((C\beta^{-3/2})^{3V-3} E e^{-c\beta J/V}\). For a lower bound prescribe the generators on constant seams and keep the other free links within \(\beta^{-1/2}\) of their reference values. The cost is at most \(CV+C\beta VJ\) in the exponent, with volume at least \((c\beta^{-3/2})^{3V-3}\). Both give the stated logarithm.

## Limits

CHECKED. The \(O(V)\) uncertainty overwhelms a fixed pressure defect at physical sizes. The logarithmic divergence comes from an entire range of preferred axes and radii. The approximation cannot be differentiated termwise in the coupling.

## Tried on

- Yang–Mills (2026-12-26). CHECKED. At fixed \(D\ge4\) the cubic defect is \(\frac{45}2\log\beta+15\log(1+\log\beta)+O(D^4)\). This defeats a fixed-lattice-size seed at weak coupling and checks signs in a proposed cancellation. ARGUED. First test any growing-volume approximation for retention of the marginal axis integral. No uniform physical-size remainder follows.
