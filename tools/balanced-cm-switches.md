---
name: Contracting four-slot switches for CM tensors
does: Build arbitrary balanced embedding tensors from surface tests of elementary switches through auxiliary factors.
use_when: Monomial balance holds at every conjugate and intermediate labels can live on different varieties.
kind: algebraic
field: Complex multiplication and algebraic cycles
status: proved
checked: CHECKED by Codex on the switch count, pairing, two Koszul signs, scalar descent and codimensions.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/The-rational-Hodge-conjecture-for-CM-abelian-varieties-October-6-2026/paper.pdf §§2.2–2.3, 3 and 7
found: 2026-12-26
---

## Statement

PROVED. Fix a Galois CM field $E$ of degree $2s$, $G=\mathrm{Gal}(E/\mathbb Q)$ and complex conjugation $c$. Each $v:G\to\{\pm1\}$ with $v(cg)=-v(g)$ gives the rational weight-one structure $U(v)=E$ with embedding line $U(v)_g$ holomorphic exactly for $v(g)=1$. It is $H^1$ of a CM abelian variety $B(v)$ by a trace polarization and the Riemann criterion. Algebraic here means in the rational cycle span extended to $\overline{\mathbb Q}$ in Betti cohomology.

To obtain rational algebraicity for every complex CM abelian variety whose degree-one CM fields split in $E$, it suffices to pass the following test for each $v_1+v_2=v_3+v_4$ with $v_i(1)=1$ and $s\ge2$. Put $\lambda=(1,1,c,c)$. On one smooth connected projective complex surface $S$ find $\eta_i$ in the complex span of $h_i(U(v_i)_{\lambda_i})$ over rational Hodge maps $h_i:U(v_i)\to H^1(S,\mathbb Q)$, with $\int_S\eta_1\eta_2\eta_3\eta_4\ne0$. The paper constructs these witnesses in §§4–7. CITED antecedents include Hazama's four-label reduction.

## Why it works

PROVED. Expand the period to one nonzero term on algebraic Betti generators $\alpha_i$. Clearing denominators realizes the four maps by morphisms $f_i:S\to B(v_i)$ via the Albanese. Their joint pushforward $Z=f_*[S]$ tests the desired line. On separate copies choose nonzero $\beta_i$ on the opposite lines. Each $\alpha_i\otimes\beta_i$ is a divisor combination by scalar descent and CITED Lefschetz $(1,1)$ since **all** scalar conjugates have that type. Multiply $Z$ by these four kernels and integrate over the old product. Six odd crossings give sign $+1$, leaving the nonzero period times $\bigotimes\beta_i$ in codimension $(4s-2)+4-4s=2$. Conjugate to recover the original line. If no coordinate has both first signs positive, both pairs are opposite and already divisorial. Otherwise translate that coordinate to the identity. For $s=1$ normalized rows coincide.

A supported degree-$2p$ exterior monomial of a rational Hodge class has signs summing to zero at every conjugate. Negate the last $p$ rows to make two lists with equal column totals. Pair opposite mismatches in each column and interchange entries there and in the conjugate column. Keep repeated copies separate. Join changed rows by the four-slot tensor, unchanged ones by conjugate pairs.

CHECKED. Each step corrects exactly two mismatches on representatives, so their initial Hamming distance divided by two is the exact count for this algorithm. Compose by pairing the middle $c,1$ lines on each $B$ against $\ell^{s-1}$ for any ample $\ell$. They are conjugate up to scalar, hence pair nontrivially by Hodge–Riemann. Regrouping gives $(-1)^{p(p-1)/2}$, with codimension $2p+p(s-1)-ps=p$. A line map between equal complete types, zero elsewhere, is Hodge in every conjugate. Trace against a dual field basis therefore writes it in the extended rational Hodge Hom space. Transfer the endpoint lines back by these degree-one maps, pull to the diagonal and descend by rational linear algebra.

## Limits

This uses products, pushforwards and auxiliary types. It gives no ring-generation assertion on one fixed power and no lower bound on the pairing. I did not independently reconstruct the theta or crystalline inputs.

## Tried on

- Hodge conjecture for general abelian varieties (2026-12-26). ARGUED first test whether the invariant tensors split into lines with the stated transfer property. A higher-dimensional irreducible factor breaks this reduction.
- Yang–Mills (2026-12-26). ARGUED the column interchange is a candidate way to organize replica seams. The proof uses only nonvanishing. Even overlaps $1-\delta$ per step give an uncontrolled loss over a growing seam. Independent scalar labels also work for U(1). No quantitative transfer established.
