---
name: Spherical sign test with one-sided harmonic cancellation
does: Turn an absolute gradient pairing into a cosine and equator operator with an explicit degree-four error constant.
use_when: An absolute value loses all cancellation but the two fields are built from even scalar functions on a sphere.
kind: bound
field: Spherical analysis and convex geometry
status: proved
checked: CHECKED by Codex, hemisphere signs, cross terms, multiplier recurrence and the final product inequality
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Pettys-projection-volume-conjecture-in-dimensions-at-least-four-September-24-2026/paper.pdf §§3 and 6, sign operator, tail estimate and pairing
found: 2026-12-26
---

## Statement

**PROVED** On the probability sphere \(S^{n-1},\ n\ge4\), let \(k>0,\ p=n-1,\ b=E|u_1|\), \(X_f(u)=f(u)u+\nabla_S f(u)/k\). For even \(C^1\) functions \(f,h\), or powers \(g^k\) of arbitrary norms, assume only \(f\) has zero degree-two projection. With \(Q\) retaining even degrees at least four,
\[
 b^{-1}E_{u,v}|X_f(u)\cdot X_h(v)|
 \ \ge\ b^{-1} E_{u,v}\operatorname{sgn}(u\cdot v) X_f(u)\cdot X_h(v)
 \ \ge\ Ef\, Eh-c\|Qf\|_2\|Qh\|_2,
\]
where \(u,v\) are independent, \(c=[1+4(n+2)(2/k+p/k^2)]/[(n+1)(n+3)]\). For \(f=g^k\), \(X_f=g^{k-1}\nabla g\) almost everywhere.

**PROVED** Consequently if two finite positive Borel measures \(\eta,\zeta\) of bounded spanning support on \(\mathbb R^n\) each satisfy \(\int h_M\,d\eta\ge(|M|/\kappa_n)^{1/n}\) and likewise for \(\zeta\) for every origin-symmetric convex body \(M\), then \(\iint|x\cdot y|d\eta d\zeta\ge b\). Here \(h_M\) is the support function and \(\kappa_n\) the unit ball volume. Equality requires a centered ellipsoid attaining equality in the first measure's constraint.

## Why it works

**CHECKED** With \(Ch=E_v|u\cdot v|h(v)/b\) and \(Ph\) the equatorial average normal to \(u\), the signed form divided by \(b\) is the pairing against \(C+(2p/k+p^2/k^2)(C-P)\). Indeed on the two hemispheres integration by parts against a fixed vector \(w\) sends \(\nabla_S f\cdot w\) to \(p f u\cdot w\) with the same sign weight, minus the equator average of \(f v\cdot w\) times \(pb\). The last factor follows by testing \(f=1,w=v\). In the double gradient term the first boundary term vanishes by tangency. The second supplies the subtraction of \(P\).

For \(\lambda_l=l(l+n-2)\), the jump in the derivative of absolute cosine yields \(C_l=pP_l/(p-\lambda_l)\). Averaging a homogeneous harmonic of degree \(2j\) over a Gaussian in \(u^\perp\) replaces its \(j\)-fold tangential Euclidean Laplacian by \((-1)^j\partial_u^{2j}\), giving \(P_{2j}=(-1)^j\prod_{i=1}^j(2i-1)/(p+2i-2)\). Thus \(C_4=-1/[(p+2)(p+4)]\) and \(C_{l+2}/C_l=-(l-1)/(l+p+2)\). The signed multipliers \(C_l(1+(2/k+p/k^2)\lambda_l)\) decrease in absolute value from degree four since
\[
 (l+p+2)\lambda_l-(l-1)\lambda_{l+2}
 =(p-1)l^2+(p^2-1)l+2(p+1)>0 .
\]
Use Cauchy on the tail. Smooth ambient approximations of norms have bounded gradients converging almost everywhere, so cancellation need only hold in the limit.

**PROVED** For the measure consequence choose \(k\) as in [norm-harmonics](norm-harmonics.md). Use [seminorm-position](seminorm-position.md) on the first measure and the inverse change on the second. For volume-normalized optimizing gauges \(g_i\), set \(t_i=Eg_i^{k-1},\ s_i=\int h_{L_i}d\eta_i/t_i,\ a_i=s_i Eg_i^k\) in these coordinates. Then \(a_i\ge s_i t_i\ge1\), and \(cs_i^2\|Qg_i^k\|^2\le a_i^2-1\). The lower bound divided by \(b\) is at least \(a_1a_2-\sqrt{(a_1^2-1)(a_2^2-1)}\ge1\), by squaring and subtracting to get \((a_1-a_2)^2\). Strictness forces \(a_i=1\) and constant gauges in equality.

## Limits

**CHECKED** The degree-two multiplier is nonzero. The tail constant cannot just be applied to the whole mean-zero part. A sign not tied to the spherical variables can also destroy the equator formula.

## Tried on

- **ARGUED** Yang–Mills (2026-12-26) · No direct use. SU(2) is a three-sphere, but the estimate is a lower bound for a very specific independent-field pairing. A reflection kernel coupling the two variables would change the multipliers. Check the degree-two block before any tail estimate.
- **PROVED** Projection volume (2026-12-26) · For a body of volume \(\kappa_n\), use the law of \(\nabla g_K(u)\) under \(g_K^{-n}d\sigma\) after translating zero inside. First variation and **CITED** Brunn–Minkowski give the constraint. Testing a segment gives \(h_{\Pi K}(y)=n\kappa_n E_{\eta_K}|x\cdot y|/2\). Pair with the analogous law for the normalized projection body and use \(n\kappa_n b/2=\kappa_{n-1}\). This yields \(|\Pi K|/|K|^{n-1}\ge\kappa_{n-1}^n\kappa_n^{2-n}\).
