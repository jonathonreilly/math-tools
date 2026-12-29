---
name: A critical inverse-moment test from finite-box atoms
does: Converts exponentially accurate moments and polynomial atom weights into a sharp inverse-moment obstruction at half the volume exponent.
use_when: The edge is unknown, weak convergence can discard the top state, and only a polynomial decay estimate is affordable.
kind: decay-and-gaps
field: Spectral measures and approximation theory
status: claimed
checked: Codex derived the limiting argument and two Fourier examples by hand. Lean checked the filter recurrence, atomic inequality and error absorption only. The extension is separate from the paper.
source: https://doi.org/10.5281/zenodo.25649138 §4.1 Lemma 4.1, pp. 6–7 motivates the argument. The strengthened test and the examples are deductions here.
found: 2026-12-26
---

## Statement

**ARGUED · extension of [edge-doubling](edge-doubling.md).** Consider finite positive measures \(\rho\) on \([0,1]\) with \(M_j=\int v^j\,d\rho,\ M_0\le B,\ M_1\ge m>0,\ b=\max\operatorname{supp}\rho\). Suppose for every integer \(L\ge L_0\) there is a finite positive purely atomic measure \(\rho_L\) on \([0,1]\) such that
\[
 |M_{j,L}-M_j|\le A C^j e^{-cL}\quad(j\ge0),\qquad
 \rho_L\{v\}\ge h v L^{-d}\quad\text{at every positive atom}.
\]
All displayed constants are uniform, \(A,c,h,d>0,\ C\ge1\). Countably many atoms are allowed. Put \(p=d/2\). There exist uniform \(c_0>0,C_0<\infty\) such that
\[
 \int (1-v)^{-p}d\rho\ \ge\ c_0\log\frac1{1-b}-C_0 ,
\]
interpreting the right side as infinite at \(b=1\). Either a uniform bound on this critical integral **or** \(\sup_\rho M_j=o(j^{-p})\) forces a uniform gap \(b\le1-\epsilon\). The exponent is sharp for positive integer \(d\).

## Why it works

**CHECKED by hand · transfer of a polynomial.** Fix \(n\ge2\) and a real polynomial \(G\) of degree \(\le Dn\) with coefficient 1-norm \(\le D^{Dn}\), \(D\ge2\) fixed. Require \(G\ge0\) on \([0,1]\), \(G(b)=1\), \(G\le1\) on \([0,b]\). Set
\[
 P(v)=\frac{v}{b}\frac{G(v)+e^{-n}}{1+e^{-n}},\qquad U_k=\int (P^k/v)\,d\rho,\quad k\ge1.
\]
Divide as polynomials before integrating, including any mass at zero. We have \(b\ge m/B\). The floor and \(\rho([m/(2B),1])\ge m/2\) give \(U_k\ge e^{-D_1nk}\). Also \(U_k^{1/k}\to1\) since \(P\le1\) on the support, \(P/v\) is bounded there and \(P(b)=1\). The error in \(U_k\) and \(U_{2k}\) at \(L\) is bounded by \(A\exp(D_2nk-cL)\) by multiplying coefficient norms, including the moment weights \(C^j\).

For a positive atom with mass \(w\), its contribution to \(U_{2k,L}\) is \((v/w)(wP^k/v)^2\). The zero atom contributes zero. Sum and use nonnegative summands at order \(k\), even **above** the limiting edge. Thus \(U_{2k,L}\le h^{-1}L^d U_{k,L}^2\). Take \(L=\lceil Hnk\rceil\) for fixed large \(H\) to bound both errors by \(\min(U_k/2,U_k^2)\). Then \(U_{2k}\le K(nk)^d U_k^2\). Iterating at \(k=1,2,4,\ldots\) gives \(1\le K 2^d n^d U_1\), since \(\sum_{j\ge0}2^{-j-1}=\sum_{j\ge0}j2^{-j-1}=1\). Remove the exponentially small floor to obtain \(\int G\,d\rho\gtrsim n^{-d}\) for large \(n\).

**CHECKED · use a positive Fejér polynomial.** Put \(z=2v/b-1\), choose an integer \(r>p\), and take
\[
 G_n(v)=\left(\frac{1-T_n(z)}{n^2(1-z)}\right)^r ,
\]
where \(T_n(\cos\theta)=\cos(n\theta)\). At \(z=1\) use the polynomial value one. On \([-1,1]\) the base is the squared modulus of the average of \(1,e^{i\theta},\ldots,e^{i(n-1)\theta}\). Above one the quotient remains positive by the hyperbolic cosine formula. The Fourier expansion of that square is \(n^{-1}+2n^{-2}\sum_{j=1}^{n-1}(n-j)T_j(z)\), so the coefficient bound follows from the Chebyshev recurrence and \(b\ge m/B\). On the support,
\[
 0\le G_n(v)\le\min(1,[n^2(b-v)]^{-r}).
\]
For dyadic \(n\) with \(n^2(1-b)\le1\), this is at most \(4^r(1+n^2(1-v))^{-r}\). The pointwise sum of \(n^d G_n(v)\) over these \(n\) is at most a constant times \((1-v)^{-p}\). Split at \(n=(1-v)^{-1/2}\) and sum two geometric series using \(2r>d\). Each large admissible scale contributes at least a constant to the integral. Counting scales proves the logarithm.

For the little-o version, \(M_j=o(j^{-p})\) uniformly implies \(\rho([1-s,1])=o(s^p)\) uniformly by \(j=\lfloor1/s\rfloor\) and \((1-s)^j\gtrsim1\) for small \(s\). If \(b\to1\), choose admissible \(n\to\infty\). Split \(1-v\) into \([0,n^{-2}]\) and shells \([2^k/n^2,2^{k+1}/n^2]\), \(k\ge0\). After multiplication by \(n^d\) each fixed piece tends to zero, and the shells are dominated by a constant times \(2^{k(p-r)}\), using the uniform big-O bound at all scales. This contradicts the positive lower bound.

**CHECKED · endpoint mass variant.** For \(0<\delta<b/2\) instead take
\[
 G=\left[T_n(2v/(b-\delta)-1)/T_n(2b/(b-\delta)-1)\right]^2 .
\]
It satisfies the same polynomial hypotheses and is \(O(e^{-c' n\sqrt\delta})\) below \(b-\delta\) by the hyperbolic cosine formula. Taking \(n=\lceil H'\log(2/\delta)/\sqrt\delta\rceil\) gives mass at least a constant times \(\delta^{d/2}/\log^d(2/\delta)\) in the last \(\delta\). This weaker localization alone does not give the critical logarithm. The multiscale sum above is essential to this proof.

**CHECKED · sharpness by another construction.** Push uniform measure on the \(d\)-torus to \(v=(2d)^{-1}\sum_{i=1}^d(1+\cos\theta_i)\). Use the uniform grid of \(L^d\) points for \(\rho_L\). All moments of order \(j<L\) agree by Fourier orthogonality. Above that, error at most one suffices with \(C=e^c\). Each atom weighs at least \(L^{-d}\). Yet \(b=1\), and \(1-v\asymp|\theta|^2\) near the unique maximum. Thus every smaller inverse moment is finite, the critical one diverges logarithmically, and \(M_j\asymp j^{-d/2}\) by Gaussian comparison. Scaling \(v\) by factors tending to one from below gives the same logarithmic order for positive edge deficits.

**CHECKED in Lean.** [EdgeChecks.lean](../work/EdgeChecks.lean) proves the identity \((1-z)F_n=1-T_n\) for the unnormalized filter with \(F_0=0,F_1=1,F_{n+2}=2F_{n+1}-F_n+2T_{n+1}\), the single-node identity, finite summation of the square bound, and error absorption. See [axioms](../work/edge-2.log). Infinite sums, estimates on coefficients and limits are hand arguments.

## Limits

Errors must be controlled at degrees of order \(nk\) with constants uniform in the family. The atom hypothesis applies even to atoms above the limiting support. A vanishing overlap in a local spectral measure can violate it. The proof gives no Wilson finite-size estimate by itself.

## Tried on

- **CHECKED by hand · massless veto (2026-12-26), failed at the box error.** Test a single free massless dispersion in three spatial dimensions at physical time one. Set \(v=e^{-|p|}\), use the pushforward of \(v\,d^3p/(2\pi)^3\) and the periodic sum \(L^{-3}\sum_{k\in\mathbb Z^3\setminus\{0\}}v(2\pi k/L)\delta_{v(2\pi k/L)}\). Here \(b=1\), the atom floor holds and \(M_j=1/(\pi^2(j+1)^3)\), so even the critical integral at \(p_{\rm crit}=3/2\) is finite. The Fourier transform of \(e^{-s|p|}\) with this normalization is \(s/(\pi^2(s^2+|x|^2)^2)\), by the radial sine integral. Periodization with \(s=j+1\) gives
  \[
    M_{j,L}-M_j=-L^{-3}+\sum_{m\in\mathbb Z^3\setminus\{0\}}\frac{s}{\pi^2(s^2+L^2|m|^2)^2}
    =-L^{-3}+O_j(L^{-4}).
  \]
  The series is absolutely summable. Retaining the zero mode instead gives order \(L^{-4}\) for fixed \(j\). This is a diagnostic model, with no claim to have derived the full abelian lattice spectrum.
- **ARGUED · Yang–Mills (2026-12-26), open.** Seek a positive damped counting measure per unit spatial volume for a propagating sector, at fixed physical time. Test the box error first, then the atom floor and the little-o threshold \(j^{-3/2}\). A full many-body thermal trace can already lose the bounded zeroth moment to spatial volume growth. Restricting to a band needs a separate proof of coverage of all slow states. Exponential accuracy cannot simply be borrowed from massive clustering.
- **ARGUED · Lee–Yang edge exponents (2026-12-26), open.** In a dimension-three scaling family meeting the hypotheses, compare any asserted density power at the edge with the critical inverse moment. The argument constrains edge thinness without identifying a critical exponent.
