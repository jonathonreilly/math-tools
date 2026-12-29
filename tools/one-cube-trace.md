---
name: Control four rectangular traces from one cube and four spectral ratios
does: Convert a rough smaller-cube defect and four bounds on the second eigenvalue into a small larger-cube defect.
use_when: Periodic partition functions have positive transfer representations in every direction and state counts depend on the cutoff.
kind: decay-and-gaps
field: Transfer matrices and finite-volume free energy
status: conditional
checked: CHECKED by hand, with scalar inequalities and finite sums kernel-checked in Lean in work/Trace.lean (assistant)
source: Synthesis here. Motivations only at https://mathpreprints.org/WZXBR.CCGJF/v2.pdf §3.1 and https://hexagonmath.org/pdf/2612.07482v1 Lemma 7.3. Local commutation in LANE/library/opus56-positivity.md §1.7.
found: 2026-12-26
---

## Statement

CHECKED conditional implication. Fix an integer $n\ge1$ and a single partition function $Z$ on integer four-tuples with sides at least $n$. Along each axis at fixed other sides suppose $Z(\ell)=\operatorname{Tr} T^\ell$ for one nonzero positive semidefinite compact operator with $\operatorname{Tr}T^n<\infty$. Operators may depend on the axis and transverse sides. Put $F=\log Z$, write $F[a]=F(a,a,a,a)$ and $\Phi(a)=16F[a]-F[2a]$. Given $S\ge\Phi(n)$, one always has
$$0\le \Phi(2n)\le65\Phi(n).$$

Fix an order of axes. At step $j=0,1,2,3$ the first $j$ sides are $4n$, the rest $2n$. Use the transfer $T_j$ along the next axis. Set $A_j=(T_j/\|T_j\|)^n$. Let $q_j$ be any upper bound in $[0,1]$ for $\|\wedge^2 A_j\|$, the second eigenvalue of $A_j$ counting multiplicity, zero in rank one.

Choose $t_j\ge0$, $V_0=S$, $V_{j+1}=2V_j+2t_j$. If for every cut
$$q_j^2 e^{V_j}(1+t_j)\le(q_j+t_j)^2,$$
then
$$\Phi(2n)\le 2(8t_0+4t_1+2t_2+t_3).$$
Thus equal $t_j=1/3000$ give $1/100$ with $V_j=2^jS+(2^j-1)/1500$. These are sufficient conditions. For $t_j>0$ the test is $q_j\le t_j/(\sqrt{(1+t_j)e^{V_j}}-1)$.

## Why it works

CHECKED. On any line $F$ is convex by Hölder, and $F(\ell)/\ell$ decreases weakly by nesting of sequence norms. Hence the doubling cost $2F(\ell)-F(2\ell)$ is nonnegative and at $2n$ it is at most the cost at $n$ by $3F(2n)\le2F(n)+F(4n)$.

Write $d_j$ for the cost of doubling the next axis from $2n$ to $4n$. Telescoping gives $\Phi(2n)=8d_0+4d_1+2d_2+d_3$. Let $b_j$ be the maximum short cost, from $n$ to $2n$, over **all remaining** axes in this shape, with all other sides fixed. Then $d_j\le b_j$ and $b_0\le\Phi(n)$ by leaving any chosen axis last in doubling the smaller cube. For each axis still available after step $j$, call its short cost before and after the step $b,b'$. Expanding the four corner values gives
$$b'=2b+d_j-2h,$$
where $h$ is the cost of step $j$ with that remaining side shortened to $n$. Thus $b_{j+1}\le2b_j+d_j$. Taking the maximum avoids any assumption of axis symmetry. Already $b_j\le3^j\Phi(n)$, giving $8+12+18+27=65$.

For the improved estimate suppose $b_j\le V_j$. Remove one top eigenvalue $1$ of $A_j$. The remaining weights $x_i$ have $p=\sum x_i$, $r=\sum x_i^2$. For the chosen short cost $b\le b_j$ and $q=q_j$,
$$r\le qp,\qquad (1+p)^2=e^b(1+r),\qquad d_j=2\log(1+r)-\log(1+\sum x_i^4)\le2r.$$
Consequently $(q+r)^2\le q^2 e^{V_j}(1+r)$. If $r>t=t_j$, the test contradicts
$$(q+r)^2(1+t)-(q+t)^2(1+r)=(r-t)(r+t+rt+2q-q^2)>0.$$
So $d_j\le2t_j$ and the next short cost is at most $V_{j+1}$. The saving comes from using each successful long cut immediately. A bound on the second eigenvalue alone leaves the number of excited states uncontrolled.

CHECKED extension to other shapes. For $x_i\ge1$ with $nx_i$ integral set $E(x)=(\prod x_i)F[n]-F(nx)$. Coordinate by coordinate $E\ge0$, $E$ is separately concave and $E/x_i$ is nondecreasing in $x_i$. For $x_i\le2$ compare the ratios at $x_i,2$. For $x_i\ge2$ extrapolate the chord at $1,2$ and drop $-(x_i-2)E(1)$ with other coordinates held fixed. Iterating,
$$E(x)\le\Phi(n)\prod_i c(x_i),\qquad c(u)=\begin{cases}u/2&1\le u\le2,\\u-1&u\ge2.\end{cases}$$
On a transverse triple $y$, the short cost $E(2,y)-2E(1,y)$ is at most $S\prod_i c(y_i)$. It bounds $\log\operatorname{Tr}(T/\|T\|)^n$ from above because $r\le p$. This supplies the trace budget for a buffered truncation.

## Limits

CHECKED sharpness for the rough estimate in this class. For integer $Q\ge2$ take $Z(L)=Q^{-\prod_i(L_i-n)}$. Along one axis put $m=\prod_{\text{other }i}(L_i-n)$. Use $Q^{nm}$ eigenvalues all equal to $Q^{-m}$. Then $\Phi(n)=n^4\log Q$, $b_j=3^j\Phi(n)$ and $\Phi(2n)=65\Phi(n)$. This abstract family has degeneracies and only requires lengths at least $n$. No Wilson realization is claimed.

CHECKED in Lean. The file checks the finite sum, scalar comparisons, commutation, telescoping, budget induction and extremal arithmetic. Its Pass hypothesis packages the real trace inequalities above. Spectral calculus, Hölder, logarithms, passage to a countable sum and the application to a specific theory are outside that file. Neither motivating paper proves this criterion.

## Tried on

- Two-state test (2026-12-26) · CHECKED · Worked. At fixed $n$, set $Z(L)=1+4^{-\prod L_i/n^4}$. Along a line the eigenvalues are $1$ and $4^{-\prod_{\rm transverse}L_i/n^4}$. Here $\Phi(n)=16\log(5/4)-\log(1+4^{-16})>\log2$. Take $S=16\log(5/4)$ and $t_j=1/3000$. For $k=2^j$ one has $q_j=4^{-8k}$ and $e^{V_j}\le 2(5/4)^{16k}$ since $7/1500<\log 2$. The simpler estimate $r\le q_0(e^S-1)$ exceeds the allowance at the first cut. The new test passes all four, using the same $S$. Directly, $\Phi(2n)\le16/4^{16}\le1/100$. The four comparisons after clearing denominators are kernel-checked in work/Example.lean. This example has no gauge dynamics.
- Yang–Mills mass gap (2026-12-26) · ARGUED · Open. Use one smaller cube at the same coupling, then bound the four **uncentered** exterior squares on the physical Hilbert spaces. A single actual second eigenvalue $u$ of $A_j$ with $w_j\log(1+u^2)>1/100$, $w=(8,4,2,1)$, rules out the target at this box since $d_j\ge\log(1+r)$. Failing only the sufficient test rules out that certificate. The short-cube bound and positivity alone are group blind. With a bound growing like physical length to the fourth power, exponential suppression in length need not beat $e^{V_j/2}$. No uniform Wilson values of $q_j$ meeting the test were obtained.
