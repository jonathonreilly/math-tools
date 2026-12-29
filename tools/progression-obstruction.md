---
name: Synthetic progressions for testing determinant bounds
does: Exhibit large sets passing every allowed spacing inequality even when their nodes have no required arithmetic origin.
use_when: The proof uses only a Vandermonde bound for each tuple size and treats different powers independently.
kind: counterexample
field: Analytic number theory
status: proved
checked: CHECKED by Codex by cancellation of the superfactorial and monotonicity in the tuple size.
source: https://doi.org/10.5281/zenodo.25650282 §§9.1–9.4, Lemma 9.3 and Thm 9.4, pp. 21–23
found: 2026-12-26
---

## Statement

**PROVED.** Fix integers $2\le l<m$, $Y=\lambda l$, $\lambda\ge2$, $K=\log m/\log l$, $K_Y=\log m/\log Y$, $b=1+K-K_Y$. For integer $2\le\kappa\le K_Y-1$ choose any integer
$$
g\ge \exp\left(\frac{\log Y}{2K^2}(\kappa+b)^2\right).
$$
The set $S=\{l+jg:1\le j\le\lfloor(Y-l)/g\rfloor\}$ passes the following tests. For any increasing $N$ nodes $v_0,\dots,v_{N-1}$ in $S$, positive integers $r_0+r_1=N$, $r_1\le\kappa$, tested only if $v_{N-1}^{N-1}<m$,
$$
\left(\prod_{j=0}^{N-1}j!\right)v_0^{r_1(\kappa+r_0)}
<2m^{r_1}\prod_{j<i}(v_i-v_j)
\prod_{\substack{0\le\alpha<r_0\\0\le\gamma<r_1}}(\kappa+\alpha-\gamma).
$$
The paper's admissibility rule tests a subset of these tuples.

## Why it works

**CHECKED.** Spacing gives a Vandermonde lower bound $g^{N(N-1)/2}\prod j!$. Write $a=K_Y-\kappa\ge1$. After cancelling the factorials the log to cover is at most $r_1(N-a-r_1)\log Y$. If positive, it is at most $(N-a)^2\log Y/4$. Now $N<K+1$ by the tuple condition. The function $(N-a)^2/[N(N-1)]$ increases for $N>a$, since $2/(N-a)>1/N+1/(N-1)$. Its value at $K+1$ is less than $(\kappa+b)^2/K^2$. This proves the test simultaneously for all shapes.

**PROVED** application. In §9 the paper puts such a progression at each of about $K/\sqrt{\log Y}$ successive powers just above the low-power cutoff. Each permitted upper count must accommodate its progression. Combined with the mass inequality of §6 this precludes a certificate at $\lambda\ge C(\log l)^{3/2}/\sqrt{\log\log l}$ for fixed $C>3$, $l$ sufficiently large, $2\le\lambda\le l$, within Definition 9.2.

## Limits

The synthetic sets need not contain primes. They need not be compatible across exponents. No claim about actual gaps follows from their existence. I checked the progression lemma, not all effectivity constants.

## Tried on

- Yang–Mills (2026-12-26) · ARGUED, methodological use only. Try a different artificial transfer spectrum at each cutoff. Such examples refute a proposed implication only if they pass **every** hypothesis, including any common-family constraints.
- Erdős problems 683 and 961 (2026-12-26) · ARGUED, test a proposed improvement on these sets first. Correlated exponents or arithmetic tests outside this class can escape the obstruction.
