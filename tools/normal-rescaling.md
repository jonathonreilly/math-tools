---
name: Rescale one normal coordinate per tensor factor
does: Extracts an irreducible interaction from a sequence converging to a product while retaining the full tangential dependence.
use_when: A small multilinear coupling disappears under a naive common scaling of all physical coordinates.
kind: multiscale
field: Multilinear algebra and quantum nonlocality
status: proved
checked: CHECKED by Codex for the centered decomposition, injectivity after restriction, strict decrease in factor count and a two-block example. Later Bell estimates not audited in full.
source: https://doi.org/10.5281/zenodo.25652736 §3 pp. 3–5 Lemma 3, equations (5)–(9)
found: 2026-12-26
---

## Statement

PROVED. Fix \(N\ge3,\ d_i\ge2\). Take unit complex tensors \(\psi_\ell\in\bigotimes_i\mathbb C^{d_i}\) having rank greater than one across every nontrivial bipartition, tending to a tensor of rank one across some cut. In unitary local bases evaluate on affine rows \(X_i=(1,q_i)\) by multilinearity. After a subsequence there are a partition into \(k\ge2\) blocks, nonzero scalar divisors \(d_\ell'\), and invertible blockwise local changes from the \(q_i\) to one normal \(z_B\) and all remaining coordinates \(w_B\) per block. The divided evaluations converge on bounded \(z\) and compact subsets of a nonempty regular open patch of \(w\), with every fixed order of derivatives, to
\[
 P(z,w)\in\mathbb C(w)[z_B:B\text{ a block}].
\]
It is multiaffine in the normals, irreducible over \(\mathbb C(w)\), with coefficient one on their product. Each \(\partial_{z_B}P\) is independent of \(w_B\). In original coordinates \(z_B\) is a block tensor evaluation. For a common \(s_\ell\downarrow0\) after subselection and each \(i\in B\),
\(\|D_{q_i}z_B\|\asymp1/s_\ell\), \(D_{q_i}w_B=\alpha_i D_{q_i}z_B+\beta_i\) with \(\|\alpha_i\|=o(1)\), \(\|\beta_i\|=O(1)\) there.

## Why it works

CHECKED. Start with one normal per site, choosing basis vectors whose full product coefficient survives. Normalize this coefficient to one. Keep a moving basis on each block consisting of its normal and functions affine in that normal tending to independent functions of the tangent variables alone. Let \(\phi_B\) extract the normal **basis coordinate**. Only in the limit is this necessarily polynomial coefficient extraction.

Factor the limiting polynomial over the tangent field. Multiaffinity gives disjoint sets of normal variables. Each monic factor \(U_J\) is the coefficient of the product outside its group \(J\), hence lives in that group's function space. Use \(\phi\) outside \(J\) to extract \(U_{J,\ell}\) at finite index. Split every grouped space into its span and the kernel of the grouped extractor \(\phi_J\). In the resulting tensor expansion the empty perturbation is the product of the extracted factors and every singleton perturbation vanishes. Each remaining term has a kernel tensor \(W_{S,\ell}\) on groups \(S\), times the extracted factors outside. At least one is nonzero by the input rank condition. In moving coefficient norms set
\[
 \lambda=\max_{|S|\ge2}\|W_{S,\ell}\|^{1/|S|}.
\]
It tends to zero. The scaled tensors \(W_{S,\ell}/\lambda^{|S|}\) have a simultaneous subsequential limit with a nonzero member.

In each group replace one child normal by \(z'_J=U_{J,\ell}/\lambda\), keeping every other coordinate. Solve the affine equation on a patch where its slope stays nonzero. The limiting kernel functions remain independent on \(U_J=0\). Indeed vanishing there forces divisibility by \(U_J\) by solving for that child and clearing denominators, using irreducibility. Multiaffine degrees leave only a tangent scalar as quotient. The zero top coefficient forces it to vanish. This injection survives tensor products since variables are disjoint. Choose a patch avoiding the zeros of all child derivatives by the same divisibility argument.

Divide by \(\lambda^{\#\text{groups}}\). Some interaction survives, while all terms missing just one normal are absent. Thus the new limit cannot factor into one monic linear factor per group. Its factor count drops. The retained functions and the new normal form the next basis, with derivative convergence from the rational inverse. In the derivative of \(U_{J,\ell}\) the old normal derivative has coefficient bounded away from zero plus a bounded remainder. At the first step use the original normal direction. Thereafter the normal derivative diverges, so the new scale is \(s\lambda\). Solving back for the old normal derivative gives the small \(\alpha_i\) for retained coordinates. At most \(N-1\) changes suffice.

## Limits

The charts, subsequences and scale are qualitative. Shrinking the regular patch is allowed. A scalar zero of a perturbation on one chosen ray can give the wrong order. CHECKED two-block example. For \(z_1z_2+\epsilon w_1w_2\) with \(\epsilon>0\), setting \(z_i=\sqrt\epsilon Z_i\) and dividing by \(\epsilon\) retains the interaction. Scaling both \(w_i\) as well gives a reducible limit.

## Tried on

- Yang–Mills (2026-12-26), ARGUED, no direct pressure estimate. One could look for the first coupling of nearly factorized boundary tensors at fixed truncation. A shrinking chart, complex change of basis or growing tensor dimension prevents the uniform positive estimate required here.
- Tensor border rank (2026-12-26), ARGUED, untested. Inspect degenerations near a product cut for interactions obscured by uniform rescaling. The first check is whether the chosen blockwise changes preserve the rank constraint in question. They need not act site by site.
