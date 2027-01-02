---
name: Lifting small sphere motions with a radial correction
does: Split off a sphere as a bi-Lipschitz factor when a derivative has a possible radial defect.
use_when: An ambient perturbation controls tangent directions uniformly but can lose the normal direction near a norm boundary.
kind: construction
field: Banach space geometry
status: proved
checked: Assistant checked the contraction estimates and both signs in the inverse argument
source: https://arxiv.org/pdf/2612.36990 Lemma 2.7 equations (2.8)–(2.9) pp. 7–8 with Lemma 2.4 and Proposition 2.6 pp. 3–7
found: 2026-12-29
---

## Statement

PROVED. Let \(X=\ell_p(\mathbb N;\mathbb R)\), \(1<p<\infty,\ p\ne2\), with closed unit ball \(B\) and sphere \(S\). Put \(\Phi(x)=\|x\|^p/p,\ j=D\Phi\). Let \(E\) be a real Banach space, \(Z:E\to B\) Lipschitz with uniformly continuous Fréchet derivative. Let \(G:E\times(\tfrac14B)\to E\) satisfy \(G(h,0)=0\), have bounded partial derivative in \(b\) uniformly continuous in \(b\) near zero uniformly in \(h\), and \(\mathrm{Lip}_hG(\cdot,b)\to0\) as \(b\to0\). Set \(r=\|Z(h)\|,\ \rho=\max(r,1/5),\ a=Z(h)/\rho\). Take \(\chi=0\) through \(2/5\), \(1\) from \(4/5\) on, affine between. If
\[
 M_h=DZ(h)D_bG(h,0)+\chi(r)a\otimes j(a):X\to X
\]
has an inverse with uniformly bounded norm for every \(h\), then \(E\) is bi-Lipschitz to \(S\times Y\) for some nonempty closed \(Y\subset E\), with the maximum metric.

## Why it works

PROVED / CHECKED. For fixed small \(d\in X\) solve
\[
 Z(h+G(h,b))-Z(h)+\chi(r)(\Phi(a+b)-\Phi(a))(a+d)=\rho d .
\]
The derivative in \(b\) is uniformly close to \(M_h\) for small \(b,d\). Subtract \(M_h^{-1}\) times the residual from \(b\) to get a contraction on a fixed small ball, so \(\|b\|=O(\|d\|)\). The left side is uniformly bounded below in differences of \(b\). For fixed \(b,d\) its Lipschitz constant in \(h\) tends to zero with \(b\), by freezing the increment and integrating the derivative difference of \(Z\) or \(\Phi\), then paying \(\mathrm{Lip}(Z)\mathrm{Lip}_hG\) for unfreezing. Hence the solution has \(\mathrm{Lip}_h b=o(1)\) and bounded \(\mathrm{Lip}_d b\). For fixed \(d\), \(H_d h=h+G(h,b)\) is identity plus a contraction, jointly Lipschitz with its inverse in point and parameter. It gives \(Z(H_d h)=\sigma(a+d)\) with \(\sigma=\rho-\chi(r)(\Phi(a+b)-\Phi(a))\ge1/5\), equality exactly for \(r\le1/5\).

CHECKED. For a small uniform displacement \(L:B\to B\), bi-Lipschitz onto with \(L(S)=S\), set \(d=L(a)-a\). The lifted point \(h'=H_d h\) has \(a'=a(h')=L(a)\). For inversion set \(v=L^{-1}(a'),\ d=a'-v,\ h=H_d^{-1}h'\). Then \(a(h)=v+(\lambda-1)a'\) where \(\lambda=\rho(h')/\sigma\). If \(\lambda>1\) then \(a',v\in S\) and \(j(v)a'>0\), impossible in \(B\). If \(\lambda<1\) then \(\sigma>1/5,\ \|a(h)\|=1\), yet \(a(h)=\lambda v+(1-\lambda)(v-a')\) has norm less than one. Thus the formula inverts the lift even without a small Lipschitz norm for \(L-\mathrm{id}\).

PROVED in earlier steps of the paper. Use the bi-Lipschitz chart \(F:B\to S\times B\) taking \(S\) onto \(S\times S\). Put \(P=\pi_1Fa\). Subdivide the jointly Lipschitz sphere motions from (2.4) that take a fixed \(e\) to \(x\), conjugating each increment times the identity by \(F\) to obtain \(L\). Composing lifts gives \(U_x\) carrying \(P^{-1}(e)\) to \(P^{-1}(x)\), jointly Lipschitz in both directions. Now \(h\mapsto(P(h),U_{P(h)}^{-1}h)\) has inverse \((x,y)\mapsto U_x y\).

## Limits

ARGUED. Uniform invertibility after the correction is essential to this proof. Pointwise nonsingularity alone cannot fix a common lift radius. I did not audit the full shell construction of \(F\) or all tail derivative estimates used for the paper's specific \(Z\).

## Tried on

- Yang–Mills (2026-12-29) — ARGUED, no direct use. A proposed splitting of fields by a collective coordinate would first need a uniform right inverse modulo the radial direction. Extra zero modes already defeat the hypothesis. A bi-Lipschitz splitting also gives no uniform control of field measure densities.
