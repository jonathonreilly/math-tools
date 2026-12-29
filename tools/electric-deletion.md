---
name: Deleting electric labels down to a tree
does: Bound the thermal mass of any union of complete chord spin blocks and the rank needed to retain a fixed fraction of a Wilson trace.
use_when: Many high labels are jointly discarded and a fixed-coupling vacuum estimate gives no obstruction as coupling changes.
kind: bound
field: Lattice gauge theory and harmonic analysis
status: claimed
checked: CHECKED by Codex by hand. Lean checked the axial counts and exponents in work/Deletion.lean. No kernel proof of the integral or rank comparison.
source: https://doi.org/10.5281/zenodo.25656942 §§5–6, Thm 5.1 and Lemma 6.1 motivate the converse. The SU(2) proof below is separate. See also electric-trace-cutoff in this batch
found: 2026-12-26
---

## Statement

CHECKED hand derivation. Take the isotropic periodic SU(2) torus of common integer side \(S\ge3\), Haar probability and one weight \(w(g)=e^{-\beta(1-\Re\operatorname{tr}(g)/2)}\) per geometric plaquette, \(\beta\ge0,\ b=1+\beta\). On the Hilbert space of spatial link configurations let W be multiplication by the product of spatial plaquette weights, K the product of link convolutions by w followed by site gauge averaging, and \(T=K^{1/2}WK^{1/2}\). Put \(Z=\operatorname{Tr}(T^S)\).

Choose **any** spatial spanning tree. It leaves \(h=2S^3+1\) chords. On the gauge-invariant space let \(P_A\) keep all matrix coefficients with chord highest weights \(\boldsymbol\ell=(2j_e)_{e\text{ chord}}\) in a finite set A of nonnegative integer vectors. Include the entire invariant block at each such label. Write \(B(A)=\sum_{\boldsymbol\ell\in A}\prod_e(\ell_e+1)^2\). Then
\[
 \frac{\operatorname{Tr}((P_A T P_A)^S)}{Z}
 \le \frac{\operatorname{Tr}(P_A T^S)}{Z}
 \le B(A)\,e^{79S^3} b^{-3h/2+5}. \tag{1}
\]
Thus for fixed \(0<\delta<1\), the least **invariant** rank \(r_\delta\) among such cutoffs retaining at least δ of the first trace ratio obeys, as \(S,\beta\to\infty\),
\[
 \log r_\delta=\tfrac32 h\log b+O_\delta(h+\log b).
\]
In particular the leading coefficient is sharp in this class. This is a statement about a regulated trace, with no claim of priority.

## Why it works

**CHECKED — reduce to one step.** Convolution by w is positive and trace class. Indeed its exponential series is a positive sum of tensor-power characters with sum of coefficient times dimension equal to \(w(1)=1\). Its product commutes with gauge averaging. The cyclic trace integrates the temporal links, so Z is the four-dimensional partition function. The first inequality of (1) is Jensen on compression eigenvectors. Since \(T^S\le Z^{1-1/S}T\), the middle quantity is at most \(\operatorname{Tr}(P_A T)/Z^{1/S}\).

**CHECKED — remove chord kernels.** Extend the label mask to all spatial functions, leaving tree variables unrestricted. It commutes with K and site rotations. T vanishes off the invariant space. Thus the numerator of the last bound equals \(\operatorname{Tr}(P_A K W)\) using this extension. Put \(c=\int w\). On a chord the projected convolution at label ℓ has kernel
\[
  \left(\int w(g)\overline{\chi_\ell(g)}\,dg\right)\chi_\ell(uv^{-1})
\]
by centrality and character orthogonality. Its absolute value is ≤ \(c(\ell+1)^2\). Replace all chord kernels by these constants **before** the site average. The unprojected tree kernels are positive functions. For fixed spatial arguments, each leaf rotation occurs in one remaining factor only. Integrating it gives c. Repeat to the root, whose rotation has integral one. The diagonal of the averaged kernel is therefore bounded by \(B(A)c^{3S^3}\). Integration against W gives
\[
 \operatorname{Tr}(P_A T)\le B(A)c^{3S^3} Z_3 ,
\]
where \(Z_3=\int W\). The kernel trace formula follows also by uniform character expansion with summable dimension weights.

**CHECKED — pay for the deletion.** One has
\[
 c\le16 b^{-3/2},\qquad Z_3\le c^{2S^3-2},\qquad
 Z\ge e^{-48 S^4}(b^{-3/2}/24)^{3S^4+1}.
\]
For c use the Haar angle density \((2/\pi)\sin^2\theta\) and \(1-\cos\theta\ge2\theta^2/\pi^2\). For β≥1 extend the Gaussian integral to infinity to get at most \(4\beta^{-3/2}\). For smaller β use one. For the lower bound fix a full four-dimensional tree to identity. The other \(3S^4+1\) independent Haar links can all be required to have angle ≤ \(b^{-1/2}\), each at probability ≥ \(b^{-3/2}/24\) by \(\sin\theta\ge2\theta/\pi\) there. Products around a face have angle at most four times that radius. Each of \(6S^4\) faces costs at most eight in the exponent.

For the spatial upper bound drop factors ≤1. Fix to identity all nonwrapping links along one axis, and a tree in the base layer. Keep the plaquettes between successive layers along that axis and those wrapping plaquettes indexed by the base tree. Integrate the wrapping link variables first, leaf to root, at cost \(c^{S^2-1}\) regardless of the horizontal links. Now integrate horizontal links from the far layer down to the base, at cost \(c^{2(S-1)S^2}\). Keep the base plaquettes. In two dimensions the same steps cost \(c^{S-1}\) for the wrapping tree and \(c^{(S-1)S}\) for the other layers, leaving one free circle holonomy. This gives \(2S^3-2\) paid factors. Both tree gauges use only left and right translations preserving product Haar. Combining the bounds costs at most \(e^{79S^3}\) since \(\log16<3,\log24<4\). The power of b is \(-3h/2+(3/2)(3+1/S)\le-3h/2+5\).

**CHECKED — from raw count to invariant rank.** For completeness, let \(L=\lfloor6h\sqrt b\rfloor\) and Q keep \(\sum\ell_e\le L\). The joint rotation proof in [electric-trace-cutoff](electric-trace-cutoff.md) gives discarded thermal mass at most \(e^{-h}\). Briefly, applying a conjugacy-averaged translation of imaginary angle \(2i/\sqrt b\) to each chord in one temporal layer multiplies moduli by at most \(e^{3h}\) in total. The resulting positive normalized character factors are each at least \(\exp(\ell_e/\sqrt b)/4\), by counting the first quarter of their weights. The identity at the imaginary argument follows from Fourier continuation of the entire periodic integral. Markov gives the tail. Jensen as in that entry gives retention ≥ \((1-e^{-h})^S\) on every step together. Its rank is ≤ \([1458 b^{3/2}]^h\) by counting pairs of indices with total degree budget L.

Conversely \(P_A Q\) retains at least \(\delta-e^{-h}\) of the one-slice mass because the masks commute. Apply (1) to this intersection. After tree gauge fixing, each full block is the simultaneous-conjugation invariant part of \(\operatorname{End}(\bigotimes_e V_{\ell_e})\) where \(V_k\) has dimension \(k+1\). If the tensor product has multiplicities \(m_k\), only \(k\le L\) occur. By Schur and Cauchy–Schwarz the invariant dimension is
\[
 \sum_k m_k^2\ge\frac{(\prod_e(\ell_e+1))^2}{\sum_{k=0}^L(k+1)^2}
 \ge \frac{\prod_e(\ell_e+1)^2}{(L+1)^3}.
\]
Consequently \(r_\delta\ge(\delta-e^{-h})e^{-79S^3} b^{3h/2-5}/(L+1)^3\). This and the upper bound prove the logarithmic statement.

## Limits

PROVED in the source is a different fixed-β SU(3) plaquette obstruction for a vacuum projection. This extension uses the electric split and a positive untwisted path measure. It gives no rank bound for arbitrary vectors inside blocks or optimized spectral subspaces. A narrow projected trace could still have the right pressure **difference** by cancellation of extensive losses. The constant 79 is deliberately crude. CITED background is the standard SU(2) character theory. The entropy and deletion arguments here are hand calculations.

## Tried on

- Yang–Mills mass gap (2026-12-26). CHECKED failure of small spin budgets for a relative-trace method. On the physical scaling with \(\log b=O(S^3)\), a total chord budget \(L'=o(h\sqrt b)\) retains vanishing trace by (1) and \(B\le2^h\binom{L'+3h}{3h}\). The same holds for a rectangular per-chord bound \(o(\sqrt b)\). A fixed cutoff already fails. ARGUED, test a proposed compression by checking whether it requires whole blocks or just a few directions inside them. The latter escapes this obstruction. Neither this resource bound nor its abelian counterpart gives a mass gap.
