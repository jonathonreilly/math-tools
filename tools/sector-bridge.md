---
name: Bounding charged eigenvalues by overlap of shifted bridges
does: Turn an average overlap of endpoint shifts and a neutral contraction into an upper bound on every charged eigenvalue.
use_when: A finite symmetry splits a positive transition into sectors, but charged eigenfunctions might concentrate on exceptional orbits.
kind: decay-and-gaps
field: Ergodic theory and reversible Markov kernels
status: conditional
checked: CHECKED by Codex by hand, with the polynomial and budget steps checked in work/Bridge.lean.
source: https://arxiv.org/pdf/2612.40993v1 — §4, Lemma 4.6, pp. 74–78 (weighted kernel idea only). Local derivation below
found: 2026-12-26
---

## Statement

CHECKED here, conditional on the following data. The paper provides the weighted operator viewpoint. The overlap criterion and trace estimate are derived here.

Let $H=(\mathbb Z/2)^b$ with $b\ge1$. Take a self-adjoint Markov operator $M$ on $Y\times H$ with stationary law $m$ times uniform probability, $Y$ standard Borel. From $(x,g)$ draw $y\sim P(x,dy)$ then $h\sim\nu_{xy}$ and move to $(y,g+h)$. Here $m$ is a probability, all kernels are measurable and the choices are independent of $g$. Put $p(dx,dy)=m(dx)P(x,dy)$ and assume $\|P-\Pi\|_{2\to2}\le r<1$ with $\Pi$ projection on constants. For any nontrivial character $\chi$ set
$$
w_\chi(x,y)=\sum_h\chi(h)\nu_{xy}(h),\qquad d_\chi=\int w_\chi^2\,dp .
$$
Every eigenvalue of modulus $l$ in this sector satisfies
$$l^2(l-r)\le(1-r)d_\chi.$$
For each generator $s$ of a fixed generating set put $J_s=\int \sum_h\sqrt{\nu_{xy}(h)\nu_{xy}(h+s)}\,dp$. If $r\le1/2$ and each $J_s\ge1/\sqrt2$, every nonconstant eigenvalue has modulus at most $7/8$.

If also $B=\operatorname{Tr}P^2<\infty$, the sum of absolute $k$th powers off the constant vector is at most $|H|B(7/8)^{k-2}$ for integers $k\ge2$. For $|H|=8$, $B\le512$ and $k\ge128$ this is less than $1/3200$.

## Why it works

Fourier expansion in $g$ gives the kernel $A_\chi=w_\chi P$. For a normalized eigenvector $f$ of this kernel put $u=|f|$ and $a=\int u\,dm$. The absolute Rayleigh quotient and the integrated absolute eigenvalue equation give
$$
l\le \langle u,Pu\rangle\le r+(1-r)a^2,\qquad
la\le \int |w_\chi|u(y)\,dp\le\sqrt{d_\chi}.
$$
Eliminate $a^2$. For $\chi(s)=-1$, the shift exchanges the two signs. Cauchy–Schwarz on each sign bounds the conditional affinity by twice the geometric mean of the sign masses, $\sqrt{1-w_\chi^2}$. Thus $d_\chi\le1-J_s^2$. Every nontrivial character sees at least one such generator. The two scalar bounds with $r,d_\chi\le1/2$ give $l^2(2l-1)\le1/2$, already violated at $7/8$ and increasing above it. For the trivial character use $r$.

A Hilbert–Schmidt $P$ has a square-integrable density against $m$. Multiplying by $w_\chi$ cannot increase its squared integral. Sum over characters and spend two powers on this bound. [Lean source](../work/2026-12-25/b13/Bridge.lean) and axioms cover the scalar elimination, threshold and numerical budgets.

**Alternative with no square roots.** For each generator put $z_s(h)=(\nu(h)-\nu(h+s))/(\nu(h)+\nu(h+s))$, zero when both probabilities vanish, with $\nu=\nu_{xy}$. For $\chi(s)=-1$ pair $h$ with $h+s$ to get $w_\chi=\sum_h\nu(h)\chi(h)z_s(h)$. Thus $d_\chi\le Q_s=\int\sum_h\nu(h)z_s(h)^2\,dp$. It suffices that $Q_s\le1/2$ for every generator. A stronger sufficient test is $\int D_{\rm KL}(\nu\|\nu(\cdot+s))\,dp\le1$, since pairing gives $\sum_h\nu(h)z_s(h)\log(\nu(h)/\nu(h+s))\ge2\sum_h\nu(h)z_s(h)^2$ for the relative entropy. Infinite relative entropy makes this last test inconclusive.

CHECKED way to lower-bound $J_s$. Suppose the joint law of $(x,y,h)$ comes from a path law of positive density $e^{-S}/Z$ against a reference measure. A reference-preserving involution $U_s$ fixing $(x,y)$ and shifting $h$ by $s$ gives
$$J_s\ \ge\ E\exp\big(-(S\circ U_s-S)/2\big)\ \ge\ \exp\big(-E(S\circ U_s-S)/2\big).$$
The first inequality is Cauchy–Schwarz on the fibers of the endpoint map, the second Jensen for integrable cost. An expected cost at most $\log 2$ suffices.

## Limits

A change of orbit representatives translates both conditional laws and preserves $J_s$. The average is under the stationary one-step endpoint law, not two independent orbit draws. A sector estimate alone cannot control the neutral trace. Even complete resampling in $H$ permits arbitrarily high neutral multiplicity. Small overlap of one particular path construction only rejects that construction. This argument needs no noncommutativity.

## Tried on

- Yang–Mills mass gap (2026-12-26) — ARGUED, open. Use a block of $\lfloor D/128\rfloor$ time steps, with three spatial center flips on a full SU(2) slice. After normalizing by the positive ground state, test neutral mixing, the neutral squared trace and all three shifted overlaps. First compute the mean action change of a proposed shift. An abrupt flip pays for an entire transverse sheet, so the simple cost test fails if its mean plaquette trace stays positive uniformly. A weak U(1) model has the same order-two subgroup. The required separation must come from the dynamics. See the [four-box calculation](../work/2026-12-25/b13/transfer.md).
