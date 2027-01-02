---
name: Pinned layer returns for a trace defect
does: Bounds the doubled-period log defect by a single return ratio and gives a longer return with a factor-two converse at small defects.
use_when: Full layer mixing is inaccessible but one boundary return or a telescoping sequence of conditional pin probabilities can be compared.
kind: decay-and-gaps
field: Lattice statistical mechanics
status: proved
checked: Codex derived the positive-operator version, counterexamples and the longer-return test. Lean checks the finite spectral comparison and scalar implications. Wilson input open.
source: https://doi.org/10.5281/zenodo.25646202 §2 and Lemma 3.1, pp. 3–4. Single-pin sharpening derived here.
found: 2026-12-27
---

## Statement

**PROVED** (source route). In a finite symmetric transfer system let \(K=T^h\) have positive entries, \(Z=\operatorname{Tr}K^2\), \(p(x,y)=K(x,y)^2/Z\) with marginal \(m\). These are layers half a period apart. Suppose for every \(x\) the ratio of the conditional law at \(x\) to that at a distinguished \(z\) is minimized at \(y=z\). Put \(I_z=\log[p(z,z)/m(z)^2]\). Then the total variation distance from \(p\) to \(m\otimes m\) is at most \(2(1-e^{-I_z})\). Indeed each conditional law dominates the conditional at \(z\) times the minimum ratio. Averaging these minima gives \(m(z)^2/p(z,z)\). Use the triangle inequality through that common law. Entrywise square roots convert this into an approximation of \(K/\sqrt Z\) by a rank-one matrix with squared Hilbert–Schmidt error at most twice the variation distance.

**CHECKED** (sharpening for positive semidefinite \(K\)). Drop the minimum-ratio assumption. For any \(z\) with \(m(z)>0\),
\[
0\le\log\frac{(\operatorname{Tr}K^2)^2}{\operatorname{Tr}K^4}\le 2I_z,\qquad
e^{I_z}=Z\frac{K(z,z)^2}{K^2(z,z)^2}.
\]
Here \(K^2(z,z)\) is a composition. This also holds for continuous symmetric positive semidefinite kernels on a compact space with a full-support probability measure, using densities.

**CHECKED** (longer return). Let \(T\) be a symmetric positive semidefinite operator with a strictly positive continuous kernel on a compact metric slice with full-support probability measure. For integer \(D\ge2\), set \(Z=\operatorname{Tr}T^D\), \(E=\log(Z^2/\operatorname{Tr}T^{2D})\), \(d_j=T^j(z,z)\). Then
\[
  E/2\le\min_z \log(Zd_D/d_{2D})\le E.
\]
For \(E\le\log2\) the same holds replacing \(d_j\) by the average of \(T^j(z,cz)\) over any finite group of continuous measure-preserving symmetries \(c\) of \(T\). The trace \(Z\) stays unchanged.

## Why it works

**CHECKED** Write \(a=\|K\|_{\rm op}\). Then \(K^2\le aK\), so \(K^2(z,z)\le a K(z,z)\). For a continuous kernel test on normalized indicators of shrinking neighborhoods, with integral one, and pass to the diagonal by continuity. Thus \(e^{-I_z}\le a^2/Z\). The largest eigenvalue alone contributes \(a^4\) to the fourth trace. The pin may be arbitrarily improbable. For finite spins one may evaluate \(I_z\) as the sum over a reveal order of log ratios of the probability of the next prescribed spin given the prefix and the opposite pin to that given only the prefix. For positive continuous densities use conditional densities instead.

**CHECKED** In the notation for the longer return, the short test for any integer \(1\le h<D\) is \(E\le2\log(Zd_hd_{D-h}/d_D^2)\). Multiply \(d_D\le\|T\|^{D-j}d_j\) for \(j=h,D-h\) and use the top eigenvalue as above. The most balanced integer split minimizes this upper bound by log convexity of \(d_j\), obtained from Cauchy–Schwarz on spectral moments.

**CHECKED** Put \(B_z=\log(Zd_D/d_{2D})\). The lower bound follows from \(d_{2D}\le\|T\|^D d_D\). Averaging \(e^{-B_z}\) with density \(d_D/Z\) gives \(e^{-E}\), so some pin suffices. With group averaging write \(p\) for the invariant share of the trace, \(R=e^{-E}\). The invariant space contains a top eigenvector by averaging a nonnegative maximizer, so \(p\ge\|T\|^D/Z\ge R\). Omitted normalized eigenvalues have sum \(1-p\) and squared sum at most \((1-p)^2\). The mean under the invariant diagonal density is therefore at least \([R-(1-p)^2]/p\ge R\) when \(R\ge1/2\). [Lean](../work/2026-12-26/b28/FinitePin.lean) covers the finite spectral argument.

## Limits

**CHECKED** The converse fails badly. On \(N\) sites let \(K=P+N^{-3/4}(I-P)\) with \(P\) the projection onto constants. The trace defect tends to zero since \((N-1)N^{-3/2}\to0\). All pins have \(e^{I_z}=(\operatorname{Tr}K)^2/Z\) of order \(N^{1/2}\). A cloud of small modes can make this test too expensive. **CITED** The ordered Ising wall comparison uses ferromagnetic inequalities and separate saturation estimates. I did not check those inputs.

**CHECKED** For the longer return the upper bound on the minimum can fail after projection at large defect. See the [derivation, counterexample and exact cut formula](../work/2026-12-26/b28/Pin.md). This repair is my deduction from the transfer setup. The paper does not prove it.

## Tried on

- **ARGUED** Yang–Mills (2026-12-27), open and worth testing. Use the transfer in the next direction on each rectangle with \(j=0,1,2,3\) sides already doubled. A different pin per rectangle is allowed. Each \(B_z\le1/3000\) on the same family suffices since \(2(8+4+2+1)/3000=1/100\). Test a twisted trace first, then the longer return with a flat pin. Failure for that pin rules out that choice only. The operator step also holds for U(1). A group-specific estimate must enter the returns. See the [checks](../work/2026-12-26/b28/Pin.md).
