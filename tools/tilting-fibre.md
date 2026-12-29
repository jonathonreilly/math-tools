---
name: Recovering a unipotent fibre by equivariant jets
does: Turn an arbitrary elementary abelian representation into the restriction of a tilting module after one Steinberg tensor factor.
use_when: A bundle on a punctured orbit has a fixed-point extension and its jet obstructions can be killed.
kind: construction
field: Modular representation theory
status: proved
checked: Codex checked coalgebra interpolation, the degree bound, the torus correction and descent of the isomorphism.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Fiber-functors-for-finite-symmetric-tensor-categories-in-positive-characteristic-September-24-2026/paper.pdf §3, bounded origin and comparison with a tilting origin fibre
found: 2026-12-28
---

## Statement

**PROVED.** Over an algebraically closed field \(k\) of characteristic \(p>0\), let \(G=SL_2(k)\), \(V=k^2\), \(U\) upper unitriangular. A \(G\)-equivariant vector bundle \(\mathcal N\) on \(V\) with tilting origin fibre \(T\) satisfies \(\mathcal N_{(1,0)}\simeq T|_U\) as rational \(U\)-modules. Tilting means admitting both Weyl and costandard filtrations.

In particular, for any embedding of \(E=(\mathbb Z/p)^r,\ r\ge1\), into \(U\), write \(R\) for restriction. For every finite dimensional \(kE\)-module \(D\) there is a tilting \(G\)-module \(T\) with
\(R(T)\simeq R(L(p^{r-1}-1))\otimes D\), where \(L(h)\) is the simple of highest weight \(h\).

## Why it works

Evaluation on the \(q=p^r\) embedded parameters identifies polynomials of degree \(<q\) with functions on \(E\) as coalgebras. Indeed \(f(t+s)\) has degrees below \(q\) separately, and interpolation is bijective. Transport the coaction to get a \(U\)-module. Form its associated bundle on \(G/U=V\setminus0\). A coherent extension followed by double dual is locally free on the regular surface. Extend the action and its inverse uniquely across codimension two.

The \(U\)-action on every nonzero fibre of the fixed line has parameter degree below \(q\) by torus scaling, hence also at the origin by vanishing of higher coefficients. A simple \(L(h)\) has degree exactly \(h\) by the base-\(p\) tensor product formula. The bounded-weight tilting lemma then makes the origin tilting after the indicated Steinberg tensor.

For any such tilting origin the order-\(j\) jet kernel is \(\operatorname{Sym}^j(V^*)\otimes T\). Its good filtration kills \(\operatorname{Ext}^1_G(T,-)\). Lift the identity compatibly at each order and extend scalars, obtaining isomorphisms by Nakayama. Restrict to the fixed line and pass to \(k((x))\), giving an intertwiner \(\varphi:T\to\mathcal N_{xe_1}\) there.

**CHECKED.** Transport by \(h=\operatorname{diag}(x,x^{-1})\) changes \(u(t)\) to \(u(x^2t)\). If \(b_h\) is bundle transport, \(b_h^{-1}\varphi\rho_T(h)\) cancels that change. The intertwiner equations are finite and linear over \(k\). Their solution space has a determinant polynomial nonzero over the extension, hence nonzero somewhere over infinite \(k\).

## Limits

**CITED.** Reflexive extension, Donkin's tilting theorem and standard–costandard Ext vanishing were not rebuilt. Interpolation is not multiplicative. The argument needs neither a tensor-compatible lift nor algebraization of the formal isomorphism on the plane. In dimension three a reflexive extension need not be locally free.

## Tried on

- **Yang–Mills (2026-12-28), no use seen.** Even equality of character modules after tensoring gives no norm control. The unipotent subgroup and positive-characteristic Steinberg factor have no direct counterpart in compact SU(2).
