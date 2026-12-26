---
name: A fixed-marginal path to a transfer purity bound
does: Bound the full trace defect by the integrated residual of a log kernel derivative after removing both one-end contributions.
use_when: One can disconnect the two faces of a slab by varying a seam but the two separate boundary responses are extensive.
kind: decay-and-gaps
field: Transfer operators and probability
status: conditional
checked: Codex derived scaling and the mixture path by hand. Lean 4.37.1 checked the finite projection cost, affinity inequalities, mixture algebra and scalar implications. Wilson uniformity is open.
source: https://arxiv.org/pdf/2612.40526#page=7 §5, (5.3)–(5.5) and https://arxiv.org/pdf/2612.40581#page=4 supplement Lemma 5 and https://arxiv.org/pdf/2612.40513#page=14 §3.4. Inspiration only. New derivation in this entry and ../work/Seam.md.
found: 2026-12-26
---

## Statement

**CHECKED, conditional application.** This synthesis is separate from the three papers. Let \(K_s(x,y)>0\) be continuous on compact metric spaces with full-support probability measures \(dx,dy\), continuously differentiable in the uniform norm for \(0\le s\le b\). Suppose \(K_0\) is a product. Let \(\mu,\nu\) be the marginals of \(K_b^2\,dx\,dy/\|K_b\|_{HS}^2\) (pointwise square). Let \(\pi_s\) be the unique scaling of \(K_s^2\,dx\,dy\) by positive continuous one-variable factors with these same two marginals. Write
\[
 S_s=\partial_s\log K_s,\quad
 v_s^2=\inf_{a,c}\int (S_s-a(x)-c(y))^2\,d\pi_s,\qquad
 L=\int_0^b v_s\,ds
\]
where the functions range over the marginal \(L^2\) spaces. With \(A=K_b^*K_b\),
\[
 1-\frac{\operatorname{Tr}(A^2)}{(\operatorname{Tr}A)^2}\le 2L^2 .
\]
Any explicit pair \(a,c\) gives an upper bound. In particular \(L\le1/55\) gives \(\log[(\operatorname{Tr}A)^2/\operatorname{Tr}(A^2)]\le2/3023\).

**CHECKED converse allowing the path to vary.** Write \(P=\operatorname{Tr}(A^2)/(\operatorname{Tr}A)^2\). Keeping the endpoint kernel fixed, the infimum over all such paths satisfies
\[
 (1-P)/2\ \le\ \inf L^2\ \le\ \pi^2(1-P)/4 .
\]
The upper bound uses a mixture of two probability laws. It need not hold along a particular physical interpolation.

## Why it works

**CHECKED.** Relative to \(\mu\nu\), write \(p_s=d\pi_s/d(\mu\nu)=K_s^2 e^{f_s(x)+g_s(y)}\), absorbing the reference change in the factors. To impose row totals take \(f=-\log\int K_s^2 e^g\,d\nu\), then perform the symmetric column update for \(g\). Work modulo constants in the oscillation norm. Each update differentiates to a negative conditional average. If \(m\le K_s^2\le M\) with \(m>0\), all its rows dominate \(m/M\) times the same normalized tilted input measure. Hence it contracts oscillation differences by \(1-m/M\). The composition has a unique fixed class. The constant discrepancy is zero by total mass one. Differentiability follows by fixing one value of \(g\) and inverting identity minus the derivative by the convergent geometric series.

Now \(r_s=\tfrac12\partial_s\log p_s=S_s+\tfrac12(f_s'+g_s')\) has both conditional expectations zero by the fixed marginals. It is the least-squares residual, so \(\|\partial_s\sqrt{p_s}\|_2=v_s\). Since \(p_0=1\), the final affinity \(u=\int\sqrt{p_b}\,d\mu\,d\nu\) satisfies \(2(1-u)\le L^2\). It is the inner product of the normalized kernel with the unit product of square roots of the marginal densities. The largest singular value of that normalized kernel is at least \(u\), so the purity is at least \(u^4\). Use \(1-u^4\le4(1-u)\) and \(-\log P\le(1-P)/P\).

For the converse put \(B=K_b/\|K_b\|_{HS}\) and let \(h,k\) be its row and column \(L^2\) norms. They are the marginal square roots. Pointwise \((BB^*B)(x,y)\le h(x)\|B\|_{\mathrm{op}} k(y)\le h(x)k(y)\) by Cauchy–Schwarz. Pair with the nonnegative \(B\) to get \(P\le u\). Take the path
\[
 K_t=\|K_b\|_{HS}\sqrt{\cos^2(t) h^2 k^2+\sin^2(t)B^2},\quad 0\le t\le\pi/2
\]
with pointwise squares. Its normalized square already has both required marginals. Write \(z=B/(hk)>0,\ C=\cos^2 t+z^2\sin^2 t\). The pointwise squared speed of \(\sqrt C\) is
\[
 \frac{(z^2-1)^2\sin^2t\cos^2t}{C}
 = z^2\cos^2 t+\sin^2 t-z^2/C .
\]
Using \(\int_0^{\pi/2}dt/C=\pi/(2z)\) by tangent substitution, its integral in time is \(\pi(z-1)^2/4\). Average under \(\mu\nu\) and apply Cauchy–Schwarz in time to get \(L^2\le(\pi^2/4)(1-u)\). This proves the converse.

## Limits

The estimate charges path length. Even a path returning to a product can be expensive. The scaling condition number can deteriorate with the cutoff. Its contraction constant proves differentiability only and does not enter the target bound. Ordinary unscaled expectations cannot be substituted for \(\pi_s\). A conditional expectation of a full seam energy given **both** boundary configurations is needed. Bounds before this conditioning can pay the entire microscopic area.

## Tried on

- Yang–Mills (2026-12-26) — **CHECKED** for four finite rectangles, **ARGUED** for the cutoff limit. At a common coupling use a half-period transfer in each successive doubling. Four bounds \(L\le1/55\) give a total at most \(30/3023<1/100\). The [worked test](../work/2026-12-25/b09/Seam.md) isolates the first mixed term, compares SU(2) and U(1), and gives a two-event rejection test. The first three Taylor orders vanish for both groups. The uniform Wilson length bound remains open.
- Classical spin systems (2026-12-26) — a single shared binary label is a fast obstruction. Test bounded opposite-face functions for covariance exceeding \(2/55\) anywhere on the scaled path.
