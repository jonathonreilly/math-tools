---
name: A relative bound with an additive floor for marked transfer steps
does: Charge a temporal plaquette event between signed endpoints to the larger of a reflected correlation and a prescribed exponential floor.
use_when: A sharp local event has a small positive-kernel majorant but no multiplicative comparison on all signed boundary data.
kind: decay-and-gaps
field: Lattice gauge theory
status: claimed
checked: CHECKED by Codex — one-link comparison, kernel domination and spectral interpolation by hand, discrete interpolation and absorption algebra in Lean 4.36.0
source: https://github.com/marikgoldstein/qed3-mass-gap/blob/ae798153b56caf21b5efdfac843fa8aeece07744/paper/mass_gap_abelian_higgs_3d.pdf §2 (2.4), §10.1 and Appendix B.3–B.4 motivate this extension. The transfer comparison comes from library entry plaquette-moments. The window estimate is derived here.
found: 2026-12-26
---

## Statement

ARGUED here, conditional on using this transfer representation for the desired correlation. Use SU(2) Wilson transfer $T$ on a periodic spatial three-torus of integer side $D\ge3$, Haar probability, $\beta>0$, one factor $e^{-\beta d_p}$ per geometric plaquette, $d_p=1-\operatorname{Re}\operatorname{tr}(U_p)/2$. Split spatial action equally at each end. Work on gauge-invariant boundary $L^2$ and put $U=T/\|T\|$. For any boundary vector $v$ let $F(j)=\langle v,U^jv\rangle$.

Take $n=2r+\ell$, $r\ge0,\ell\ge1$ integers. In the middle $\ell$ steps alone insert a measurable multiplier of modulus at most one, supported on
$$\sum_{p\in S}\beta d_p\ge u |S|,$$
where $u>0$ and $S$ is a nonempty set of distinct **temporal** plaquettes in that window. Denote the resulting window operator, divided by $\|T\|^\ell$, by $A$. For every $0<\theta<1$, $0<q\le1$,
$$
|\langle U^r v,A U^r v\rangle|
\le \big[(1-\theta)^{-3/2} e^{-\theta u}\big]^{|S|}
q^{-\ell}\max\{F(n),q^n F(0)\}.
$$
This also holds for a Hilbert–Schmidt vector with $U$ acting on its left. Norms and matrix elements use the same unmarked transfer throughout.

## Why it works

CHECKED. Take absolute values of the endpoint data **inside the window**. The event indicator times the Boltzmann density is bounded pointwise by $e^{-\theta u|S|}$ times the density obtained by replacing $\beta$ by $(1-\theta)\beta$ just on $S$. The same bound holds for the modulus of the inserted kernel after integration. Use operator norms only after passing to that nonnegative majorant.

CITED idea from the library's plaquette-moments. For central convolution $C_b$ by $e^{-b(1-\cos t)}$ on SU(2), $0<c\le b$ implies
$$0\le C_c\le(b/c)^{3/2}C_b$$
in quadratic-form order. Here are the details required for this use. By the sine character formula and integration by parts the eigenvalue in dimension $j\ge1$ is $2e^{-b}I_j(b)/b$, where $I_j(b)=\pi^{-1}\int_0^\pi e^{b\cos t}\cos(jt)\,dt$. The ratio to the constant mode is $I_j/I_1$. Each adjacent quotient $I_{k+1}/I_k$ is the mean of $x$ under density proportional to $e^{bx}(1-x^2)^{k-1/2}$ on $[-1,1]$. To check this, expand the Fourier integral using $e^{b(z+z^{-1})/2}$, giving $I_k=\sum_{h\ge0}(b/2)^{2h+k}/(h!(h+k)!)$. Termwise integration of the density's power series by the beta integral gives a constant times $b^{-k}I_k$. Its log derivative is the quotient by that series and its second log derivative is a variance. Each quotient is positive and increasing. If $a(b)$ denotes the constant eigenvalue, then $b^{3/2}a(b)$ is proportional to
$\int_0^{2b}e^{-s}\sqrt{s(2-s/b)}\,ds$ by the Haar class density, hence increases. This proves the comparison.

Tensor the inequalities within each slice, compress by the vertex gauge average and multiply on the two sides by the same spatial half-weight. This also proves positivity of the unmodified transfer. Each modified step with $h$ marks has norm at most $(1-\theta)^{-3h/2}\|T\|$. Multiply **norms**, as modified steps need not commute. If $P=[(1-\theta)^{-3/2}e^{-\theta u}]^{|S|}$, the absolute form is at most $P\|U^r v\|^2=P F(n-\ell)$.

CHECKED. By the spectral theorem $F(j)$ is a moment of a positive measure on $[0,1]$. Hölder bounds $F(n-\ell)$ by $F(0)^{\ell/n}F(n)^{1-\ell/n}$ when $\ell<n$. This is at most $q^{-\ell}\max(F(n),q^nF(0))$. At $\ell=n$ use $F(0)$ directly. Independently, [MarkedWindow.lean](../work/2026-12-23/b01/MarkedWindow.lean) proves the endpoint maximum for any nonnegative log-convex sequence $x_j=F(j)/q^j$ and the resulting charge. It needs no division by a possibly zero correlation.

**CHECKED absorption at two times.** Let $F(0)>0$, $0<q<1$, $n=2t$, $\ell=2(t-r)$ with $0\le r<t$, and $g=q^t$. Let $G(2t)$ be the real part of the contribution of paths retained after deletion in this window. Use any bound $P$ for the deleted window operator norm after normalization, for example the mixed-set union bound in [replicated-slab](replicated-slab.md). For $\rho=Pq^{-\ell}<1$ the preceding argument gives
$$
F(2t)-G(2t)\le\rho\max\{F(2t),g^2 F(0)\}.
$$
Here is a sufficient test on the retained paths. For some $b,e\ge0$ require
$$
G(2t)\le b F(t)+e F(0),\qquad bg+e\le(1-\rho)g^2 .
$$
Then $F(t)\le g F(0)$. Indeed, put $x=F(t)/F(0)$ and $y=F(2t)/F(0)$. If $x>g$, Schwarz gives $y\ge x^2>g^2$. Thus the floor drops out and $(1-\rho)x^2\le bx+e$. This is impossible since $b\le(1-\rho)g$ and
$$(x-g)((1-\rho)(x+g)-b)>0.$$
[Absorption.lean](../work/2026-12-23/b01/Absorption.lean) checks this implication with the charge assumed only for $y>g^2$. When $t=2^k s$, repeated Schwarz gives $F(s)\le q^s F(0)$. With $q=e^{-ma}$ and bounded $a\ell$, the deletion rule's logarithmic size threshold plus a fixed increment makes $\rho$ uniformly small even after summing over roots. This only pays for the deleted paths. A bound at one finite time for each member of a generating list need not exclude a slow state of small weight.

## Limits

ARGUED. The floor is essential for signed vectors. See [sharp-plaquette-cut](sharp-plaquette-cut.md). A fixed-period thermal trace with both complementary lengths changing is a different observable. For $\operatorname{Tr}(B^* U^n B U^h)$ hold $h$ fixed and use the Hilbert–Schmidt vector $B U^{h/2}$. Then the endpoint $F(0)$ is $\operatorname{Tr}(B^*B U^h)$ with the same exterior length. Controlling its normalization on the intended sequence is an additional requirement. For mixed temporal and interior spatial sets use the operator norm limit in [replicated-slab](replicated-slab.md) in place of $P$, with $0<\theta<1/2$ and per-face factor $(1-2\theta)^{-3/4}e^{-\theta u}$. The interpolation then applies verbatim. That extension also sums over every root for sufficiently large connected sets. Incompatible windows require separate accounting. Neither the harmonic analysis nor the Yang–Mills application is formalized here.

## Tried on

- Yang–Mills (2026-12-26) · ARGUED. Worked as an estimate for one window. Set $q=e^{-ma}$ with lattice spacing $a$. The penalty is $e^{ma\ell}$, bounded for bounded physical length. At $\theta=1/2$, $u=32$ the per-face factor is $2^{3/2}e^{-16}$. Connected temporal face sets with a fixed root, sharing a link at each adjacency, number at most $400^{j-1}$ at size $j$ by a traversal of a spanning tree of maximum ambient degree 20. Even $400\cdot 2^{3/2}e^{-16}<1/1000$ using $e>5/2$. For a fixed window one can assign a union to its first qualifying set and sum the bounds. This is a rooted estimate. Test whether the complementary good region yields strict transmission for all centered words without a factor per fine root. A massless theory can also have rare defects. There is no such transmission estimate here.
