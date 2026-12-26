---
name: Momentum residues from sine charges
does: Read a conserved translation label from a nonconserved sine-weighted charge at odd prime-power periods.
use_when: A finite-ring transition matrix fragments even after the perturbation breaks the measured charge.
kind: rigidity
field: Quantum dynamics and cyclotomic sums
status: proved
checked: Reader checked the polynomial argument, grid folding and the prime-square limitation
source: https://arxiv.org/pdf/2612.40850 §III B and Appendix C (C1)–(C7), pp. 23–24. Also used in https://arxiv.org/pdf/2612.40866 §IV B
found: 2026-12-26
---

## Statement

PROVED. Let $N$ be even, $0<d<N$, $g=(N,d)$, $m=N/g=p^b$ with $p$ an odd prime and $b\ge1$, $d'=d/g$. In a common basis let a charge have value $q=-4\sum_{\nu}\sin(2\pi d'\nu/m)$ and translation $\tau$ have value $\exp(-2\pi i\sum_\nu\nu/N)$. Occupied labels in each state are either integers or half-integers, with an even number in the latter case. For integers take $\rho=d'\nu$ mod $m$. For half-integers take $\rho=d'\nu$ if $d'$ is even, otherwise $\rho=-(d'\nu+m/2)$.

Then $\Phi(q)=\sum\rho\bmod p$ is well defined. With $h=d'N/p$, $\tau^h=e^{-2\pi i\Phi(q)/p}$ for even $d'$. For odd $d'$ use $(\tau^h+\tau^{-h})/2=\cos(2\pi\Phi(q)/p)$. An operator commuting with $\tau^2$ cannot connect charge spaces with different values of the corresponding function.

## Why it works

CHECKED. The folded label preserves the sine by shifting a half-turn and reflecting. Equal charges give a polynomial vanishing at a primitive $m$th root with coefficient at $j$ equal to the difference of class counts at $j$ minus that at $-j$. By the CITED cyclotomic minimal polynomial this polynomial is divisible over the integers by $\sum_{i=0}^{p-1}X^{im/p}$. Its derivative at one is therefore divisible by $p$, since the divisor and its derivative there are $p$ and $m(p-1)/2$. The derivative is twice the difference of label sums modulo $p$. Finally $h$ is even and half-integer occupations in the folded case reverse the total residue up to a multiple of $m$.

## Limits

For $b\ge2$ shifting all vertices of an occupied regular $p$-gon by one class preserves zero charge but changes the sum by $p$, defeating recovery modulo $p^2$. The rule does not prove connectivity within the allowed blocks. I did not check the full Jordan–Wigner identification or simulation.

## Tried on

- Yang–Mills (2026-12-26), ARGUED. Translation sectors alone do not bound their spectral weight. A rule also requiring special arithmetic box lengths and a free sine basis has no clear Wilson use.
