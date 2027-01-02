---
name: Tunnelling from a restricted transfer norm
does: Converts an operator-norm loss on a separating wall into exponentially small gaps in symmetry sectors.
use_when: A positive transfer is local in configuration space and a symmetry exchanges competing maxima of a local Gaussian approximation.
kind: counterexample
field: Lattice gauge theory and semiclassical analysis
status: proved
checked: CHECKED the transfer argument and the three-spatial-direction extension on paper at fixed size. No growing-box bound or Lean claim.
source: https://zenodo.org/records/25728166/files/switching-on-spatial-plaquettes-su2.pdf#page=11 · Rémondière v1.2, §7, Proposition 3, pp. 11–13. The criterion and four-dimensional adaptation are given here.
found: 2027-01-01
---

## Statement

**CHECKED · Criterion.** Let $B$ be a compact self-adjoint positive semidefinite integral operator with strictly positive symmetric kernel, simple top $r_0>0$ and unit positive top vector $\psi$. Suppose $k$ commuting measure-preserving involutions commute with $B$, and each flips one real $w_i$ while fixing the others. For each $i$ put $\chi_i=1_{\{|w_i|\le1/2\}}$ and $D_i=e^{a(1/2-|w_i|)_+}$, $a\to\infty$. Suppose at fixed $k$ for some fixed $0<\eta<1$ that
$$
 \|\chi_i B\chi_i\|\le(1-\eta)r_0,\quad
 \|D_iBD_i^{-1}-B\|\le\eta r_0/2,\quad
 \|B\,1_{\{|w_i(x)-w_i(y)|\ge1/2\}}\|\le C r_0 e^{-c a}.
$$
The last indicator multiplies the kernel. Every nontrivial sign character then has an eigenvalue $r$ with $-\log(r/r_0)\le C'e^{-c'a}$ for large $a$. If the $w_i$ and $\psi$ are invariant under an additional gauge action preserving the transfer, the trials lie in the physical subspace.

**PROVED · Source.** On an isotropic defining SU(2) Wilson lattice of fixed periodic spatial size $L=2n$, $4\mid n$, $n>0$, in three spacetime dimensions, the first three excited physical energies are at most $C_L e^{-c_L\sqrt\beta}$ for $\beta\ge1$.

## Why it works

**CHECKED.** Restrict $D_iB\psi=r_0 D_i\psi$ to the wall. The complement has $D_i=1$ and the wall resolvent norm is at most $2/(\eta r_0)$. Therefore $\|\chi_iD_i\psi\|$ is bounded and $\psi$ has norm $O(e^{-a/4})$ on the inner wall $|w_i|\le1/4$. Use the products $f$ of signs clipped from $4w_i$ into $[-1,1]$. They give orthogonal trial vectors $f\psi$ of norm $1-o(1)$. The Rayleigh loss is half the integral of $(f(x)-f(y))^2$ against $\psi(x)B(x,y)\psi(y)$. Either an endpoint is in an inner wall or one of the large jumps occurs. Apply the eigenvector equation at the wall and the kernel norm bound at a jump.

**CHECKED · Four spacetime dimensions.** On the same fixed side in three spatial directions take normalized electric convolution $K_\beta$ and $B=e^{-\beta V/2}K_\beta e^{-\beta V/2}$ with spatial Wilson action $V=\sum_p(1-\operatorname{ReTr} U_p/2)$. Take $w_i$ the half trace of a straight winding loop in each direction. Center flips on transverse planes supply the involutions. Electric increments have sub-Gaussian scaled chords. A cycle trace is Lipschitz in the sum of its link chords, giving both jump and conjugation bounds by Schur with $a=\kappa_L\sqrt\beta$.

For the norm loss, a flat field is gauge equivalent to constant diagonal transports with commuting holonomy angles $\theta$. In each color the linear face map has symbol $d\wedge$ with shifts $0,\pm2\theta/L$. Its square has two transverse eigenvalues $|d|^2$ at each nonzero shifted frequency. Thus with $g(z)=\operatorname{arsinh}(\sqrt z/2)$ and $\epsilon(p)=6-2\sum_i\cos p_i$ the negative log Gaussian norm equals
$$ 2\sum_{p\in(2\pi/L)(\mathbb Z/L)^3}\big[g(\epsilon(p))+2g(\epsilon(p+2\theta/L))\big]. $$
This comes from one-dimensional oscillator kernels with potential factors $e^{-zx^2/4}$ on both sides of standard Gaussian convolution. Its minimum occurs only for $\theta\in\pi\mathbb Z^3$. Indeed $g'$ is completely monotone and Fourier expansion of the heat terms gives positive weights on all $1-\cos(2j\cdot\theta)$ for $j\ne0$. A wall excludes those minima.

At fixed $L$, localize by a square partition of radius $\rho=\beta^{-2/5}$, losing $O_L((\beta\rho^2)^{-1})$ by Schur. In a chart at $b$ replace the face errors by their affine approximation $c_b+\Lambda_b\xi$ with relative quadratic loss $\beta^{-1/5}$ and action error $O_L(\beta^{6/5}\rho^4)=o(1)$. Extend the Gaussian upper bound to full space. Translation removes the range part of $c_b$. A nonflat limiting center gives zero in the limit. Compactness of the flat wall gives strict norm loss, while rescaled compact trial functions at identity give the matching lower bound on $r_0$. This gives the criterion with three flips, hence seven excited sectors. See the scan §28 for details.

## Limits

**CHECKED.** Constants depend on the spatial side. All trial characters are nontrivial. The argument supplies neither a soft neutral trial nor a bound at fixed physical volume.

## Tried on

- Yang–Mills mass gap (2027-01-01) · **CHECKED · Failed for uniform speed on fixed sections.** At time $t$ purity is bounded above by $(1+7e^{-tC_Le^{-c_L\sqrt\beta}})^{-1}$. A polynomial cooling time at isotropy is impossible for any fixed target purity above one half. The physical sections in the lane grow and the question there is open.
