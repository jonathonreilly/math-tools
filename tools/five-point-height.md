---
name: Bounding height by the primes of odd contact
does: Bound logarithmic height on a fixed five-punctured line by a power of a squarefree product that ignores all even contact orders.
use_when: Local tests can identify valuation parity but cannot detect the entire support of a denominator.
kind: bound
field: Arithmetic geometry
status: proved
checked: Codex checked the branch count, the local even-contact calculation and the effect of changing the exceptional set. The modularity and isogeny chain is unaudited.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Hilberts-tenth-problem-over-the-rational-numbers-October-6-2026/main.pdf §2.2, height theorem and §§4.1–4.9, especially ramification in §4.3 and final height in §4.9
found: 2026-12-26
---

## Statement

**PROVED** Use the maximal-order Shimura curve \(X\) of the indefinite rational quaternion algebra of discriminant \(210\). Identify its quotient by the full Atkin–Lehner group \(W\) with \(\mathbf P^1_\mathbb Q\), taking one branch value to infinity. Let \(\mathcal C\) be the five branch values. They are rational. Fix this coordinate and primitive integral linear forms \(L_b\) vanishing at each \(b\in\mathcal C\), with \(L_\infty(U,V)=V\). For \(s=(u:v)\in\mathbf P^1(\mathbb Q)\setminus\mathcal C\), set
\[
 d_{p,b}=v_p(L_b(u,v))-\min(v_p(u),v_p(v)),\qquad
 M_S(s)=\prod_{\substack{p\notin S\\\exists b:\ d_{p,b}\ {\rm odd}}}p .
\]
There are a fixed finite \(S\) and positive \(H,c\) independent of \(s\) with \(h(s)\le H M_S(s)^c\). Here \(h\) is log maximum absolute coordinate in primitive integral coordinates. The exponent may be taken integral.

## Why it works

**CHECKED** The area formula gives \(2g(X)-2=8\) since the possible elliptic fields split at 5 or 7. A stabilizer for \(W=(\mathbb Z/2)^4\) is cyclic, hence of order two if nontrivial. Hurwitz gives \(2g(X/W)-2+r/2=8/16\). The five involutions labeled \(30,42,70,105,210\) have fixed points by embeddings of the corresponding imaginary quadratic fields. Their labels are distinct on different orbits because \(W\) is abelian. Thus \(r=5\), the genus is zero, and each label singles out one Galois-fixed value.

**PROVED** A fine level cover carries a nonconstant family of abelian surfaces with quaternionic multiplication. Its normal local equation over a branch value is \(t=z^2\) up to a unit outside fixed exceptions. After an unramified extension the unit has a square root by Hensel's lemma, so even contact creates no ramification. Away from branches the cover is étale. A fiber therefore splits in degree bounded by the factorial of the covering degree, unramified outside \(S\) and the indicated primes.

Base height is bounded linearly in stable Faltings height up to an additive constant. CM fibers have bounded height. Otherwise [remove the projective sign](sign-splitting.md) in the conjugate isogenies. A two-dimensional representation has modular level polynomial in \(M_S\) by conductor control. Pass to a modular Jacobian, bound the logarithm of the isogeny degree **with its dimension dependence**, and use a linear lower bound on the complementary factor's height. **CITED** This uses independent modularity at 2, quantitative isogeny, modular height and Bost bounds. I have not verified those applications.

## Limits

This is a specific configuration. It gives no such claim for an arbitrary five points. **CHECKED** Adding primes \(U\) to \(S\) costs at most \((\prod_{p\in U}p)^c\) in \(H\). If \(M_S^K\) divides a fixed nonzero integer \(e\), the resulting bound is \(H|e|^{c/K}\). The logarithm is on the height side only.

## Tried on

- **ARGUED** Yang–Mills (2026-12-26), no use seen. There is no corresponding arithmetic height comparison. For effective Mordell via covers, first test whether all rational images have even contact away from a fixed finite set and whether the height constants are effective. The inequality alone supplies no algorithm.
