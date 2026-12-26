---
name: Recovering a rank profile from a missed lift
does: Determines the entire refined nonnegative profile from periodic rank losses and a sharp total budget.
use_when: Repeated drops occur at all lifts of a residue except their own distinguished lifts.
kind: counting
field: Filtered cohomology
status: proved
checked: Reader derived the multiset rule including collisions and checked the two-lift failure. The geometric production of the drops is outside this check.
source: §4, limiting scalar widths https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Abundance-in-numerical-dimension-one-for-terminal-threefolds-in-positive-characteristic-September-24-2026/paper.pdf (https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Abundance-in-numerical-dimension-one-for-terminal-threefolds-in-positive-characteristic-September-24-2026/build/sections/jets.tex#L626-L739) | §5, middle row https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Abundance-in-numerical-dimension-one-for-terminal-threefolds-in-positive-characteristic-September-24-2026/paper.pdf (https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Abundance-in-numerical-dimension-one-for-terminal-threefolds-in-positive-characteristic-September-24-2026/build/sections/laurent.tex#L247-L300)
found: 2026-12-26
---

## Statement

PROVED · In the paper the profiles are ranks. CHECKED · The following form also holds for masses. For positive integers \(M,p\) with \(p>1\), let \(\pi:\mathbb Z/(pM)\to\mathbb Z/M\). Let \(t\ge0\) on the fine group and \(m(a)=\sum_{\pi b=a}t(b)\). Suppose each fiber contains a \(b\) with \(t(b)=0\), and
\[
h'(b)=h(\pi b)-m(\pi b)+t(b)\ge0,\qquad \sum_a h(a)\le\sum_a m(a).
\]
Then \(h=m,\ h'=t\). A sufficient support condition is that the centers lifting \(t\) to integers lie in fewer than \(p\) intervals of diameter less than \(M\).

## Why it works

CHECKED · Evaluate at the missed lift in every fiber. All differences \(h(a)-m(a)\) are nonnegative, hence zero by the total bound. Coincident drops add their multiplicities. With total surplus at most \(\epsilon\), the fine excess has sum at most \(p\epsilon\) under the same hypotheses except for the relaxed total.

PROVED · With periods \(M_{e+1}=pM_e\), the paper has two centers \(-d_e,q+d'_e\). Their refined distribution must also equal the next pair reduced modulo \(M_{e+1}\). Since \(0<d_e<d_{e+1}<M_{e+1}\), the negative centers cannot match. Thus \(d_{e+1}+q+d'_e=M_{e+1}\) when the sum lies strictly between zero and \(2M_{e+1}\). With fixed \(q\), bounded \(d'_e-d_e\) and a common limiting ratio, this forces \(d_e/M_e\to p/(p+1)\).

## Limits

CHECKED · Without a missed lift take \(M=1,p=2,t=(1,1),h=1\). Then \(h'=0\) and the conclusion fails. A sum bound averaged over many refinements cannot be silently substituted for the bound at each refinement.

## Tried on

- Yang–Mills (2026-12-26) · ARGUED, failed as a direct sector count. A proposed two-lift decomposition using center parity must exhibit an empty loss channel in each fiber and a sharp total identity. Two independent losses can already fill both lifts. Positive Boltzmann traces alone give neither premise.
