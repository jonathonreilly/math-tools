---
name: A Laguerre tail disk for analytic matching
does: Enclose a slow exterior solution by a holomorphic scalar in an explicit disk and a finite polynomial matrix.
use_when: A special-function column enters a zero count and a finite truncation could add or lose roots.
kind: computation-to-proof
field: Spectral theory of similarity equations
status: proved
checked: CHECKED by Codex for the recurrence, flux, disk and removable factor, with kernel checks of the flux and every sign pair in Appendix A.3. Other contour certificates not replayed.
source: https://github.com/openai/math/blob/25d68c071b/preprints/Stable-Self-Similar-Blowup-for-a-Supercritical-Defocusing-Schrodinger-Equation-on-the-Torus-September-24-2026/paper.pdf §§2.1, 2.3 and Appendix A.2–3
found: 2026-12-22
---

## Statement

**PROVED** Take $\ell\in\mathbb N_0$, $h=\pm1$, $b\in\mathbb R$, $Z>0$, $s=hiZ$, $M=\ell+5$, $q=\lambda+\ell/2-hi b$ with $\Re\lambda\ge-1/32$. Let $H(q,m,x)$ denote the slow solution of $xH''+(m-x)H'-qH=0$ normalized by $H\sim x^{-q}$ on the positive ray, continued to the slit plane with the negative real axis removed. For any integer $K\ge3$ set $t_n=q+n$ and

$$
F_n=\begin{pmatrix}t_n-M-s&-s\\t_n&t_n\end{pmatrix}.
$$

There exist holomorphic $R$ and nonvanishing holomorphic $c$ in this region, locally through the boundary, with

$$
 F_0\cdots F_{K-1}\binom R1
 =c\binom{H(q,M+1,-s)}{-H'(q,M+1,-s)},\qquad
 |R+s/M|<Z/M .
$$

Here the prime acts on $x$. No invertibility of the individual matrices is required.

## Why it works

**PROVED** Expand $G(t)=H(q,M+1,t-s)$ for $t\ge0$ in $L_n=e^t(d/dt)^n(e^{-t}t^n)/n!$ with weight $e^{-t}$. Repeated integration by parts with the Laguerre operator gives rapid decay of the coefficients $g_n$. Put $B_n=\sum_{k\ge n}g_k$ and $C_n=\sum_{k\ge n}(k-n)g_k$. The derivative identity $L_k'=-\sum_{j<k}L_j$ gives
$t_n g_n=-MB_{n+1}-sC_n$ and $C_{n+1}=C_n-B_{n+1}$. Also $(B_0,C_0)=(G(0),-G'(0))$.

**CHECKED** With $p_n=M|B_n|^2/2+\Re(s\overline{B_n}C_n)$, substitution leaves
$p_{n+1}-p_n=(\Re t_n-M/2)|g_n|^2$. The coefficient is at least $15/32$ for $n\ge3$. Divide the tails by $(q)_K=\prod_{j<K}t_j$ and mark the results with hats. The only possible zero of the product is simple at $q=0$, where $G=1$. The normalized $K$th derivative is $(-1)^K H(q+K,M+1+K,t-s)$, hence the normalized tail cannot vanish as a sequence even there. Summing to infinity gives $\widehat p_K<0$. Thus $\widehat C_K\ne0$ and completing the square gives the disk for $R=\widehat B_K/\widehat C_K$. Finally $F_n(B_{n+1},C_{n+1})^t=t_n(B_n,C_n)^t$, so $c=1/\widehat C_K$.

**PROVED** To count zeros replace $R$ by $\rho R$, $0\le\rho\le1$, in each column and exclude boundary zeros throughout. At zero tail the source reduces the low angular cases at $K=8$ to polynomial winding. It isolates real and imaginary axis crossings with rational brackets, using the degrees to rule out missing crossings.

**CHECKED · Independent sign test.** At $b=33477607/10^8$, $Z=270506819/10^8$ and $\lambda=X-1/32$, write $(x_\pm,y_\pm)$ for the two zero-tail columns. Take $P=(x_+y_--x_-y_+)/(2i)$. It has real coefficients, degree 15 and leading coefficient $-8Z$ before positive rescaling. The second column conjugates the coefficients only. Write $P(iv)=U(v^2)+ivV(v^2)$, so each scalar polynomial has degree at most seven. [Winding.lean](../work/openai/b11/Winding.lean) evaluates both columns at $iv$ directly with integer entries after multiplying each matrix by $10^8$. At zero it differentiates the product. At negative squared arguments it uses $P(v)\pm P(-v)$. All 59 pairs of signs were kernel checked, without constructing the coefficient convolution.

For $\ell=0,1,2,3$ the positive brackets number $(5,6),(6,6),(7,7),(7,7)$ for $(U,V)$. Negative brackets add $(2,1),(1,1),(0,0),(0,0)$. This exhausts the degrees, hence all crossings are simple and the positive ones interlace. The sampled quadrants progress counterclockwise. With $n$ positive roots of $U$ the change of argument up the imaginary axis is $(2n+1)\pi$ by conjugation and the leading term. Each left root contributes $\pi$ and each right root $-\pi$, so the right counts are $7-n$, namely $2,1,0,0$. This last argument is by hand.

## Limits

**CHECKED** Zero lies on the disk boundary. A strict interior argument alone cannot justify the endpoint of the homotopy. One must check the matching determinant on the whole contour, including the closing edges. High angular degrees need another estimate. I did not check the full chain of rational enclosures or the high-degree multiplier.

## Tried on

- **ARGUED · Yang–Mills (2026-12-22), untested.** No direct application. A character expansion would first need a closed tail recurrence with a signed increment. Check the first plaquette attached across a boundary. Independent new representation labels that cannot be collapsed into two tail coordinates kill this version.
