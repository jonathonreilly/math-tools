---
name: Positive dilation differences for a mixed Green kernel
does: Recover a strict Kelvin comparison at the fractional critical exponent by factoring the scaling derivative.
use_when: Two powers of a Laplacian break homogeneity and the sign of the rescaled kernel difference is unclear.
kind: comparison
field: Nonlocal elliptic equations
status: proved
checked: Codex checked the Fourier multiplier, limiting exponent and four-kernel sign.
source: https://arxiv.org/pdf/2612.37537v1 pp. 28–30, Proposition 3.4, (3.46)–(3.52)
found: 2026-12-31
---

## Statement

PROVED. Let $n\ge3$, $1/2\le s<1$, $d=n-2s$, and $Z$ be the radial Green kernel with Fourier multiplier $(|\xi|^2+|\xi|^{2s})^{-1}$, using symbol $|\xi|^2$ for $-\Delta$. Set $F_c(r)=c^d Z(cr)$. If $0<c_1<c_2$ then $F_{c_2}-F_{c_1}$ is strictly positive and nonincreasing on $r>0$. In particular for $0<a,b<1$, $0<r<t$,
$$F_1(r)-F_a(t)+F_b(t)-F_{ab}(r)>0.$$

## Why it works

CHECKED. The multiplier of $F_c$ is $(c^{2s-2}|\xi|^2+|\xi|^{2s})^{-1}$. Differentiate at one. With $\theta=1-s$, $\beta=4s-2$ this yields
$$\widehat{dZ+rZ'}=2\theta|\xi|^{-\beta}(1+|\xi|^{2\theta})^{-2}.$$
CITED positivity and radial decrease of the fractional heat kernel $P_t$ give those properties for $q=\int_0^\infty t e^{-t}P_t\,dt$. Convolve with the positive Riesz kernel of order $\beta$ (identity at zero). Radial decrease survives by overlap of balls. Integrate $c^{d-1}(dZ+rZ')(cr)$ in $c$. To get the displayed sign replace $(F_1-F_{ab})(r)$ by its lower bound at $t$, leaving two strictly positive increments. The application takes $a,b$ as inversion radius divided by each exterior point's radius.

## Limits

For $s<1/2$ the Riesz factor has negative order. The paper uses a separate simultaneous comparison of spheres there. I did not check the full continuation or regularity proof.

## Tried on

- Yang–Mills (2026-12-31). ARGUED, failed as a direct gap method. Already valid for a scalar massless resolvent. A Wilson application would first need a signed difference for an interacting, gauge-invariant observable that fails the abelian test.
- Lane–Emden system conjecture (2026-12-31). ARGUED, untested for a mixed-operator system. Test whether inversion leaves the two source powers with compatible signs. The homogeneous Laplacian alone loses the strict increment.
