---
name: Periodic Hermite interpolation on both sides of Fourier inversion
does: Fits shell values and slopes on both Fourier sides and isolates algebraic tails before interpolation.
use_when: A sparse periodic shell cover is available and the physical potential has a signed Laplace weight.
kind: construction
field: Fourier analysis
status: proved
checked: CHECKED by Codex for the signed Laplace split, resulting shell data and band maximum. Prior interpolation argument cited.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/An-atomic-certificate-for-triangular-lattice-universal-optimality-September-26-2026/paper.pdf §3, spectral measures and repeated nodes | https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Universal-optimality-of-the-triangular-lattice-September-23-2026/paper.pdf §2, cardinal measure and Fourier pairs | https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/A-sharp-Fourier-certificate-for-planar-circle-packing-September-23-2026/paper.pdf §2, Gaussian cardinal functions | https://doi.org/10.5281/zenodo.25652216 §§7.2–7.5, Propositions 7.12–7.14 and Lemma 7.16, pp. 43–48
found: 2026-12-26
---

## Statement

**CITED · previously PROVED.** Here is the common construction. Take $s=b|x|^2$ in the plane, $b=\sqrt3/2$ and Fourier phase $-2\pi i x\cdot\xi$. For $L=12$ or $36$ let $I$ be the residues of $u^2+uv+v^2\bmod L$. Write $\kappa=\pi/L$ and
$$P(s)=\prod_{a\in I}(2\sin\kappa(s-a))^2=\sum_j P_j e^{i\pi t_js},\qquad t_j=2j/L,\quad |j|\le |I|.$$
At each node $n\in L\mathbb Z+I$, write $P(n+z)=Q_n z^2(1+D_n z+O(z^2))$. A pair of coefficients $c,d$ multiplying $P(s)/(s-n)^2,P(s)/(s-n)$ gives value and slope $Q_n(c,d+D_nc)$ there and zero values and slopes at every other node. Thus data $(v,w)$ cost $(v,w-D_nv)/Q_n$. Use absolutely summable lists and optionally a multiple of $P$.

Damp by $e^{-\pi k s}$ with $k>0$. The result $U$ is radial Schwartz. After Fourier transformation and removal of $e^{-\pi v_0 s}$, the waves decay exponentially for $v_0<k/[b^2(k^2+(2|I|/L)^2)]$. With two such inputs form $F_i=U_i+\widehat U_{3-i}$. Then $\widehat F_1=F_2$. Prescribe the direct data after subtracting the other side's transform, undoing damping on both value and slope.

**PROVED, algebraic-tail variant.** In dimension two set $s=b|x|^2$ as above, $r=|x|$, $\ell>0$, $V=(\ell r)^{-12}-2(\ell r)^{-6}$. Write $A=\pi^6/(120\ell^{12})$, $B=\pi^3/\ell^6$ and $w(\alpha)=A\alpha^5-B\alpha^2$. Split its Gaussian integral at one into $V_{\rm long},V_{\rm short}$ with respective ranges $(0,1)$ and $(1,\infty)$ and integrand $w(\alpha)e^{-\pi\alpha s/b}$. Then
$$W_{\rm short}(s)=\widehat V_{\rm long}(s)=\int_1^\infty (A\beta^{-6}-B\beta^{-3})e^{-\pi\beta s/b}\,d\beta.$$
Fit the two Schwartz profiles to the value and slope of $V_{\rm short}$ and $-W_{\rm short}$ respectively on the positive nodes. Thus $F=V_{\rm long}+F_1$ matches $V$ there while $\widehat F=W_{\rm short}+F_2$ vanishes there to second order. Both input lists decay exponentially even though $V$ has an algebraic tail.

## Why it works

**CITED · previously CHECKED.** For $z=s-n$ the constant and linear terms cancel in the sum over frequencies. Dividing each wave after cancellation gives integrals of $e^{i\pi t z}$ from $0$ to $t_j$ with weights $i\pi$ or $-\pi^2(t_j-t)$ respectively. Variation costs at most $\sum |P_j|\pi |t_j|$ and $\sum |P_j|\pi^2 t_j^2/2$, independent of $n$. This proves the derivative bounds after damping by summability and bounded frequency support. A wave transforms to
$$[b(k-it)]^{-1}\exp[-\pi s/(b^2(k-it))].$$
Taking real parts in the exponent gives the stated strict threshold.

**CITED · previously PROVED, atomic variant.** For finitely many distinct residues replace the two poles by $\kappa^2\csc^2\kappa(s-n)$ and $\kappa\cot\kappa(s-n)$. The local data repeat with period $L$. The products are finite Laurent polynomials since $P$ cancels the double root in $e^{2i\kappa(s-n)}-1$. They require only atoms in frequency. Use stronger damping $H$ here than the tail's $h$. After removing the latter, at a repeat $m$ the data are $Q_ne^{-\pi(H-h)m}(c,d+(D_n-\pi(H-h))c)$. Charge the repeats by a geometric series.

**CHECKED.** Integrating the monomials gives $5!/(\pi r^2)^6$ and $2!/(\pi r^2)^3$. The long part has $\int_0^1|w(\alpha)|\,d\alpha/\alpha<\infty$. Fourier inversion of the Gaussian and $\beta=1/\alpha$ give the two negative powers above. Only the regular long part is Fourier transformed.

For a band of waves of damping $h=17/50$, let $X=[b^2(h^2+t^2)]^{-1}$, $|t|\le5/6$ and $v=h$ or $27/50$. The transformed amplitude after division by the target damping is $\sqrt X e^{-\pi(hX-v)n}$ at node $n\ge1$. Its slope costs another factor $\pi\sqrt{v^2+cX}$ with $c=b^{-2}-2hv>0$. Multiplying the amplitude by $1+|D_n|+\pi\sqrt{v^2+cX}$ gives logarithmic derivative in $X$ at most $1/X-\pi hn<0$ since $\pi h X_{\min}>1$. Thus evaluate at the outer frequency endpoint of each band. Geometric repeat factors $(1-e^{-36\pi(hX-v)})^{-1}$ decrease as well since $hX_{\min}>v$.

## Limits

**CITED · previously CHECKED.** $L=12$ has six residues and $k=v_0=2/5$ works. For $36$ there are fifteen, with bandwidth $5/6$. Both $k,v_0\in\{17/50,27/50\}$ work in all four combinations. Putting $H=27/50$ on the period-12 construction would fail the cross condition for $k=17/50$ and $v_0=H$. The tighter residue cover matters. Exact solvability requires a separate inverse estimate and signs still need proof. I did not reproduce the finite matrices.

**ARGUED.** Never Fourier transform the singular short half as an integrable function. The split and band bound give no inverse or sign certificate by themselves. I did not check the reported 55-digit tables.

## Tried on

- Yang–Mills (2026-12-22) · ARGUED. No direct use. Wilson spin multiplicities and recoupling do not furnish these paired Euclidean shells.
- ARGUED (2026-12-22) · Untested. Higher-dimensional sharp sphere-packing bounds. Compute the occupied residue fraction and the transformed decay test before fitting coefficients. A large fraction can obstruct this particular ansatz.
- Yang–Mills (2026-12-26) · ARGUED. No direct use. A compact group character expansion would need a substitute for the Gaussian transform exchanging long and short tails. Test that exchange before seeking any contact data.
