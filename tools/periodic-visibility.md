---
name: Bounding a full trace by periodic midpoint probes
does: Bound every excited contribution using a short trace ratio, a visibility test and a measured midpoint covariance.
use_when: Low modes can be probed selectively but the leading eigenvalue and the number of high modes are unavailable.
kind: decay-and-gaps
field: Transfer operators
status: conditional
checked: CHECKED hand derivation. Lean kernel 4.37.1 checked finite sums and scalar implications in work/Visibility.lean, work/Periodic.lean and work/Bands.lean. Wilson hypotheses open.
source: https://github.com/tnflas/papers/blob/adfea5b6b7dfec4190cb72e5c10a71c411cf09be/Mathematics/Ising/35-High-Temperature-Ising-Mass-Curvature.pdf Inspiration only — §§2.2–2.5, pp. 4–10. The periodic criterion is derived here.
found: 2026-12-28
---

## Statement

CHECKED (new conditional application). Let $X$ be nonzero, positive semidefinite, self-adjoint and trace class. Write $A=X/\|X\|$, with eigenbasis $e_i$ and eigenvalues $1=x_0\ge x_1\ge\cdots\ge0$ including multiplicity. Set $B\ge(\operatorname{Tr}X)^2/\operatorname{Tr}X^2$. For finitely many bounded self-adjoint probes $O_j$ set
\[
C=\sum_j\left(\frac{\operatorname{Tr}(XO_jXO_j)}{\operatorname{Tr}X^2}
-\left(\frac{\operatorname{Tr}(X^2O_j)}{\operatorname{Tr}X^2}\right)^2\right).
\]
For $0\le r<1,\ c>0$ require in some such eigenbasis $w_i=\sum_j|\langle e_i,O_j e_0\rangle|^2\ge c$ whenever $i>0,\ x_i>r$. With $S=\operatorname{Tr}A^2-1$,
\[
2cS\le 2cr(B-1)+(1-r)C(1+S).
\]
Hence $6000cr(B-1)+3001(1-r)C\le 2c$ implies $S\le1/3000$.

CHECKED alternative for grouped observations. Keep the operator setup, omit the individual lower bounds on $w_i$. Choose finitely many bounded nonnegative functions $f_j$ on $[0,1]$, $a_j,d_j\ge0$ and $c>0$. Require
\[
 h(x)=\sum_j a_j f_j(x),\qquad 0\le h(x)\le x,\qquad
 2h(x)\ge x\quad(x>r),
\]
\[
 \sum_{i>0} f_j(x_i) w_i + d_j \ \ge\ 2c \sum_{i>0} f_j(x_i)x_i\qquad\text{for each } j.
\]
Then, with $E=\sum_j a_jd_j$, it suffices that
\[
 6000\big(c r(B-1)+E\big)+3001C\le2c .
\]
The conclusion is again $S\le1/3000$. The two versions trade different hypotheses and constants.

CHECKED variant with a symmetry projection. Let $P_0$ be an orthogonal projection commuting with $X$ and retaining $e_0$. Require the grouped lower bounds only in $\operatorname{ran}P_0\cap e_0^\perp$, using a simultaneous eigenbasis. Keep the full $B$ and $C$. In the grouped budget replace $C$ by
\[
 C+2cR,\qquad R=\frac{\operatorname{Tr}((I-P_0) X^2)}{\operatorname{Tr}X^2}.
\]
When $P_0$ averages a finite unitary symmetry group, $1-R$ is the average of its twisted trace ratios $\operatorname{Tr}(U X^2)/\operatorname{Tr}X^2$.

## Why it works

CHECKED. $1+\sum_{i>0}x_i\le B$ since $\operatorname{Tr}A^2\le\operatorname{Tr}A$. On each excited mode
$c x_i^2\le crx_i+(1-r)w_i x_i^2$,
by the threshold below it and $x_i^2\le x_i$ above it. Sum. In the covariance, diagonal terms after subtracting the mean are a variance. The two orientations joining 0 to $i$ pay $2x_iw_i\ge2x_i^2w_i$ before normalization. Other terms are nonnegative. Nonnegative partial sums pass to the trace-class limit. Move the term proportional to $S$ to the left. The budget forces its coefficient to be strictly less than $2c$.

CHECKED basis-free test within each nonzero excited eigenvalue, with $e_0$ fixed. On its eigenspace in $e_0^\perp$, the trace of the probe Gram operator $\sum_j |O_j e_0\rangle\langle O_j e_0|$ must be at least $c$ times the multiplicity when $x>r$. This suffices too, by taking a Fourier rotation of an eigenbasis of the compressed Gram operator to equalize its diagonal over the complex numbers. This allows a kernel in that compression.

CHECKED grouped version. Use $x^2\le rx+2xh(x)$. Sum the observation bounds with weights $a_j$. Since $h\le x$,
\[
 c S\le cr(B-1)+E+\sum_{i>0}x_i w_i
 \le cr(B-1)+E+\tfrac12 C(1+S).
\]
All series converge since $\sum x_i<\infty$ and $\sum w_i\le\sum_j\|O_j e_0\|^2$. The finite inequalities pass to the limit by summing the series before using the observation bounds. A truncated set of modes need not satisfy the same observation bounds.

CHECKED. For the symmetry variant apply the argument only to the retained modes, paying the same upper bounds for the short trace and the full covariance. The omitted sum of squares is exactly $R(1+S)$. Adding it back gives the stated substitution.

CHECKED two choices. For $r=2^{-K}$ take $t_j=2^{-j}$, $0\le j\le K$, $f_j(x)=1_{x\ge t_j}$, $a_j=t_j-t_{j+1}$ for $j<K$, $a_K=t_K$. Telescoping gives the largest available dyadic threshold below or equal to $x$, or zero. For $r>0$ one can instead use a single polynomial $f=h=x[1-(1-x)^m]$, integer $m\ge1/r$, with $a=1$. Indeed $(1+mx)(1-x)^m\le1$ by induction. This needs only integer moments. With $P=I-|e_0\rangle\langle e_0|$, the two sums in this test are $\sum_j\langle P O_j e_0,h(A)P O_j e_0\rangle$ and $\operatorname{Tr}(A h(A))-h(1)$ respectively. The coefficients have absolute sum $2^m-1$. Precision can become prohibitive.

## Limits

CHECKED. With $A=\operatorname{diag}(1,1/2)$ and only probes proportional to identity, $B=9/5$, $C=0$ and $S=1/4$. Visibility is indispensable. An unbounded $B$ shrinks the threshold, and normalizing the probes down shrinks both $c$ and $C$. The statement only needs a trace per exact eigenspace, unlike a lower singular-value bound. This weakens the observation requirement, without proving the resulting estimates easier than a seed.

CHECKED separation at the same threshold. Let $A=\operatorname{diag}(1,0.0064,0.0055)$ and take a single real symmetric probe with only $O_{01}=O_{10}=\sqrt{0.024}$ nonzero. Choose $B=2$, $c=1$, $r=2^{-14}$ and all $d_j=0$. Both excited levels enter the dyadic tests together and $0.024\ge 2(0.0064+0.0055)$. The exact covariance is $2(0.0064)(0.024)/(1+S)$, so the grouped budget is below $1.29<2$. The second level is completely invisible, violating the individual test for every positive $c$ at this $r$. If an entire nonempty prefix is invisible it fails the zero-error grouped test as well.

## Tried on

- Yang–Mills (2026-12-28). ARGUED · Worth trying on all four rectangular transfers at even D with X the half-period transfer. Test first for an entire prefix of charged levels missed by contractible loops. Include winding observables or control the missed weight separately. A mode of full-period weight at least $1/4$ already contradicts the conclusion, regardless of group. Open on SU(2).
