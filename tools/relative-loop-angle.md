---
name: Testing what two individual Wilson traces omit
does: Exhibit infinitely many missing directions in a two-loop compression and detect them by a positive transfer block.
use_when: The recorded observables see separate conjugacy classes of loops that share a base point.
kind: counterexample
field: Compact group probability and lattice gauge theory
status: proved
checked: CHECKED by Codex by hand from product Haar measure and strict positivity on the gauge-invariant space
source: https://hexagonmath.org/2612.07015v1 §4, patch comparison as motivation only. Local derivation below using amplitude-patches.md and the Wilson action from the brief
found: 2026-12-26
---

## Statement

CHECKED local result. On a three-dimensional periodic spatial grid with each side at least three, give each positive link SU(2) probability Haar measure. Choose two edge-disjoint elementary plaquettes with common base vertex and ordered holonomies \(U,V\). Take the standard four-dimensional Wilson transfer \(T\) with common \(\beta>0\), normalized Haar and weight \(\exp(\beta(\operatorname{tr}U_p/2-1))\) per geometric plaquette. For any integer \(h\ge1\) form \(K=T^h/\sqrt{\operatorname{Tr}T^{2h}}\), and let \(\mu,A\) be the squared-row law and its normalized amplitude operator in [amplitude patches](amplitude-patches.md). Let \(P\) be conditional expectation given only \(\operatorname{tr}U,\operatorname{tr}V\). Then
\[
             (I-P)A(I-P)
\]
has infinite rank, even on gauge-invariant functions invariant under all spatial center flips. Its squared Hilbert–Schmidt norm is a strictly positive part of the mixed patch cost \(J\) for the reveal from the two traces to the full slice. The assertion also holds if one projects \(T^h\) onto the spatially center-invariant sector before normalizing.

## Why it works

CHECKED. Write \(U=(u_0,\mathbf u), V=(v_0,\mathbf v)\) as unit quaternions and
\[
 z=\frac{\operatorname{tr}(UV^{-1})-\operatorname{tr}(UV)}
 {4|\mathbf u|\,|\mathbf v|}.
\]
Set \(z=0\) at zero denominators. Under product Haar the two holonomies are independent Haar by disjointness. Given their scalar parts the axes are independent uniform sphere points, so \(z\) is uniform on \([-1,1]\). Simultaneous conjugation rotates both axes together. The two plaquettes are contractible, so \(z\) is also invariant under center flips across spatial cuts.

Here is why the actual transfer sees this coordinate. On a time step, split the spatial weight equally between the ends, calling its positive square root \(D\) as a multiplication operator. With identity temporal links, each temporal plaquette contributes the link convolution with \(w(g)=\exp(\beta(\operatorname{tr}g/2-1))\). Integrating the temporal links amounts to averaging one end over vertex gauges, since they enter each temporal plaquette as the two endpoint group elements. Thus \(T=P_g D C D P_g\), where \(C\) is the tensor product of those convolutions and \(P_g\) is the gauge projection. The two projections reduce to one since \(D,C\) commute with the vertex action. This transfer has a strictly positive continuous kernel. A center twist on both slices leaves it unchanged, so its projection to invariant states amounts to averaging positive kernels.

CITED Peter–Weyl and the SU(2) tensor product rule. The expansion of \(w\) is \(e^{-\beta}\sum_{n\ge0}(\beta/2)^n\chi_{1/2}^n/n!\). Tensor multiplicities are nonnegative. Spin \(j\) occurs at \(n=2j\), so every Fourier scalar is strictly positive. Consequently \(C\) has strictly positive quadratic form on every nonzero vector. On gauge-invariant vectors this passes to \(T\) by multiplication by \(D>0\), then to \(T^h\) by spectral calculus. It passes to the neutral restriction on neutral vectors. The slice law has strictly positive continuous density \(r\) relative to product Haar. The conjugating unitary is multiplication by \(\sqrt r\) and preserves the symmetries.

Therefore no nonconstant polynomial in \(z\) is measurable with respect to the two traces, also under \(\mu\), by equivalence of measures. The functions \(f_j=(I-P)z^j,\ j\ge1\), are linearly independent. Every nonzero finite combination has strictly positive compressed quadratic form. This forces infinite rank. Orthogonality of the patch differences gives the asserted positive cost.

## Limits

ARGUED. Strict positivity gives no uniform lower bound on the tail or on the error of a specific finite-rank surrogate. The statement concerns the two indicated observations. It does not assert blindness of a record containing mixed loops. The counterexample uses the ordinary Wilson operator at finite cutoff. Only the abstract Gram and scalar checks linked in the companion file are formalized.

## Tried on

- Yang–Mills (2026-12-26) — CHECKED, worked as a falsifier of exact two-trace sufficiency. Test first with \(f=(I-P)z\). The omitted squared cost is at least \(|\langle f,Af\rangle|^2/\|f\|^4>0\). Including \(\operatorname{tr}(UV)\) resolves \(z\) almost surely, so this particular objection disappears. In U(1) the individual conjugacy classes are the elements themselves and there is no relative conjugation angle. This is a nonabelian loss of information, not evidence of a gap.
