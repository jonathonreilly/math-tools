---
name: Seven crossing links smooth an SU(2) block average
does: Gives a bounded density for a normalized block average and continuous exact conditional measures from independent Haar links.
use_when: A Wilson integral fixes a coarse SU(2) field by shrinking balls and an inverse ball volume is being paid on every repaired face.
kind: bound
field: Lattice gauge theory and harmonic analysis
status: proved
checked: CHECKED the seven coefficients, spherical Fourier bound, disintegration and positivity by hand. The repair and numerical estimates of Review 144 remain external hypotheses.
source: Brown project, https://github.com/JesseBrown1980/yang-mills-4-dimensional-continum-proof/blob/78ee3638fd6da52f8c8688ec61c4dd19a9d06d43/docs/certificate-atlas/NOTE-YM4-VOL14C-SYMMETRIC-PATH-BLOCKING-20261124.md §1, https://github.com/JesseBrown1980/yang-mills-4-dimensional-continum-proof/blob/78ee3638fd6da52f8c8688ec61c4dd19a9d06d43/docs/certificate-atlas/NOTE-YM4-COULOMB-LOCALITY-20261227.md §1 and https://github.com/JesseBrown1980/yang-mills-4-dimensional-continum-proof/blob/78ee3638fd6da52f8c8688ec61c4dd19a9d06d43/docs/certificate-atlas/NOTE-YM4-FULL-MEASURE-R144-20270101.md §§1,6–7. The smoothing proof is derived here.
found: 2027-01-01
---

## Statement

**CHECKED.** On a finite periodic four-dimensional lattice of disjoint blocks of $3^4$ sites with even coarse sides at least four, use independent Haar probability on fine links. For neighbouring block centres $x,y=x+3e_\mu$, take the quaternion average $V$ of paths from $x$ to $x+z$, straight to $y+z$ and back to $y$, with $z$ uniform on $\{-1,0,1\}^4$ and independent uniform monotone shortest connectors inside the two blocks. Use one orientation per face.

For every fixed assignment of all internal links, $V/|V|$ has density at most $79\,361\,856$ relative to probability Haar, independently across faces. The value assigned at zero is immaterial. For every smooth weight on all fine links the joint coarse pushforward has a $C^2$ density in finite volume. With the positive Wilson weight this density is strictly positive everywhere. Integration against normalized Haar balls shrinking to a specified coarse field therefore gives a weak limit of the conditional probabilities at every such field.

## Why it works

**CHECKED.** Fix the internal links. Each of the 27 crossing variables $X$ appears linearly. Group the three longitudinal offsets for a fixed transverse offset. Offset zero transversely gives coefficient $3I/81$ in a rotated frame. Each of the six transverse unit offsets gives
$$
 81M=I+\tfrac14(I+A)(I+B)+\tfrac14(I+C)(I+D)
$$
after orthogonal changes of frame, with orthogonal $A,B,C,D$. For the middle longitudinal offset the connectors are unique. For each of the other two, one ordering at either end cancels the extra axial step against the middle segment or continues that segment. This gives the middle path. The other ordering inserts an orthogonal left or right multiplication. Independence of the two orderings gives the product. For unit $u$ set $a=u+A^\top u,\ b=u+Bu$. Then
$$
 \langle a,b\rangle=(\|a+b-u\|^2-1)/2\ge-1/2.
$$
Thus $\langle u,Mu\rangle\ge(1-1/8-1/8)/81=1/108$ in that frame. All seven smallest singular values are at least $1/108$.

The density of a coordinate of uniform $S^3$ is $2\sqrt{1-t^2}/\pi$ on $[-1,1]$. Its derivative has integral norm $4/\pi<2$. Integrate by parts once on each selected link. Independence bounds the characteristic function of $V$ by $\min(1,216/|\xi|)^7$. Fourier inversion in $\mathbb R^4$ gives a density at most
$$
 \frac{2\pi^2}{(2\pi)^4}\,216^4(1/4+1/3).
$$
The support has radius at most one. Radial integration for probability Haar multiplies this bound by $2\pi^2/4$.

For a smooth weight the same integration by parts gives a weight-dependent constant times $\prod_f(1+|\xi_f|)^{-7}$. In coordinates $(t,\sqrt{1-t^2}\,\omega)$ the derivative of the parametrization costs $(1-t^2)^{-1/2}$, canceled by the Haar factor. Mixed derivatives concern distinct links and are bounded before parametrization. This product is integrable even with two powers of the joint frequency. Invert and integrate radii face by face. Setting internal links to the identity and all crossings of a face to its prescribed group element gives a submersion by varying the central crossing independently for each face. Positive weight gives positive density. Smooth test functions times the weight give the numerator of the conditional law. Uniform approximation extends convergence to continuous tests. The radial density also excludes mass at radius zero in the limiting law.

## Limits

**CHECKED.** The uniform numerical bound applies to one Haar average with internals fixed. The weighted smoothness constant may grow with volume and coupling. The link count, connector weights, independent choices and disjoint faces are essential to this proof. The marginal density estimate pays no price for the radius of the conditioning ball. It does not control the induced action through many blocking steps.

## Tried on

- **Yang–Mills, 2027-01-01 · CHECKED.** After the action comparison of Review 144 §6 the inner crossing links occur only in the normalized conditioning kernels. Each such integral now costs at most the displayed constant. The matched lower integral pays at worst the inverse Haar ball fraction for radius $\min(\eta,10^{-4}/\beta)$ inside $\eta$. This cost stays bounded as $\eta\downarrow0$. **ARGUED.** The transfer to the full one-step estimate requires the source's repair and Jacobian bounds. Test the connector rule and residual dependence on inner links first. The physical-scale bound remains open.
