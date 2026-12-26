---
name: Amortizing a base canonical cost by fibre powers
does: Using the same local ramification branch in every slot converts pluriform existence on arbitrarily high powers into a degree inequality.
use_when: The cost of the base occurs once while the line and all allowed poles occur once per copy.
kind: bound
field: Kähler fibrations
status: conditional
checked: CHECKED by Codex for the branch Jacobian, sign of the pole bound and a strengthened limit retaining ramification.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Conditional-good-minimal-models-for-compact-Kahler-fourfolds-October-6-2026/build/sections/positive_dimension.tex#L247-L321 (Surface base, choice of one curve and components) and https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Conditional-good-minimal-models-for-compact-Kahler-fourfolds-October-6-2026/build/sections/positive_dimension.tex#L322-L432 (Fibre-power coefficient and degree test)
found: 2026-12-26
---

## Statement

**PROVED given sections.** Let \(f:X\to C\) be a proper surjective holomorphic map from a connected smooth compact Kähler threefold to a smooth projective curve with connected fibres, smooth outside finitely many values \(B\). Suppose \(K_{X/C}\sim_{\mathbb Q}f^*L+R\) by a fixed comparison with \(R\ge0\) rational. On the good fibres the resulting generator is nonzero as a section and spans the space of pluriforms for very general fibres in each sufficiently divisible degree. For each bad value \(z\) fix one smooth generic chart of a component with \(t=x^{e_z}\), \(R=h_z(x=0)\) there. Suppose resolutions of the main components of the \(r\)-fold fibre products have nonzero pluricanonical sections for unbounded integers \(r\). Then
\[
 \deg L+\sum_{z\in B}h_z/e_z\ \ge 0 .
\]
The manuscript takes \(L=(A-K_S)|_C\) on a transverse curve in a surface and arranges \(h_z=0\) off exceptional base curves. **CITED as an assumption.** Its existence input uses subadditivity over \(g(C)\ge1\) in unbounded dimensions. The power \(m\) of the canonical line may depend on \(r\).

## Why it works

**PROVED.** Replace the section by a power to clear all data. The product of the \(r\) generators spans the fibrewise line. Its ratio into the given section is constant along very general fibres, hence descends over good points to a coefficient \(u\) in \(m(K_C+rL)\) by local submersion sections. On a normalization branch \(x_i=\zeta_i x\), \(\zeta_i^{e_z}=1\), each generator costs \(m(h_z-e_z+1)\) in order. One base volume restores \(m(e_z-1)\). Holomorphy therefore implies
\[
 e_z\operatorname{ord}_z u\ge m((r-1)(e_z-1)-rh_z).
\]
This also gives meromorphic extension by bounding the pole after a finite map. Drop the nonnegative ramification term, sum the orders and divide by \(mr\). The cost \(\deg K_C/r\) vanishes.

## Limits

**CHECKED.** Keeping the term gives the stronger conclusion
\[
 \deg L\ \ge\ \sum_{z\in B}(e_z-1-h_z)/e_z .
\]
Indeed the right side before taking the limit has \((1-1/r)(e_z-1)\) in place of \(e_z-1\) and a subtraction of \(\deg K_C/r\). For \(r=1\) the ramification improvement vanishes as it should. A changing base curve or uncontrolled poles elsewhere can invalidate the limit. I did not establish the required existence conjecture.

## Tried on

- **ARGUED · Yang–Mills (2026-12-26).** A replicated integral sharing the same boundary variable also pays a single boundary integration cost. Failed as a trace estimate in general. For positive weights \(1,2\) on a uniform two-point base, the \(r\)-th root of the replicated average tends to \(2\), while the required average is \(3/2\). One would need a separate control of the change of law.
- **ARGUED · Iitaka subadditivity (2026-12-26).** Try to recover the required degree conclusion from an independent existence theorem for the powers. Using the desired subadditivity itself to obtain those sections would be circular.
