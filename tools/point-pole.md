---
name: A point pole bound from one clean Kähler model
does: A lower Seshadri estimate for the moving part and the total volume bound a point pole from above.
use_when: You know positivity near one point of a big real class but need a bound on every positive representative.
kind: bound
field: Kähler geometry
status: proved
checked: CHECKED by Codex for the tangent inequality, a sharper integrated constant and a sharp projective example.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Log-abundance-for-compact-Kahler-spaces-under-logarithmic-Iitaka-subadditivity-October-6-2026/build/sections/06-simple-nonvanishing.tex#L161-L244 (Line subsheaves and point poles) and https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Log-abundance-for-compact-Kahler-spaces-under-logarithmic-Iitaka-subadditivity-October-6-2026/build/sections/06-simple-nonvanishing.tex#L245-L282 (Volume-one application)
found: 2026-12-26
---

## Statement

**PROVED.** Let \(W\) be smooth compact Kähler of dimension \(e\ge2\), \(\alpha\) a big real \((1,1)\)-class, \(z\in W\). A smooth projective modification \(\mu\) is assumed isomorphic near \(z\) with \(\mu^*\alpha=K+[D]\), \(K\) Kähler and \(D\ge0\) a real divisor missing \(z'\) above \(z\). Suppose the Seshadri constant \(\epsilon(K,z')\), the nef threshold on blowing up \(z'\), is at least \(\eta>0\). Write \(b\) for the blowup of \(z\), \(G\) its exceptional divisor, \(V=\operatorname{vol}(\alpha)\). Then
\[
 \tau=\sup\{u\ge0:b^*\alpha-u[G]\ \text{pseudo-effective}\}
 \ \le\ \eta/2+2^{e-1}V/\eta^{e-1}.
\]
**CHECKED.** With the same inputs, \(\tau\le V/\eta^{e-1}\).

## Why it works

**PROVED.** For \(0<u<\eta\), the blown-up Kähler part minus \(u\) times the exceptional class is Kähler. It supplies a Kähler current smooth near \(G\) after descent. Its restriction gives the full restricted volume \(u^{e-1}\), since the restricted class is \(u\) times the hyperplane class. **CITED.** Differentiability along a divisor gives \(v'(u)=-e u^{e-1}\) for \(v(u)=\operatorname{vol}(b^*\alpha-u[G])\) in this range. The volume root \(v^{1/e}\) is concave on the big interval.

**CHECKED.** A tangent at \(u\) has zero at \(u+v(u)/u^{e-1}\). The positive volume root stays below it up to \(\tau\). Taking \(u=\eta/2\) and \(v(u)\le V\) gives the paper's bound. Instead integrate the displayed derivative from zero, using continuity and birational invariance at zero. Now \(v(u)=V-u^e\), so the tangent zero is \(V/u^{e-1}\). Take \(u\uparrow\eta\).

## Limits

**CHECKED.** For \(\mathcal O(1)\) on projective space a hyperplane through the point gives \(\tau\ge1\), and \(V=\eta=1\) gives equality. A divisor through the point would add free pole order and spoil the clean restriction argument. I used the cited differentiability and concavity results without independently proving them.

## Tried on

- **ARGUED · Yang–Mills (2026-12-26).** No use seen. A volume root with exponent the reciprocal of the lattice dimension would still require a uniform clean interval and a derivative formula.
- **ARGUED · Nagata's conjecture (2026-12-26).** The tangent method suggests a multipoint version with disjoint exceptional divisors. The required sharp simultaneous nef threshold on the plane would itself carry the main difficulty. No independent route obtained.
