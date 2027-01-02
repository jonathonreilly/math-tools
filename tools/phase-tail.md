---
name: Double exponential tails from separated harmonics
does: Turns a logarithmic envelope and square mean cancellation by frequency into a uniform tail estimate.
use_when: A sum of dependent periodic terms has separated frequencies only at a fixed harmonic.
kind: concentration
field: Harmonic analysis
status: proved
checked: Codex rederived the two harmonic sums and the double exponential cutoff.
source: https://github.com/Javilop/erdos-878-prime-powers/blob/e8a4673c1e7f64fe6ca8f7fd4cb2ef8788f7e1a8/paper.pdf pp. 2, 5, equations (3)–(4), (11) and Theorem 2
found: 2026-12-26
---

## Statement

**PROVED** Let \(\ell_p=\log p\) for primes \(p\), \(r_p=t\bmod\ell_p\in[0,\ell_p)\), \(\Phi_p=e^{-r_p}(r_p+\ell_p/(p-1))/p\), \(m_p=(p-1)/(p^2\ell_p)\). For any subset of primes in \((P,2P]\), \(P\ge3\), the normalized \(L^2[0,T]\) norm of \(\sum(\Phi_p-m_p)\) is \(O((P\log P)^{-1/2}+T^{-1/2})\). For \(T\ge1\) and measurable \(A\le C_0+\sum_{p\le T^2}\Phi_p\), the fraction where \(A>u\), \(u\ge0\), is at most \(C\exp[-c\exp(eu)]\) with constants depending only on \(C_0\). The latter is the comparison used in the proof.

## Why it works

**CHECKED** Periodizing the positive half-line function \(v e^{-v}\) gives coefficients \(m_p(1+2\pi i h/\ell_p)^{-2}\). At fixed \(h>0\), spacing is \(\gtrsim h/(P\log^2 P)\). Apply the continuous large sieve (the paper gives a squared sinc majorant), then sum norms in \(h\). With \(b=\log P\) the two sums against \((1+(h/b)^2)^{-1}\) with weights \(1,h^{-1/2}\) are \(O(b),O(\sqrt b)\) by integral comparison. Multiplying by \((Pb^3)^{-1/2}\) and, for the second, also \(\sqrt{Pb^2/T}\), gives the estimate.

**CITED** Mertens' prime sum and \(\max re^{-r}=1/e\) give a head envelope \(e^{-1}\log\log y+O(1)\). **CHECKED** For large relevant \(u\), take \(y=\exp(\eta\exp(eu))\). Choose fixed \(\eta\) small so the head plus all means and \(C_0\) is below \(u-1\) and \(y\le\sqrt T\) by the envelope at \(T^2\). The dyadic tail has squared norm \(O(1/y+\log^2(T)/T)=O(1/y)\). Apply Chebyshev.

## Limits

No joint independence is needed. Uniformly summable errors merely change \(c\). I did not check the entire approximation of the original arithmetic sum.

## Tried on

- Yang–Mills (2026-12-26) — ARGUED no transfer to the required fixed coupling. A small exceptional fraction in a continuous parameter can contain every prescribed cutoff.
