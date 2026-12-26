---
name: Extension across pair collisions
does: Lift compatible polynomial tensors off proper label sets and isolate their surjective part.
use_when: Pairwise difference coefficients lose exactly one order along planar diagonals.
kind: algebraic
field: Algebraic geometry and diagonal harmonics
status: proved
checked: CHECKED by Codex on two labels and the degree shifts in the two inductions
source: https://hexagonmath.org/2612.08312v1 §§2–3, especially §3.4, and https://hexagonmath.org/2612.08306v1 §§2–3
found: 2026-12-26
---

## Statement

PROVED in 08312, with a filtration version in 08306. Fix finite slots \(A\), nonempty labels \(K\), and \(R=\mathbb C[x_i,y_i:i\in K]\). For \(S\subset K\) (allow equality), let \(N(S)\) consist of tensors in \(R\otimes(\mathbb C^S)^{\otimes A}\) satisfying this rule for every distinct \(a,b\in S\). Change basis to \(e_a+e_b,e_a-e_b\), leaving all other vectors fixed. Every coefficient with \(d\ge2\) minus slots belongs to \((x_a-x_b,y_a-y_b)^{d-1}\).

For any \(E\subseteq K\), form degree \(j\) from the direct sum of \(N(K\setminus J)\) over \(j\)-subsets \(J\subseteq E\), with deletion of one more label (drop all words using it), signed by its insertion position in ordered \(J\). This complex is exact in **positive** degrees. Thus compatible facet data lift. At \(E=K\) the kernel in degree zero is precisely the tensors supported on surjections. Filtering \(N(K)\) by image size at least \(m\) gives graded piece \(\bigoplus_{|S|=m}N(S)_{\rm onto}\), with all unused coordinates still free.

## Why it works

PROVED. Separate two clusters by inverting cross differences. The complex factors and induction confines errors to the full diagonal. With fewer slots than points the surjective part vanishes. Deleting \(j<|K|\) points introduces \(2j\) free normal variables, raising local cohomological depth enough to kill the remaining degree-one error. With at least as many slots, on the Hilbert scheme augment each two-variable Koszul complex by the unit mapping into its last term. Near the punctual fibre the last map is onto. Each slot then lowers the top degree by one against fibre dimension \(|K|-1\). Expand the cones and apply graded Nakayama. The all-deleted term has degree \(|K|-|A|\), which may equal zero.

08306 instead detects surjections by regular extension in a cyclic vector \(v\). A word using \(i\) exactly \(r_i\) times contributes \(v_i^{r_i-1}\). Removing the poles identifies the deepest piece with covariants and gives a depth estimate. CITED inputs include Cohen–Macaulayness and fibre dimensions.

## Limits

CHECKED. With two labels and positive slot count, prescribed constant-word values \(p,q\) lift by putting \(((p+q)u+(p-q)v)/2\) in slot one and \(u\) elsewhere, with \(u=e_a+e_b,v=e_a-e_b\). Only one minus can occur. Requiring order \(d\) instead already fails for one slot and unequal constants. I checked the shifts \(k-j-1-|A|+j\) and \(m-1+2(k-m)\), not the geometric inputs or subsequent representation formulas.

## Tried on

- Yang–Mills (2026-12-26) — No clear use. Exact lifting gives no norm estimate on the lift. It is relevant to presentations of diagonal coinvariants with extra alphabets.
