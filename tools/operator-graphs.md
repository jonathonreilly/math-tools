---
name: Encoding many operators in abelian groups with a fixed target
does: Realizes equivariant homomorphisms as all abelian-group maps to one encoded free module, preserving its infinite cardinality.
use_when: An obstruction is easy to construct with auxiliary operators but must survive after forgetting those operators.
kind: construction
field: Infinite abelian groups and homotopy theory
status: proved
checked: CHECKED by Codex the p-adic scalar restriction, graph summands and recovery of each operator. Corner’s five-subgroup theorem is CITED. The final homotopy interpretation was not checked.
source: https://hexagonmath.org/pdf/2612.06486v1 §§6.3–6.4, PDF pp. 14–15, Lemma 6.4 and (6.1)
found: 2026-12-26
---

## Statement

PROVED using the CITED rigidity input below. Let \(\Lambda=\mathbb Z_{(p)}\) for a prime \(p\), \(\mu\) infinite, \(J\) a set of at most \(\mu\) named endomorphisms. Work with torsion-free \(\Lambda\)-modules carrying those operators and maps commuting with them. Fix any such \(M\) free of rank \(\mu\) over \(\Lambda\). There is an additive functor \(A\) into abelian groups such that \(|A(M)|=\mu\) and for all such sources \(N\)
\[
 \operatorname{Hom}_{\Lambda,J}(N,M)
 \xrightarrow{\ \sim\ }\operatorname{Hom}_{\mathbb Z}(A(N),A(M)),\qquad f\mapsto A(f).
\]
No freeness is required of \(N\).

## Why it works

CITED input (Corner, as stated on p. 14). A free abelian group \(F\) of rank \(\mu\) has summands \(U,U_0,\ldots,U_4\) with \(U\) of rank \(\mu\) and \(U_0\oplus U\) split in \(F\). Every \(\Lambda\)-map \(F\otimes N\to F\otimes M\) preserving the four \(U_i\) for \(1\le i\le4\) after tensoring, and sending \(U_0\otimes N\) into \((U_0\oplus U)\otimes M\), is \(1_F\otimes f\). Here the first tensor is over \(\mathbb Z\).

PROVED. Put \(B_N=F\otimes N,\ V_i(N)=U_i\otimes N\) for \(i>0\). Enlarge \(U_0\otimes N\) to \(V_0(N)\) by adding in \(U\otimes N\) the graphs
\(v_j\otimes x+v'_j\otimes j_Nx\), \(x\in N\), on disjoint pairs of basis vectors, one pair per operator. Each graph splits by projection onto its first coordinate.

Choose six \(p\)-adic integers \(\rho_*,\rho_0,\ldots,\rho_4\) algebraically independent over \(\mathbb Q\), possible successively by uncountability. Let \(H_*,H_i,H\) be the intersections with \(\mathbb Z_p\) of the rational spans of \((1,\rho_*)\), \((1,\rho_*,\rho_i)\), and all seven entries, respectively. Define inside \(B_N\otimes_\Lambda H\)
\[
 A(N)=B_N\otimes_\Lambda H_*+\sum_{i=0}^4 V_i(N)\otimes_\Lambda H_i .
\]
Torsion-free modules over this principal ideal domain are flat (CITED). The obvious induced maps define the functor, and the tags are countable, giving the cardinal bound with equality since \(B_M\) embeds.

CHECKED. Any additive map \(H_*\to H\) or \(H_i\to H\) is multiplication by an element of \(\Lambda\). The source intersects \(p^n\mathbb Z_p\) in its own \(p^n\)-multiple, so the map is continuous into \(\mathbb Z_p\). Integers are dense. A multiplier \(c\) has \(c,c\rho_*\in H\), forcing \(c\in\mathbb Q\cap\mathbb Z_p\) by independence. Apply this coordinatewise to an arbitrary group map \(A(N)\to A(M)\), using freeness of \(B_M\). On \(x\otimes h\) it must equal \(\phi(x)\otimes h\) on each allowed tag space. Only finitely many coordinates occur, seen at \(h=1\). The induced additive \(\phi\) is \(\Lambda\)-linear by unique division by denominators prime to \(p\). Reading the coefficient of \(\rho_i\) rationally and using that \(V_i(M)\) splits gives \(\phi(V_i(N))\subset V_i(M)\). Corner forces \(\phi=1_F\otimes f\), then the disjoint graph pairs force \(f j_N=j_M f\) separately for every \(j\). The value at tag one determines \(f\) uniquely.

## Limits

The scalar argument uses a free target. Fullness with arbitrary torsion-free targets does not follow. An additive functor preserves split exact sequences. For example, on nonempty ordinal tails \(S\) the sequence of constant functions, all functions \(S\to M\), differences on ordered pairs \(\xi<\eta\) in \(S\), and the cokernel of the difference map splits at the two images. Evaluate at the least element to remove constants, then read pairs starting at that element to recover the normalized function. These splittings justify the passage to \(A\) and contravariant Hom in (6.1), even though the chosen splittings need not commute with restriction. See [ultrafilter operators](ultrafilter-operators.md) for computing the resulting duals.

## Tried on

- Yang–Mills (2026-12-26) — ARGUED no use. This encodes exact commutation using discontinuous changes of algebraic category and supplies no control of operator norms, locality or positivity.
