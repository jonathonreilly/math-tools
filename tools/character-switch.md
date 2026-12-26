---
name: Integral character switching on a slit torus
does: Construct a rank-two family with a three-step chain of residual congruences and explicit geometric shears.
use_when: One must change the residual prime even through a character group of order divisible by it.
kind: construction
field: Arithmetic geometry
status: proved
checked: CHECKED by reader the divisor, basis criterion, congruences and simultaneous trace test. Comparison and degeneration theorems taken as inputs.
source: §3 cover https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Modularity-of-elliptic-curves-over-imaginary-quadratic-fields-October-4-2026/paper.pdf | https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Modularity-of-elliptic-curves-over-imaginary-quadratic-fields-October-4-2026/build/sections/geometry.tex#L10-L84 | §4 integral basis https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Modularity-of-elliptic-curves-over-imaginary-quadratic-fields-October-4-2026/paper.pdf | https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Modularity-of-elliptic-curves-over-imaginary-quadratic-fields-October-4-2026/build/sections/monodromy.tex#L60-L95 | §4 two shears https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Modularity-of-elliptic-curves-over-imaginary-quadratic-fields-October-4-2026/paper.pdf | https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Modularity-of-elliptic-curves-over-imaginary-quadratic-fields-October-4-2026/build/sections/monodromy.tex#L104-L211 | §5 character evaluation https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Modularity-of-elliptic-curves-over-imaginary-quadratic-fields-October-4-2026/paper.pdf | https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Modularity-of-elliptic-curves-over-imaginary-quadratic-fields-October-4-2026/build/sections/systems.tex#L144-L280 | §8 trace test https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Modularity-of-elliptic-curves-over-imaginary-quadratic-fields-October-4-2026/paper.pdf | https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Modularity-of-elliptic-curves-over-imaginary-quadratic-fields-October-4-2026/build/sections/residual.tex#L13-L80
found: 2026-12-26
---

## Statement

PROVED · Let \(K\) be a number field, \(E:y^2=h(x)\) with \(h\) a separable cubic, \(n=3p\) for a prime \(p>100\), \(F=K(\mu_n)\). For \(t\in K,\ h(t)\ne0\) put \(B_t:h(t)y^2=h(x), R=(t,1), S=nR\). On the smooth open where \(O,\pm R,\pm S\) are distinct, normalize
\[
 C_m:\quad Y^m=f(Z),\quad \mathrm{div}(f)=(S)-(-S)-n(R)+n(-R),\qquad f(O)=1
\]
for each \(m>1\) dividing \(n\). This gives genus \(m\). Write \(u\) for a generating rotation of \(Y\), \(w(Z,Y)=(-Z,Y^{-1})\). For every prime \(\ell\), \(H^1_{\rm et}(C_{n,\bar F},\mathbb Z_\ell)\) is free of rank two over \(\mathbb Z_\ell[\mu_n]\). The \(G_F\)-action commutes with that ring. Tensor along an \(\ell\)-adic character into an integer ring containing its values. The resulting lattices agree modulo the maximal ideal whenever the characters do. In particular for \(\eta,\psi\) of orders \(3,p\) and \(\chi=\eta\psi\) the residual identifications run
\[
 \eta \ \overset{p}{\sim}\ \chi \ \overset{3}{\sim}\ \psi \ \overset{p}{\sim}\ 1.
\]
The end systems in characteristic zero are \(H^1\) of \({\rm Jac}(C_3/\langle w\rangle)\) and \(B_t\), respectively. Use semisimplifications when changing lattices. For \((m,\ell)=(3,p),(3,5),(p,3)\) all nontrivial character spaces of \(C_m\) in characteristic \(\ell\) are geometrically absolutely irreducible. For each pair one geometric element has distinct eigenvalues on every such space.

## Why it works

CHECKED · The divisor sums to \(2S-2nR=0\) in the elliptic group. Normalization at \(O\) gives \(f(-Z)f(Z)=1\). Only \(\pm S\) ramify, fully, giving genus \(m\). PROVED · Pull back by \(t=x(R)\) to a constant torus. Near \(R=O\) the cover outside a small slit between \(\pm S\) has \(m\) sheets. In each lift a symplectic pair \(a_i,b_i\). The intersection matrix is unimodular of full rank, hence an integral basis permuted by rotation. Move the slit along each of the two period directions until the ends collide. In the same basis the collapsing classes are consecutive differences \(a_i-a_{i+1}\) or \(b_i-b_{i+1}\) up to signs. CITED · Picard–Lefschetz gives opposite shears with coefficients \(\pm(2-u-u^{-1})\).

CHECKED · At \(\lambda\ne1\), \(c=2-\lambda-\lambda^{-1}=-(\lambda-1)^2/\lambda\ne0\), so the two fixed lines differ. The product of the first shear and the \(k\)th power of the second has trace \(2\pm kc^2\) and determinant one. At order three take \(k=2\), giving \(20\) or \(-16\), avoiding \(\pm2\) modulo 5 and \(p\). At order \(p\) take \(k=1\). A failure in characteristic three forces a polynomial of degree at most four over \(\mathbb F_3\), impossible since \(p>3^4-1\). For the congruences tensoring again with the residue field depends only on the reduced character. The \(\ell\)-power roots reduce to one.

## Limits

CHECKED · Projecting with \(1/n\) would lose precisely the primes in the chain. Freeness concerns the rotation module. Individual specializations may lose geometric image. I did not independently reconstruct the common transport of the two slits or check the automorphy lifting inputs.

## Tried on

- Yang–Mills (2026-12-26) · CHECKED, failed as a uniform estimate for cyclic translations. At \(\lambda=e^{2\pi i/m}\) the nonzero coefficient is \(4\sin^2(\pi/m)\to0\). Irreducibility alone supplies no quantitative lower bound.
- Modularity over general CM fields (2026-12-26) · ARGUED, open. Test whether the order-three elliptic starting point and all local lifting conditions can be arranged over one solvable extension. The chain alone supplies neither.
