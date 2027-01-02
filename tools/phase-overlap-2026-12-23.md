---
name: Identifying the top level by successive phase overlaps
does: Bound the full excited trace from one comparison per doubling with a finite frequency range and no input spacing estimate.
use_when: A phase average can confuse a large excited eigenspace with the vacuum and an a priori spectral gap is unavailable.
kind: decay-and-gaps
field: Spectral theory and quantum information
status: conditional
checked: Assistant derived the finite window and sharp threshold by hand. Lean 4.37.1 checked the ordered-ring core and pressure budget.
source: https://arxiv.org/pdf/2612.36987 Supplement Lemma S2 pp. 10–11 (inspiration), extends LIBRARY phase-overlap.md of 2026-12-27, inspired also by https://github.com/openai/math/blob/0364b3e06d/preprints/Artin-holomorphy-and-positive-interpolation-December-25-2026/build/main.tex#L1495-L1690 §5 and https://github.com/openai/math/blob/0364b3e06d/preprints/The-strong-Birch-and-Swinnerton-Dyer-conjecture-for-elliptic-curves-over-Q-December-25-2026/build/main.tex#L14594-L14644 §23
found: 2026-12-29
---

## Statement

CHECKED, independent conditional extension. Let \(T\) be bounded, positive semidefinite and self-adjoint with simple largest eigenvalue \(\lambda_0>0\) and \(T^u\) trace class for some \(u>0\). Count multiplicities. Put
\[
 Z(z)=\sum_{\lambda_i>0}\lambda_i^z,\quad
 A(s)=Z(s)/\lambda_0^s-1,\quad \chi_s(w)=Z(s+iw)/Z(s),\quad s\ge u .
\]
Fix any \(b>1\). For \(s=2^ju,\ j\ge0\), set \(w=2sv/\log b\) and take
\[
 L_b(s)=\frac14\int_{-\pi}^{\pi}\sin |v|
 \left[1-\Re\{\chi_s(w)\overline{\chi_{2s}(w)}\}\right]\,dv .
\]
If every \(L_b(s)<1/(1+b)\), then \(A(u)<1/b\). For a finite chain ending at \(S=2^nu\) require \(A(S)<1/b\) and the tests only for \(s<S\). The common cap cannot be increased. The window \(|w|\le 2\pi s/\log b\) grows with time. It uses no minimum log spacing and no ground normalization in the comparisons.

CHECKED, earlier version retained. For \(C_W(s,r)\) the uniform average of \(\Re(\chi_s(w)\overline{\chi_r(w)})\) on \([-W,W]\), let \(C=\lim_{W\to\infty}C_W\). If \(C(u,u)\ge17/25\) and \(C(s,2s)>1/2\) at all doublings, then \(A(u)\le1/4\). Stop early if the terminal ground probability exceeds \(1/2\). With known \(\log(\lambda_0/\lambda_i)\ge\gamma>0\) off the top, one may use \(C_W\) with \(1/(W\gamma)\le c<1\) and thresholds \((17+8c)/25,(1+c)/2\), respectively.

## Why it works

CHECKED. The even probability density \(\sin|v|/4\) on this interval has cosine transform
\[
 K(z)=\tfrac12\int_0^\pi \sin v\cos(zv)\,dv
 =\frac{\cos^2(\pi z/2)}{1-z^2},\qquad K(\pm1)=0 .
\]
Product-to-sum gives the formula. Always \(K\le1\), and \(K\le0\) for \(|z|\ge1\). Write \(p_i=\lambda_i^s/Z(s),\ q_i=\lambda_i^{2s}/Z(2s)\). Absolute summability gives
\[
 L_b(s)=\sum_{i,j}p_iq_j\big[1-K(2s\log(\lambda_i/\lambda_j)/\log b)\big].
\]
Only a **crossing** needs resolution. If \(A(u)\ge1/b\), take the last dyadic \(s\) with \(A(s)\ge1/b>A(2s)\). Such a time exists by dominated convergence for this one operator, using simplicity. Now \((\lambda_i/\lambda_0)^{2s}\le A(2s)<1/b\) for every excited level. The transform is nonpositive on every ground-to-excited pair. Drop the other nonnegative terms. With \(p=p_0,\ q=q_0,\ h=b/(b+1)\), we have \(p\le h<q\), hence
\[
 L_b(s)\ge p(1-q)+(1-p)q
 =1-h+(2h-1)(1-q)+(h-p)(2q-1)\ge 1-h .
\]
This is the contradiction. No estimates near coincidences among excited levels enter.

CHECKED, stability from the source lemma. Let \(P_s=\sum_i p_i^2\), \(k=2v/\log b\), and \(F_p(t)=\sum_i p_i^{1+it}\), omitting zeros. The complex product in the test equals \(P_s^{-ik/2} F_p(k)\overline{F_q(k/2)}\). Thus sorted probability approximations with respective \(\ell^1\) errors \(\epsilon,\eta\) and an error \(\xi\) in \(\log P_s\) give an error at most
\[
 \sqrt{1+k_*^2}\epsilon+\sqrt{1+k_*^2/4}\eta+k_*\xi/2,\quad k_*=2\pi/\log b ,
\]
by Lemma S2 and \(|e^{ix}-1|\le|x|\). The same estimate applies to countable lists by summing the entrywise bounds. One must track the relative phase, including the log purity. Absolute errors in a tiny purity need not suffice.

CHECKED, sharpness. Take the spectrum of \(T^u\) to be \(1\) followed by \(m\) copies of \(1/(bm)\). At the first comparison \(A(u)=1/b,\ A(2u)=1/(b^2m)\). All within-block differences vanish, and \(K(2\log(bm)/\log b)\to0\). The loss tends to \(1/(1+b)\). All later losses are at most \(4/(b^2m)\) since \(1-K\le2\). Thus every larger cap admits counterexamples.

CHECKED, earlier version. The box average gives \(\sin(Wd)/(Wd)\) on log difference \(d\), with value 1 at zero. In the limit only coincidences survive. For a finite window with the stated gap, ground-to-excited terms are bounded above by \(c\). The average is at most \(c+(1-c)[pq+(1-p)(1-q)]\) with \(p,q\) the two ground probabilities. The bracket minus \(1/2\) is \(2(p-1/2)(q-1/2)\). Cross tests transport the sign backwards from large time. Then the self test gives \(p_u\ge4/5\).

## Limits

CHECKED. Self tests at dyadic times alone fail even with arbitrarily small loss. In \(T^u\) take one 1 and \(m\) copies of \(m^{-3/16}\). At \(s=2^ju\), \(A(s)=m^{1-3\cdot2^j/16}\). This tends uniformly to infinity for \(j\le2\) and uniformly to zero for \(j\ge3\). Each self loss, with any probability window, is at most \(4A(s)/(1+A(s))^2\), yet \(A(4u)=m^{1/4}\). For the earlier test, one 1 and twenty copies of \(1/2\) give \(C(u,u)=101/121\) but \(C(4u,8u)=281/621\). A repeated top alone can give zero loss forever. Without an anchor, finitely many comparisons miss a sufficiently close pair.

CITED. [Complex power sums](surprisal-frequencies.md) motivate testing log ratios. The paper does not prove the transfer criterion. CHECKED. [Lean](../work/Overlap.lean) checks finite pair bounds given the sign, descent, the fourth power and the four-axis budget for \(b=8\) over linearly ordered commutative rings. [Kernel log](../work/lean-a.log). Fourier analysis, spectral limits and logarithms were checked by hand.

## Tried on

- Yang–Mills (2026-12-29) — ARGUED, open. Take \(u=D/4,\ b=8\) for each transfer in the four axis doublings, assuming the powers exist. A cross loss below \(1/9\) everywhere implies \(A(D)\le A(u)^4<1/4096\), sufficient for the pressure budget. The older route uses \(u=\lfloor D/6\rfloor>0\) and the sixth power. First test a near-degenerate multiplet as it loses dominance. Any argument that also passes a single mode with \((\lambda_1/\lambda_0)^u\ge1/8\) has lost a hypothesis. Complex-time control uniform in cutoff remains entirely open.
