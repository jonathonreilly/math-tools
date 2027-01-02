---
name: Zero counts and all response derivatives from real magnetic scaling
does: Recovers a scaled zero measure and analytic convergence of the equation of state from pointwise positive-field data.
use_when: The pressure has a Lee–Yang representation and real power-law scaling is known without any derivative estimates.
kind: comparison
field: Statistical mechanics
status: proved
checked: CHECKED by Codex — normalization of the transform, compactification, mass at infinity and derivative limit by hand
source: https://github.com/david44hello/paper_3d-ising-magnetic-mass-gap/blob/14b1891ffa4ef98c8f511a0575a574c5c429c010/paper/3d_ising_magnetic_mass_gap_v3.pdf Theorem 1.3, §§7.2–7.3, pp. 15–16, equations (7.1)–(7.2)
found: 2026-12-26
---

## Statement

PROVED as an implication. Let $\mu$ be a probability on $[0,1]$ and for real $h>0$ let
$$m(h)=\sinh h\cosh h\int\frac{d\mu(x)}{\sinh^2 h+x}.$$
Suppose $s_R\to\infty$, $b_R=R^3/s_R>0$, and $b_Rm(t/s_R)\to Mt^p$ for every real $t>0$, where $M>0$, $0<p<1$. Write $\alpha=(1+p)/2$. Then for each $u>0$,
$$R^3\mu([0,u/s_R^2])\longrightarrow \frac{M\sin(\pi\alpha)}{\pi\alpha}u^\alpha.$$
The response convergence holds locally uniformly for $t>0$ with every derivative in $t$. In the paper $m$ is the magnetization, $\mu$ counts zeros per site with multiplicities at $x=\sin^2\theta$ for fields $i\theta$ modulo $i\pi$, and the real scaling uses CITED critical inputs.

## Why it works

CHECKED. Pairing reciprocal zeros gives a pressure difference $\tfrac12\int\log(1+\sinh^2 h/x)\,d\mu$ in finite volume. Differentiate before passing to the thermodynamic limit to avoid the singular logarithm. Put $\nu_R=R^3(x\mapsto s_R^2x)_*\mu$. At $z>0$ its Stieltjes transform is
$$S_R(z)=\frac{b_Rm(\operatorname{arsinh}(\sqrt z/s_R))}{\sqrt z\sqrt{1+z/s_R^2}}\to Mz^{\alpha-1}.$$
Indeed $m(h)/(\sinh h\cosh h)$ is decreasing, so fixed nearby values of $t$ squeeze the moving argument after division by $s_R\sinh(t/s_R)\cosh(t/s_R)$. This also avoids assuming monotonicity of $m$ in the abstract version.

The finite measures $d\lambda_R=d\nu_R/(1+x)$ on $[0,\infty]$ have bounded mass $S_R(1)$. The kernels $(1+x)/(z+x)$ become $1/(1+(z-1)y)$ for $y=1/(1+x)$. Expansion near 1 determines all moments including the zeroth. CITED beta integral gives the unique limit
$$d\lambda=\frac{M\sin(\pi\alpha)}{\pi}\frac{x^{\alpha-1}}{1+x}\,dx.$$
Its total is $M$, leaving no atom at infinity. Undo the weight on $[0,u]$. The same continuous kernels form a compact family in the uniform norm for $z$ in any compact subset of the slit plane. Thus the transforms converge there uniformly. Substitute $z=s_R^2\sinh^2(t/s_R)$ and multiply by $s_R\sinh(t/s_R)\cosh(t/s_R)$. Cauchy's formula gives all derivatives on neighborhoods of positive real intervals.

## Limits

CHECKED. The restriction $\alpha<1$ matters. For $\mu=\delta_1$ and $s_R=R^{3/2}$ the response is $\tanh h$ and $p=1$, but the weighted limiting mass sits at infinity. There is no statement about the first zero of an individual finite box. I did not check the cited scaling-limit construction.

## Tried on

- Yang–Mills (2026-12-26) · ARGUED. No direct gap estimate. A positive spectral transform might reveal weight accumulating at zero, but scaling alone misses a softer component of vanishing weight. No Lee–Yang law for the Wilson coupling is assumed.
- Three-dimensional Ising critical exponents (2026-12-26) · ARGUED, open. Invert a proposed zero count to test a proposed magnetic exponent. A nonvanishing weighted tail at infinity invalidates reversal based on counts on compact intervals alone. This does not determine the spin dimension.
