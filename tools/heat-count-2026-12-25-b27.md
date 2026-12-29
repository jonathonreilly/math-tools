---
name: Low-energy counting by positive heat polynomials
does: Obtain a volume-order state count from approximate trace powers, also on odd states below a higher threshold.
use_when: There is an accurate doubling identity at integer times, with a separate excitation threshold.
kind: counting
field: Transfer spectra and quantum field theory
status: proved
checked: CHECKED by Codex by coefficient counting, weighted tails, parity convolution and summable threshold shifts
source: https://hexagonmath.org/2612.07015v1 §§4–5 and Appendix C, also https://hexagonmath.org/2612.07019v1 §2 and the earlier O(3) source linked below
found: 2026-12-26
---

## Statement

PROVED for four copies and, in the [earlier O(3) source](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/An-Isolated-Particle-Pole-for-the-Two-Dimensional-O3-Spin-Field-October-4-2026/o3-particle-pole.pdf) §§6–7, two copies. CHECKED common form. At dyadic widths \(w=2^j w_0\) let discrete nonnegative energies with multiplicities have a unique zero and all others at least \(g>0\). Write \(R_w(t)=\sum e^{-tE}\). Put \(k=\lfloor\sqrt w\rfloor\), \(1\le l_w\le C\sqrt{k}\) integral. For a fixed integer \(b\ge2\), assume
\[
 R_w(l_w)\le C,\qquad |R_{2w}(t)-R_w(t)^b|\le C e^{-cw}\quad(l_w\le t\le k,\ t\in\mathbb N)
\]
with fixed \(C,c>0\) for all sufficiently large widths. Then for each \(0<y<2g\) the number below or at \(y\) is \(O(w^{\log_2 b})\). If each level has a sign, the vacuum is even, nonvacuum even levels are at least \(2g\) and the same approximation holds also for the signed traces, the count of **odd** levels obeys that bound for \(0<y<3g\). Uniform constants at every fixed width for all sufficiently fine cutoffs depending on the width give the same estimate for the cutoff limsup.

## Why it works

CHECKED. Choose \(y<y_1\) below the relevant threshold. For \(z\in[y,y_1]\) use \(d=k^{-1/8}\), \(j_0=\lceil k e^{-z-d/2}\rceil\) and \(Q(x)=\Pr(\operatorname{Bin}(k,x)\ge j_0)\). All degrees lie in \([l_w,k]\) eventually. Absolute coefficient sum is at most \(\sum_j\binom kj2^{k-j}=3^k\). CITED Hoeffding gives \(Q(e^{-E})\ge1-\epsilon\) for \(E\le z\), and \(Q(e^{-E})\le\epsilon e^{-l_w E}\) for \(E\ge z+d\), with \(\epsilon=C'e^{-c' k^{3/4}}\). On bounded energies absorb the weight at cost \(e^{O(\sqrt k)}\). Above a large fixed energy use \(2^k e^{-j_0 E}\) since \(j_0\gtrsim k\).

Apply the approximation to the polynomial. The error \(O(3^ke^{-cw})\) is negligible. In the odd case take half the difference of ordinary and signed powers, which selects tuples with odd total parity. Below \(3g\) they have exactly one odd excitation and no other excitation. Below \(2g\) the unrestricted case has at most one excitation. Thus
\((1-\epsilon)n_{2w}(z)\le b n_w(z+d)+O(\epsilon)\)
using the weighted trace for all rejected tuples. Keep the additive error for possibly empty odd counts. Iterate backwards, taking \(w_0\) large enough that the shifts sum to less than \(y_1-y\). Relative errors are summable and \(n_{w_0}(y_1)\le C e^{l_{w_0}y_1}\).

## Limits

PROVED application. If each finite list of \(J\) distinct supported masses forces disjoint positive spectral windows below \(y\) at each of at least \(c_0 w^{\log_2 b}\) orthogonal momenta, then \(J\) is bounded. The momentum range must be common to all lists, the minimum positive weight need not be. For the earlier two-copy case one may use \(y=3m_*/2,\ y_1=13m_*/8,\ g=7m_*/8\) for spin support bottom \(m_*>0\). I did not check the geometric or reconstruction inputs. Polynomial trace accuracy alone is insufficient.

## Tried on

- Yang–Mills (2026-12-26) — ARGUED. Downstream only for isolated glueballs. Test the three spatial doublings with \(b=8\). Stop if the initial heat bound assumes the sought gap or if the signed sector lacks the required even threshold. Untested in Yang–Mills.
