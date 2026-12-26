---
name: Sharp jet tests on finite torus subgroups
does: Converts a tuned projection width into simultaneous injectivity for every dilation at the volume threshold.
use_when: A triangular monomial support can vary continuously but the required number of points is an arbitrary integer.
kind: algebraic
field: Algebraic geometry
status: proved
checked: Codex checked the extremal slice bound, character projection and primitive direction construction by hand.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Maximal-Seshadri-Constants-on-Arbitrary-Polarized-Surfaces-September-23-2026/main.pdf §3, diagonal compression, and §4.1–4.3
found: 2026-12-26
---

## Statement

**PROVED.** Let $P\subset\mathbb R^2$ be a triangle of area $H/2>0$, $r$ a positive integer. If $\det(u,\cdot)$ has range of length $\sqrt{rH}$ on $P$ for primitive $u\in\mathbb Z^2$, complete $(u,v)$ to determinant one. Write $\chi_a(z)=z_1^{a_1}z_2^{a_2}$. The subgroup $\chi_u=1,\ \chi_v^r=1$ of $(\mathbb C^*)^2$ consists of $r$ points. For all positive integers $k,m$ with $m>k\sqrt{H/r}$, a Laurent polynomial supported in $kP$ vanishing to order at least $m$ on that subgroup is zero.

## Why it works

Average translates against each character. A surviving coset modulo $\mathbb Zu+\mathbb Zrv$ can be shifted by a unit monomial and expressed in $(\chi_u,\chi_v^r)$, locally invertible at identity. In these coordinates the exponent triangle has height $\rho=k\sqrt{H/r}$ and area $\rho^2/2$. Its widest row has length $\rho$ and heights with width at least $e$ span $\rho-e$ by linear slicing. Remove the largest common $(U-1)^e$ from the rows. Each occupied row needed span at least $e$, and the nonzero quotient at $U=1$ now has vertical span at most $\rho-e$. Its vanishing order bounds the quotient order from above.

**CHECKED** tuning. For vertices $(-b,0),(a,0),(0,1/d)$ with $d>0$, $a+b=W=dH$ and $a\in(a_0,W)$, $0<a_0<W$, put $R=\sqrt{rH}$. Choose the largest power of two $j\le R/(2W)$ when it exists. If $dj(W-a_0)>2$, take any odd $i$ between $d(R-jW)$ and $d(R-ja_0)$. Then $u=(i,j)$ is primitive and $a=(R-i/d)/j$ works since $i/d-jb=R-jW>0$.

## Limits

Strict inequality is needed. The power map and character averaging require care in characteristic dividing $r$. The surface passage uses an integral nodal divisor, bounds the two branch orders by intersection, then compresses diagonal slices. I did not audit the global nefness argument.

## Tried on

- Yang–Mills (2026-12-26) — **ARGUED, failed as a spectral bound.** Fourier separation on a torus works for the abelian control and gives rank without norm estimates.
- SHGH (2026-12-26) — **ARGUED, untested.** Try a subgroup specialization for homogeneous systems. For a fixed integral triangle the required irrational width is impossible, so check shape freedom first.

