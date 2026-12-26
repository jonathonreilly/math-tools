---
name: Extreme odds and balanced terminals
does: Four corner weights control every pointwise conditional likelihood ratio, even after arbitrary common Ising pins.
use_when: An exponentially large boundary table is attractive after marginalization.
kind: comparison
field: Ferromagnetic Ising models
status: proved
checked: CHECKED by Codex — alternative telescoping proof and two-spin normalization, without rechecking the cited covariance theorem.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Buffered-comparison-and-stopping-band-resolution-in-critical-Ising-September-23-2026/build/sections/ratios.tex#L27-L152 §2.1 | https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/SLE3-universality-for-weak-finite-range-Ising-interactions-September-23-2026/build/sections/06-incidence-comparison.tex#L442-L505 §6, rectangles of an MTP₂ mass
found: 2026-12-22
---

## Statement

**PROVED.** Let \(p(a,b)>0\) on two finite Boolean cubes be log-supermodular, i.e. \(p(x\wedge y)p(x\vee y)\ge p(x)p(y)\). Write \(f=\log p\) and
\[
 L=f(+,+)+f(-,-)-f(+,-)-f(-,+)
\]
with constant configurations. For any two mixtures \(P,Q\) of the conditional laws of \(a\) given \(b\), \(e^{-L}\le P(a)/Q(a)\le e^L\) at every atom.

For a finite pair Ising model with finite nonnegative couplings \(K_e\), finite fields of either sign and identical additional pins in both laws, take disjoint nonempty observed and conditioned sets. Delete the common pins and contract each of the two sets separately. In the resulting zero-field graph let \(q\) be the random-cluster connection probability between the two vertices (cluster weight 2, bond parameters \(1-e^{-2K_e}\), free boundary). One may replace \(L\) by \(4\operatorname{artanh} q\).

## Why it works

**CHECKED.** For \(s\le t\), log-supermodularity makes \(f(a,t)-f(a,s)\) increasing in \(a\), so its minimum and maximum occur at the constant configurations. Thus the absolute increment of \(f(a,\cdot)-f(a',\cdot)\) is at most the increment of \(g=f(+,\cdot)-f(-,\cdot)\). For incomparable endpoints use the two paths through the meet and the join. Their bounds sum to \(2(g(b\vee b')-g(b\wedge b'))\), so the cheaper path costs at most \(L\). Normalization forces the likelihood ratio to straddle one. Integrate the pointwise inequalities in each mixing measure.

**PROVED / CITED.** Summing a bit preserves attraction because its conditional distribution shifts upward and the remaining odds are increasing in that bit. Contraction restricts the table to its corners. The resulting log weight is \(C+As+Bt+(L/4)st\). Cancel \(A,B\) by terminal fields. Direct summation gives zero means and covariance \(\tanh(L/4)\). Ding–Song–Sun's arbitrary-field covariance bound and the zero-field Edwards–Sokal identity give \(\tanh(L/4)\le q\).

## Limits

**CHECKED.** Deletion precedes contraction. Wiring the common pins would create paths. As \(q\uparrow1\) the factor diverges as \(((1+q)/(1-q))^2\). Positive association alone does not supply the lattice inequalities.

## Tried on

- **ARGUED · SU(2) (2026-12-22), failed for raw centre signs.** Pin the other two links of one plaquette to have product \(-I\) and vary the two remaining signs \(s,t\). The local factor \(e^{-\beta st}\) has log rectangle \(-4\beta\). This kills a uniform attractive-table proof for arbitrary pinned plaquettes. It leaves a change of variables or averaged boundary law open.
