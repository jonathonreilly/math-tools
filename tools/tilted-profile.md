---
name: Subharmonic logarithmic profiles under unbounded affine tilt
does: Recover a subharmonic limit from tilted planar wave mass and remove the affine slope with a summable mean error.
use_when: A scale estimate loses exactly one power because a large linear trend persists under subdivision.
kind: multiscale
field: Nodal geometry
status: proved
checked: Codex checked the two-dimensional trace, cancellation of the tilt factor, exceptional gradient argument and annulus count. The full Carleman estimate was not rederived.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Sharp-nodal-length-on-smooth-surfaces-September-23-2026/paper.pdf §2, logarithmic profiles and §3, affine correction
found: 2026-12-22
---

## Statement

**PROVED.** On a planar disk let real smooth $U_j,p_j$ solve $\Delta U_j+K_j^2p_jU_j=0$, $K_j\ge0$. Let $S_j\to+\infty$, $B_j\in\mathbb R^2$, $D_j=S_j+|B_j|$, $K_j=o(D_j)$, with $p_j$ locally uniformly bounded and $K_j^2\|\nabla p_j\|_\infty=o(S_jD_j)$ locally. Normalize $\mu_j=c_je^{-2B_j\cdot x}|U_j|^2dx$, $c_j>0$, to mass at most one. A subsequence admits an upper semicontinuous $V\le0$ such that for every continuous $f_j\to f$ locally uniformly,
\[
 \limsup_j(2S_j)^{-1}\log\int_F e^{2S_j f_j}d\mu_j\le\sup_F(V+f)
\]
for compact $F$, with the reverse liminf inequality on open sets. Every such profile is subharmonic or identically $-\infty$.

For a subharmonic $V\le0$ on $B_R$, $R=1000$, $\sup_{\bar B_1}V\ge-1$, subdivide the centered unit square into squares of side $\rho=1/A$, integer $A>10R$. At centers $y$ one can choose slopes $c_y$ with mean norm $\le C_R$ such that the mean of
$\sup_{\bar B_{R\rho}(y)}(V-c_y\cdot x)-\sup_{B_\rho(y)}(V-c_y\cdot x)$
is $\le C_R\rho^2(1+|\log\rho|)$.

## Why it works

**PROVED.** Diagonalize the exponential masses on a countable basis. At a strictly touching upper test $\chi$ with $\Delta\chi<0$, conjugate with $T=-B_j\cdot x-S_j\chi$. Off a possible exceptional gradient the Carleman gain is $\sqrt{S_j}D_j$. A cutoff error on an annulus costs $O(D_j)$ by weighted integration by parts. Cancel it before taking logarithms.

**CHECKED.** With $a$ the nonzero limiting normalized weight gradient and $H=-\chi''$, the transverse unit vector $e$ is unique up to sign. Hence $H(a,a)+|a|^2H(e,e)=|a|^2\operatorname{tr}H>0$. Subtract the exceptional slope. For a strictly touching quadratic at zero gradient, tilt by $-t e\cdot x$ along a negative eigenvector. At the new contact $e\cdot x\ge0$, so the gradient component is strictly negative.

For subdivision write $V=h+\int_{B_4}\log|x-z|\,d\nu$ on $B_3$ with $h$ harmonic, $\nu=\Delta V/(2\pi)$ there. The normalization bounds the mass and interior harmonic derivatives by submean and a cutoff. Take $\nabla h(y)$ plus the potential gradient from $|z-y|>2R\rho$. Compare the outer maximum with the inner **average**. Near atoms cost $O_R(1)$ since the disk mean of $\log|\cdot|$ at unit scale is at least $-1/2$. Far atoms cost $O_R(\rho^2/|y-z|^2)$. An annulus at radius $2^j\rho$ contains $O(4^j)$ centers, giving $O(\rho^2)$ mean cost per annulus.

## Limits

**ARGUED.** Higher dimensions lose the trace identity. The slope must be carried separately through the tree. Mean improvement does not imply uniform local doubling.

## Tried on

- **ARGUED · Yang–Mills (2026-12-22), no direct use.** A two-parameter pressure slice would need the planar wave equation or an equally strong subharmonicity input for its signed remainder. Convexity of the two extensive free energies separately gives no such sign for their difference.
