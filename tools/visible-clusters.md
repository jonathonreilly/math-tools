---
name: Attaching normalized mass to an arbitrary crossing
does: Make a long connection visible to a normalized smeared field through two local separating clusters.
use_when: There is a crossing estimate for a sign representation, but the weight of an individual microscopic cluster can vanish.
kind: local-to-global
field: Planar spin systems
status: proved
checked: CHECKED the second moment, monotonicity on merging, geometry of attachment and constant. The planar crossing theorem and uniform moment bounds were taken as inputs.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/An-Isolated-Particle-Pole-for-the-Two-Dimensional-O3-Spin-Field-October-4-2026/o3-particle-pole.pdf §§5.1–5.4, visibility of the lowest energy
found: 2026-12-22
---

## Statement

**PROVED · Sufficient form.** Suppose an associated array of nonnegative site amplitudes and open bonds on a planar graph carries conditionally independent fair signs \(\sigma_C\) on its clusters. For nonnegative tests let \(x_C(h)=\sum_{z\in C}h(z)a_z\) include the complete physical normalization in \(a_z\), \(X_h=\sum_C \sigma_C x_C(h)\). At each end \(s,t\), take \(h_s\) supported inside an inner box, \(h'_s\) outside its outer box, and similarly at \(t\). The two outer boxes are disjoint. Assume
\[
 E X_{h_s}X_{h'_s}\ge b>0,\qquad E(X_{h_s}^2X_{h'_s}^2)\le M
\]
and the same at \(t\). At each end suppose with probability at least \(p>0\) there is a connected open barrier meeting every path from the inner box out of the outer one. Let \(D_{st}\) be the event of an open connection between designated subsets of the two inner boxes. Then with \(H_s=h_s+h'_s\),
\[
 E X_{H_s}X_{H_t}\ge (b/2)\left(\frac{p b^2}{4M}\right)^2\Pr(D_{st}).
\]

## Why it works

**CHECKED.** The conditional two-point function is \(S=\sum_C x_C(h_s)x_C(h'_s)\). It increases on merging clusters because the extra cross terms are nonnegative. Its second moment is at most \(M\) by conditional Jensen. Thus \(\Pr(S\ge b/2)\ge b^2/(4M)\). On this event and the barrier event, **all** contributing clusters coincide with the barrier cluster, whose \(H_s\)-weight is at least \(\sqrt{b/2}\). A connecting path joins both barriers. Association multiplies the probabilities of the five increasing events, even though the events may look at overlapping data. Conditional sign averaging gives the bound.

**PROVED · Getting a barrier.** In planar O(3), take inner square radius 1, outer radius 6, and displaced test center 10 time units away. A positive cross weight forces a short crossing of one of four strips of width 2 and length 12 between radii 4 and 6. Symmetry and a union bound give a lower bound for each. Transfer local bond probabilities to the cutoff plane. **CITED** Köhler-Schindler–Tassion crossing comparison for associated square-symmetric laws gives a long crossing of each strip with probability bounded below. Transfer back to the torus. Association and the corner intersections give the connected barrier. Uniform cutoff control is needed only for these fixed charts. Covering a row of physical length \(w\) by \(O(w)\) inner intervals then costs \(O(w^2)\) pairs, independent of mesh.

## Limits

Inserting the normalization after selecting a long path would require a false lower bound on every cluster weight. Association of bonds alone need not give joint association with amplitudes. A long crossing in a higher-dimensional shell need not intersect any particular radial path.

## Tried on

- **ARGUED · Yang–Mills (2026-12-22), no direct use.** In four dimensions one needs a separating object that actually merges with the long connection, plus positivity for its physical weight. A single circuit does not separate the shell. A sign representation with no such intersection rule fails the first test.
