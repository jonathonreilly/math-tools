---
name: Distinguishing parabolic cosets by distant translations
does: Recover a one-sided Bruhat comparison from equality of double-coset observations along fixed translations.
use_when: A parabolic observation forgets the left factor but a displacement in the fixed apartment is available.
kind: comparison
field: Affine flag varieties
status: proved
checked: Codex checked the simultaneous wall inequalities and the need for two comparisons
source: https://arxiv.org/pdf/2612.40249v1 §2.1 and Lemma 3.2 p. 9
found: 2026-12-26
---

## Statement

PROVED · Let \(F\) be a nonarchimedean local field with finite residue field, \(L\) its completed maximal unramified extension, \(\sigma\) Frobenius, \(G/F\) connected reductive. Use the reduced apartment of a maximal \(L\)-split torus defined over \(F\), a \(\sigma\)-stable base alcove \(\mathfrak a\), Iwahori \(I\) and extended affine Weyl group \(\widetilde W\). Let \(J\) be a \(\sigma\)-stable subset of simple affine reflections with finite \(W_J\), \(P=IW_JI\). Take \(\tau\) the length-zero representative of the component of a cocharacter translation, with a fixed normalizer lift. Put \(D=\{j:j^{-1}\tau\sigma(j)=\tau\}\).

Suppose \(g,h\in G(L)\) satisfy \(Pj^{-1}gP=Pj^{-1}hP\) for all \(j\in D\). If \(g\in IxP\), \(h\in IyP\) and \(x\mathfrak a\) contains a rational \(\tau\sigma\)-fixed point, then \(xW_J\le yW_J\) in quotient Bruhat order (compare minimal representatives).

## Why it works

Let \(e\) be the base barycenter, \(e'\) the fixed point. Take a large divisible \(m\) giving an affine Weyl translation \(t\) by \(m(e'-e)\) in the fixed group, using the fixed Weyl representatives of §2. CHECKED · For each wall \(\alpha(xe)<k<\alpha(e)\), \(\alpha(e')\le k\). Hence \(\alpha((vt)^{-1}e)=\alpha(v^{-1}e)+m\alpha(e-e')>k\) simultaneously for all \(v\in W_J\) by finiteness. Thus \(\ell(vtx)=\ell(vt)+\ell(x)\).

Take \(z\) maximal in \(W_Jt\) and \(y\) maximal in its right coset. The common translated double coset gives \(zx\le z*y\), where the Demazure product is the maximal element obtained by multiplying subwords. CITED · Length-additive cancellation in this inequality yields \(x\le y\).

## Limits

The fixed point on the first side yields one direction only. For equality one also needs a reverse comparison. I did not reprove the fixed-lift or Demazure theorems or check the full classification.

## Tried on

- Yang–Mills (2026-12-26) · ARGUED · No use seen. The argument needs discrete affine walls, a finite parabolic and access to every translated observation. A Wilson partition trace supplies none of these data.
