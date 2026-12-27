---
name: Identifying the top level by successive phase overlaps
does: Turns averaged complex-time trace comparisons into an excited-trace bound even when the averaging cannot resolve multiplicities.
use_when: Squaring a Fourier average identifies equal energies, but a large excited eigenspace could masquerade as the vacuum.
kind: decay-and-gaps
field: Spectral theory
status: conditional
checked: CHECKED by hand here. Lean 4.37.1 checks the finite descent, sixth power and counterexample arithmetic. This is an independent conditional application, absent from the source.
source: https://github.com/openai/math/blob/0364b3e06d/preprints/Artin-holomorphy-and-positive-interpolation-December-25-2026/build/main.tex#L1495-L1690 (§5, phase selection) and https://github.com/openai/math/blob/0364b3e06d/preprints/The-strong-Birch-and-Swinnerton-Dyer-conjecture-for-elliptic-curves-over-Q-December-25-2026/build/main.tex#L14594-L14644 (§23, positive moments). Inspiration only, also LIBRARY purity-powers.md.
found: 2026-12-27
---

## Statement

**CHECKED.** Let \(T\ge0\) be bounded self-adjoint with a simple top \(\lambda_0>0\) and \(T^u\) trace class for \(u>0\). For \(s,r\ge u\) define
\[
 \chi_s(v)=\frac{\operatorname{Tr}T^{s+iv}}{\operatorname{Tr}T^s},\qquad
 C_W(s,r)=\frac1{2W}\int_{-W}^W\Re(\chi_s(v)\overline{\chi_r(v)})\,dv,\qquad
 C(s,r)=\lim_{W\to\infty} C_W(s,r).
\]
Zero eigenvalues contribute zero. Suppose
\[
 C(u,u)\ge17/25,\qquad C(s,2s)>1/2\quad(s=2^j u,\ j\ge0).
\]
Then \(\operatorname{Tr}T^u/\lambda_0^u-1\le1/4\). A finite chain up to a terminal time with ground probability strictly above \(1/2\) also suffices.

A finite-window version needs only a lower bound \(\gamma>0\) on \(\log(\lambda_0/\lambda_i)\) for every positive excited eigenvalue. For each comparison use any \(W\) with \(1/(W\gamma)\le c<1\). Replace the self threshold by \((17+8c)/25\) and the cross threshold by \((1+c)/2\), keeping the strict sign for the latter. No spacing among excited levels is needed.

## Why it works

**CHECKED.** Let \(p_s=\lambda_0^s/\operatorname{Tr}T^s\). Integrating a pair of phases gives \(\sin(Wd)/(Wd)\) for log-eigenvalue difference \(d\), interpreted as 1 at zero. The double series is absolutely summable and hence the limit is the dot product of the two probability vectors **grouped by distinct eigenvalue**. Bound contributions within the excited part by its entire mass product, and ground-to-excited contributions by \(c\) times their mass. This gives, also for the limit with \(c=0\),
\[
 C_W(s,r)\le c+(1-c)\big[p_s p_r+(1-p_s)(1-p_r)\big].
\]
The bracket minus \(1/2\) is \(2(p_s-1/2)(p_r-1/2)\). Thus every passing cross comparison transports the side of \(1/2\) backwards. For a fixed operator \(p_s\to1\) by dominated convergence. Now the self bound and \(p_u>1/2\) force \(p_u\ge4/5\). Taking excited ratios at time \(u\), the sum of their sixth powers is bounded by the sixth power of their sum. This preserves all multiplicities.

**CITED / CHECKED.** Motivated by Artin §5's [phase selection](recurrence-positivity-openai-1225-a.md) and the fourth paper's [unweighted moments](squared-moments.md). The library's purity-powers.md treats the ordinary ungrouped purity and gives sharper later purity bounds from that observable. The cross comparisons here repair the loss in a different observable. Lean (work file, not in this library) checks the implication for finite rational weights after clearing denominators, taking the displayed bracket bounds as premises, including the sixth-power inequality and budget. Kernel log (work file, not in this library). Fourier averaging and the infinite spectrum are checked by hand.

## Limits

**CHECKED.** Take one eigenvalue 1 and twenty equal eigenvalues \(1/2\), with \(u=1\). The grouped self score is \(101/121>17/25\). But \(C(4,8)=281/621<1/2\), and the ordinary purity at time 6 is \(4116/7056<3/5\). Repeated top eigenvalues also defeat identification. A single window without a gap bound can merge a near tie. No approximation of \(C\) uniform in the cutoff is claimed.

## Tried on

- **ARGUED · Yang–Mills (2026-12-27), conditional alternative.** Take \(u=\lfloor D/6\rfloor\) on each spatial triple in the four successive axis doublings, provided the powers exist and the transfers meet the hypotheses. The cost per axis is at most \(2/4^6\), and \(30/4096<1/100\). One may shrink \(\gamma\) with box size if the comparison survives a growing \(W\). The supplied minorization would have to be converted to a bound for this very transfer before using it. First test a nearly degenerate low multiplet on the time at which its weight crosses the vacuum. The cross test must then fail. An argument bounding only fixed windows or working also for weak U(1) cannot establish the desired uniform result. Open.
