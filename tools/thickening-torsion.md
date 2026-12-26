---
name: Extending a normal bundle across exceptional points
does: Turns a trivialization off finitely many points on the reduction into torsion on the full Cartier divisor.
use_when: A singular ambient threefold prevents direct extension of sections from a punctured surface.
kind: local-to-global
field: Algebraic geometry in positive characteristic
status: proved
checked: Reader checked the map on local cohomology and the order of the two exponent choices. Local duality and the prior adjunction step were not audited.
source: §5, torsion lemma https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Log-abundance-in-numerical-dimension-one-for-threefolds-in-positive-characteristic-October-5-2026/paper.pdf (https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Log-abundance-in-numerical-dimension-one-for-threefolds-in-positive-characteristic-October-5-2026/build/sections/torsion.tex#L10-L103) | §2, Lemma 2.4 https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Abundance-in-numerical-dimension-one-for-terminal-threefolds-in-positive-characteristic-September-24-2026/paper.pdf (https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Abundance-in-numerical-dimension-one-for-terminal-threefolds-in-positive-characteristic-September-24-2026/build/sections/preparation.tex#L635-L733)
found: 2026-12-26
---

## Statement

PROVED · On a normal projective threefold \(Y\) over an algebraically closed field of characteristic \(p>0\), let \(E\ne0\) be effective Cartier, numerically trivial on each integral component of its support. If \(\mathcal O_Y(E)\) is trivial on \(E_{\rm red}\setminus Z\) for finitely many closed points \(Z\), then \(\mathcal O_E(p^e E)\) is trivial for all sufficiently large \(e\).

## Why it works

CITED · At \(z\in Z\cap E\), put \(R=\mathcal O_{Y,z}\) and \(E=(t)\). Normality gives \(H^1_z(R)=0\). Local duality gives finite length for \(H^2_z(R)\) since the lower-dimensional localizations are Cohen–Macaulay and the corresponding deficiency module is supported at the closed point.

CHECKED · First fix \(j\) so \(t^{j-1}H^2_z(R)=0\) at all these points. In the diagram for restriction from \(jE\) to \(E\) of \(\mathcal O_Y(uE)\), the two kernels map by \(t^{j-1}\) in local frames. Both \(H^1_z\) groups of the restrictions inject into \(H^2_z\) of the respective kernels. Thus the map between the obstruction groups is zero for **every** \(u\).

PROVED · Now lift the generator locally to \(jE\setminus Z\). Choose \(u=p^e\) at least the nilpotence index of the reduction ideal there. The powers agree on overlaps. Restrict to \(E\setminus Z\) and extend since the obstruction maps to zero. A zero on any integral surface component would define a nonzero effective Cartier divisor of ample degree zero. Being a unit modulo the nilradical suffices.

## Limits

CHECKED · Interchanging the choices of \(j\) and \(u\) loses control of the nilpotence index. Normality alone in higher dimension does not supply this finite-length argument.

## Tried on

- Yang–Mills (2026-12-26) · ARGUED, no use seen. The two annihilators are exact. A small real error raised to a power does not give the Frobenius gluing identity.
- Abundance in positive characteristic (2026-12-26) · PROVED application in 035.1. This supplies the scheme-level normal torsion required by its companion.
