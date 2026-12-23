---
name: Frobenius cost of a normal splitting field
does: Computes ordinary and Galois splitting indices from a reduction-injective inertia image.
use_when: A local good-reduction torsor is given by an unramified finite coefficient module.
kind: algebraic
field: Arithmetic geometry
status: proved
checked: Codex checked the commutator and the attaining subgroups
source: https://hexagonmath.org/2612.05856v1 §4.1, Lemma 4.1 (11–12)
found: 2026-12-22
---

## Statement

PROVED · Let \(F/\mathbb Q_p\) be finite, \(Y/F\) an abelian variety of good reduction and \(B\subset Y(\bar F)\) a finite Galois submodule with trivial inertia action. Represent a \(Y\)-torsor \(T\) by a continuous cocycle \(u:G_F\to B\). Assume reduction injective on \(C=u(I_F)\). Write \(s\) for the order of arithmetic Frobenius on \(C\) (one on zero). Then
\[
 \operatorname{per}T=\exp C,\quad \operatorname{ind}T=|C|,\quad
 \operatorname{ind}_{\rm Gal}T=s|C|.
\]
Indices are gcds of finite splitting degrees with the indicated restriction, attained here. An abelian splitting extension exists iff \(s=1\).

## Why it works

PROVED · Splitting over \(D\) means \(I_D\subset H=\ker(u|_{I_F})\). In one direction a coboundary reduces to zero on inertia. In the other, the unramified torsor extends by descent and has a point by CITED Lang and Hensel. Apply also to multiples of \(u\).

CHECKED · Inertia maps homomorphically and equivariantly to \(C\), so \(|C|\) divides the ramification index. For normal \(D/F\), \([\gamma,i]\in I_D\) for \(\gamma\in G_D,i\in I_F\), and its image is \((\gamma-1)u(i)\), forcing \(s\mid f(D/F)\). For abelian quotients this works for all \(\gamma\). Split \(G_F/H=C\rtimes\widehat{\mathbb Z}\) by a Frobenius lift. The subgroup \(0\rtimes a\widehat{\mathbb Z}\) realizes degree \(a|C|\) and is normal exactly for \(s\mid a\).

## Limits

Do not infer reduction injectivity on arbitrary torsion at residue characteristic. I did not verify the source's global construction of a common Jacobian with all required marked points.

## Tried on

- Yang–Mills (2026-12-22) · ARGUED · No use seen. A local Galois normality cost has no clear translation to Wilson finite-volume traces.
- Period–index questions for abelian varieties · ARGUED · Test whether specified local inertia data globalize on a fixed low-dimensional variety.
