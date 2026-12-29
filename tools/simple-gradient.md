---
name: Simple factors from small gradient images
does: Force a simple irreducible factor throughout an annihilator system by excluding low-degree curves from a quadratic zero set.
use_when: A family of equal-degree forms satisfies common first- and second-order constant-coefficient equations.
kind: rigidity
field: Algebraic geometry
status: proved
checked: Codex · Checked both gradient arguments and a smaller sufficient curve cutoff by retaining the common factor of the partials.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Commuting-Division-Coefficient-Forms-and-the-Artinian-Eisenbud-Green-Harris-Conjecture-September-23-2026/paper.pdf §3.2, simple-factor lemma
found: 2026-12-27
---

## Statement

PROVED · Work geometrically in characteristic zero. Let $\dim U\ge3$, $b\ge2$, and $Q\subset\mathrm{Sym}\,U$ be a homogeneous ideal generated in degrees one and two. Suppose $V_+(Q)\subset\mathbb P(U^\vee)$ contains no integral curve of degree $\le b(b-1)$. Let $J\subset\mathrm{Sym}^b U$ contain $Q_b$ and have no projective base point. Every nonzero form $w(x)=\lambda(x^b)$ on $U$ with $\lambda(J)=0$ has at least one irreducible factor of multiplicity one. All assumptions and conclusions are after passage to algebraic closure.

CHECKED · It suffices to exclude curves through degree $t(t-1)$ with $t=\lfloor b/2\rfloor$. This smaller cutoff is a deduction here.

## Why it works

Each generator $q$ gives $q(\partial)w=0$ by polarization. For $w=p^r h$, $p$ irreducible, $r\ge2$, $p\nmid h$, the lowest possible power of $p$ in a quadratic equation has coefficient $r(r-1)h\,q(\nabla p)$ modulo $p$. For a linear equation it is $rh\,q(\nabla p)$. The projective gradient on $p=0$ therefore lands in $V_+(Q)$ generically. If it varies, take a plane section through a smooth point with one detected tangent and one transverse direction. Its component has degree at most $\deg p$, and the gradient uses forms of degree $\deg p-1$. Removing base points on the normalization bounds the image degree by their product. As $\deg p\le t$, this is excluded. Constancy and Euler's identity make $p$ linear.

If no factor is simple, write $w=c\prod_{i=1}^r L_i^{m_i}$ with distinct linear factors and $r\le t$. Each $q(\nabla L_i)=0$. Logarithmic differentiation gives $q(\nabla w/w)=0$ for quadratic $q$, since the individual second-derivative corrections are multiples of those zero values. The linear constraints also hold. This time use the **ambient** gradient. Divide all partials by $\prod L_i^{m_i-1}$. Their degree is $r-1$, so restriction to a line along which the map varies gives a curve of degree $\le r-1\le t(t-1)$. Thus the gradient is constant projectively and $w$ is a pure power. Its functional is scalar evaluation at a base point, a contradiction.

## Limits

This does not give squarefreeness. Higher-order equations need not detect a twice-repeated factor in this way. Characteristic zero is used for polarization, separability and the derivative coefficients. The cutoff improvement is a hand proof.

## Tried on

- Constraint spaces for power sums (2026-12-27) — PROVED application in §§3–4. CHECKED, the smaller cutoff can replace the uniform curve threshold here by taking its maximum over stages, with at least one for the cover lemma.
- Yang–Mills (2026-12-27) — ARGUED, no use seen. No analogous base-point-free quadratic annihilator of the transfer amplitudes has been identified.
