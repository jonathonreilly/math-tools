---
name: Signed Blaschke remainders
does: Recover a log partition defect from interior zeros with a geometric error and, for even transforms, bounded individual weights.
use_when: A long common Taylor expansion or a symmetric bounded action is available but estimating inverse powers of individual zeros is unstable.
kind: comparison
field: Complex analysis and lattice gauge theory
status: proved
checked: Codex rederived the source estimate and the new even-transform bound and ring obstruction by hand. No Wilson zero data or continuum replay. Lean checked the final integer tail constant.
source: https://github.com/arivero/ym-gap/blob/f22d2270e150788236c7bc8b822091e933574414/notes/cube-zeros.md §§1–4, especially (2). The even-transform extension below is derived here.
found: 2026-12-28
---

## Statement

**PROVED.** Suppose $F$ is analytic on $|z|<1$, $F(0)=1$, $F>0$ on $[0,t]$, $\log|F|\le A$. For $0<t<r<1$, integer $k\ge0$, let $P_k$ be the Taylor polynomial of $\log F$ at zero. Write $h_k(w)=\log|1-w|+\Re\sum_{j=1}^k w^j/j$. Then, with multiplicities,
$$
 \left|\log F(t)-P_k(t)-\sum_{|\zeta|<r}
 [h_k(t/\zeta)-h_k(t\bar\zeta/r^2)]\right|
 \le 2A\frac{(t/r)^{k+1}}{1-t/r}.
$$

**CHECKED · extension for bounded symmetric actions.** Let $F_j(z)=\mathbb E e^{z X_j}$, $X_j$ real, symmetric in law, $|X_j|\le M_j$ with $M_j>0$. Use finitely many real weights $c_j$, $M=\sum|c_j|M_j$, $d=\pi/(2\max M_j)$. For $R\ge2x>0$ define
$$
 K(a)=\tfrac12\log\left|\frac{1-x^2/a^2}{1-x^2\bar a^2/R^4}\right|\quad (0<|a|<R),\qquad K(a)=0\quad(|a|\ge R).
$$
Let $\nu$ be the zeros weighted by $c_j$ with multiplicity inside $R$. Then
$$
 \left|\sum c_j\log F_j(x)-\int K\,d\nu\right|
 \le \frac{2Mx^2}{R(1-x^2/R^2)},\qquad
 |K|\le B=\log(1+x/d)+\tfrac12\log(4/3)
$$
on that divisor. In particular replace the integral by
$\int_0^B[\nu(K>u)-\nu(K<-u)]\,du$.
This needs signed counts at levels of a bounded real function. It avoids high inverse moments even when the target lies past the nearest zero.

## Why it works

**CHECKED.** Divide by the factors $(|a|/r)(1-z/a)/(1-z\bar a/r^2)$. Each has boundary modulus one. The remaining analytic log has real part bounded above by $A$, and constant real part at zero at least zero. Fourier extraction from its nonnegative harmonic deficit gives coefficient bounds $2A/r^\ell$. Subtract the germ through $k$ before evaluating the logs. Only the analytic remainder is expanded at the target.

For the extension use radius $R$ and growth $M_j R$. Pair the factors at $a,-a$. Their combined log change from zero is $2K(a)$, and the analytic log has only even powers. Summing orders $2,4,\dots$ gives the error. Boundary zeros cause no difficulty by the maximum principle. The real part of $F_j(u+iv)$ is positive for $|v|<d$ by the cosine bound. Thus both $|a\pm x|/|a|$ and their reciprocals are at most $1+x/d$. The reflected denominator lies in modulus between $3/4$ and $5/4$. Integrate the indicators of the two signs to get the count formula.

## Limits

**CHECKED.** Jensen at $2R$ bounds the absolute weighted number by $2MR/\log2$. Increasing $R$ trades conditioning against count. A zero crossing the outer circle has weight tending to zero. Neither a small signed count nor small total variation follows.

**CHECKED · falsifier from §4.** Remove the bulk exponential from the ring example to obtain $(\cosh^{4n}z+\sinh^{4n}z)^{24n^3}$. The points $\tanh a=e^{i(2j+1)\pi/(4n)}$ are absent from the doubled zero list since raising to $8n$ gives $+1$. For fixed $x>0$, as $R\to\infty$ the kernel near $a=i\pi/4$ stays strictly positive. A fixed small arc around $i$ has order $n$ such preimages on the local inverse branch. Even after exact cancellation the separate absolute cost grows at least as $n^4$, while the true defect is $192n^3[2\log(1+v)-\log(1+v^2)]$ with $v=\tanh^{4n}x$, tending to zero. The source's precision comparison was not replayed.

## Tried on

- Yang–Mills (2026-12-28) · **CHECKED, finite reduction only.** On an even periodic SU(2) side $s$ take $X_s$ the sum of plaquette half-traces under Haar. Multiply direction-$\mu$ links at $y$ by $(-I)^{\sum_{\lambda<\mu}y_\lambda}$. Even periods make this periodic and each plaquette gets exactly one net minus sign. Haar invariance gives symmetry. Centering cancels from the defect. With $s=D,2D$, weights $16,-1$, $M_s=6s^4$, obtain $M=192D^4$, $d=\pi/(192D^4)$. Take $x=\beta$ and $R\ge\max(2\beta,102400D^4\beta^2)$. The error is at most $1/200$. An upper bound $1/200$ on the signed level integral would suffice. Along logarithmic coupling, individual weights cost only $O(\log D)$ with a polynomial number of roots at the displayed minimum radius. **ARGUED, open.** Try certified signed counts before absolute values. Reject a method that fails the ring test or cannot distinguish weak U(1), which has the same sign flip. No such estimate or guarantee of an even admissible side is proved.
- **CHECKED** for a general side the original chart still works when the two logs agree through $D-1$. In $\beta=-b\log(1-z)$ use $t=1-c\log D/D$, $r=1-\log D/D$ with fixed $c>6$ and bounded positive $b$. The action lies in $[0,12s^4]$, giving $A_s=12s^4 b\log 2$. The error is $O(D^{6-c}/\log D)$. **PROVED** in §1 the paper uses a stronger order $4D$ for SU(3), $D\ge5$, where the shortest spin networks are oriented squares. That coefficient is group dependent.
