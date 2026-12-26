---
name: A closed planar area test for the trace of an SU(2) walk
does: Turn mass on short noncommuting loops and a small-angle moment into a multiplicity-weighted trace bound for central convolution.
use_when: The first integral of the Lie algebra increments cancels and an operator norm estimate would miss high representations.
kind: decay-and-gaps
field: Compact group probability
status: conditional
checked: CHECKED by hand for the model below. Lean checked the scalar inequalities after clearing denominators. The transfer to a Wilson block is open.
source: https://arxiv.org/pdf/2612.40382v1 §§2–4, pp. 5 and 9–11 (area input only). Original deduction using https://www.lpthe.jussieu.fr/~zuber/Cours/InvariancesGroupTheory-2014.pdf Appendix E.1
found: 2026-12-26
---

## Statement

**CHECKED by hand.** This is a consequence for a model walk, separate from the quaternionic function theorem. Use unit quaternions for SU(2). Let $\mu$ be a conjugation-invariant probability on SU(2) and $P$ right convolution on Haar $L^2$. Write $\sigma(g)=|\Im g|$. If $\mu\{\sigma\ge\delta\}\ge p$ for $0<p,\delta\le1$ and $M=\int\sigma^{-1/2}\,d\mu<\infty$, then for every even integer $m\ge8$,
\[
0\le\operatorname{Tr}P^m-1\le M^8(1-p\delta^2/3)^{m-8}.
\]
The norm on mean-zero functions is at most $1-p\delta^2/3$ even without the moment hypothesis. If $M$ is finite, Jensen already gives $\mathbb E\sigma^2\ge M^{-4}$ and thus the rate $1-1/(3M^4)$ by the character bound below. The mass test can give a better explicit rate or be used without an inverse moment. The [dyadic criterion](central-trace-tail.md) gives a weaker, necessary and sufficient integrability condition for the trace.

One sufficient mass test uses $U'=Uu,\ U(0)=1$. Suppose $\mu$ is the law of $U(1)$ and with probability at least $p$ the following all hold. The imaginary velocity $u\in L^2[0,1]$ lies in a fixed plane along that path, its integral is zero, $1/2\le E=\int|u|^2\le1$, and
\[
 |A|=\left|\int_{s<t}u(s)\times u(t)\,ds\,dt\right|\ge E/8 .
\]
Then $\delta=1/20$ works. The plane may depend on the path. The condition on $M$ concerns the **whole law**.

## Why it works

**CHECKED.** Rotate the plane to the $i,j$ plane. Odd quaternion products lie in the plane and even ones in $\operatorname{span}(1,k)$. In the ordered expansion of $U(1)$, the degree-two normal component is exactly $A$. The sum of the absolute values of higher normal terms is at most
\[
 \sum_{j\ge2}\frac{(\int |u|)^{2j}}{(2j)!}
 \le \frac{E^2}{24(1-1/30)} < E^2/20 .
\]
Thus $\sigma\ge E/8-E^2/20\ge1/20$, the last inequality following from $(2E-1)(2-E)\ge0$. The [arc estimate](arc-remainder.md) makes the hypothesis testable. In the oriented plane, for a closed velocity with at least $9/10$ of its energy in Fourier mode $+1$, all other modes together give $A\ge(0.9-0.1)E/(2\pi)>E/8$ in that orientation. The reverse orientation works too.

**CITED** Peter–Weyl and the SU(2) character formula in [Zuber, Appendix E.1](https://www.lpthe.jussieu.fr/~zuber/Cours/InvariancesGroupTheory-2014.pdf#page=101). In dimension $d\ge2$ the scalar eigenvalue, repeated $d^2$ times, is the mean of
\[
 b_d(\theta)=\frac{\sin(d\theta)}{d\sin\theta}
 =\frac1d\sum_{l=0}^{d-1} e^{i(d-1-2l)\theta},
 \qquad \cos\theta=\Re g .
\]
**CHECKED.** Pair consecutive terms. Each pair costs at most $2|\cos\theta|$ and at least $2/3$ of the terms are paired. Consequently $|b_d|\le1-\sin^2\theta/3$. Also $|b_d|\le\min(1,1/(d\sigma))\le(d\sigma)^{-1/2}$. Bound eight powers by $M^8/d^4$ and the rest by the norm estimate. The sum of $d^{-2}$ from 2 is at most one by comparison with $1/(d(d-1))$. The constant representation contributes exactly one.

## Limits

**CHECKED.** Saturation of the closed area inequality alone is insufficient. Take $u(t)=a(i\cos 2\pi t+j\sin 2\pi t)$. Since $u=e^{\pi kt}ai e^{-\pi kt}$, multiplying $U$ on the right by $e^{\pi kt}$ gives a constant generator $ai+\pi k$, hence $U(1)=-\exp(ai+\pi k)$. At $a=\sqrt8\,\pi$ the endpoint is exactly $1$ despite $A=E k/(2\pi)$ in vector notation. At $a=1$ the small-energy test succeeds, and an independent uniform conjugation produces a central example.

An atom at identity mixed with Haar retains a norm gap but gives infinite trace at every positive power. A fixed noncentral rotation can have large $\sigma$ while preserving nonconstant functions. Averaging the operator by conjugation would change this example. These are distinct obstructions.

## Tried on

- **ARGUED — Yang–Mills (2026-12-26).** Try only for physical blocks. Check whether localized, endpoint-preserving reorderings act by a central convolution on a genuine relative degree of freedom, with the estimates uniform in the exterior or under a proved averaging comparison. A gauge rotation acting trivially on observables, missing transverse area, or accumulation at the centre kills this test. No identification of such a factor or trace comparison for Wilson theory is known here. With a fixed ordering in U(1), any zero-integral velocity gives identity, so the mass test fails.
