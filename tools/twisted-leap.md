---
name: Residue exclusion from a displaced p-adic zero
does: Certify nonvanishing on an entire progression by locating the only analytic zero outside its allowed indices.
use_when: Modular tests keep finding possible zeros but a phase twist is constant along each candidate progression.
kind: computation-to-proof
field: Linear recurrence sequences
status: proved
checked: Codex checked the valuation bound and the Gaussian-integer twist by hand.
source: Hexagon 2612.05911v1 [§5.3, Lemma 22 and example (8), pp. 22–24, §6.2](https://hexagonmath.org/pdf/2612.05911v1#page=22)
found: 2026-12-22
---

## Statement

PROVED locally in this survey, which credits earlier leapfrogging work. Let $p$ be prime, $L\ge1$ an integer, $0\le r<L$, and $u_{Lk+r}=f(k)$ for $k\in\mathbb N_0$. Suppose $q\in\mathbb Q\cap\mathbb Z_p$ and $f(q+y)=\sum_{j\ge m}a_j y^j$ converges on $\mathbb Z_p$, with $m\ge1$, all $a_j\in\mathbb Z_p$, $a_m\ne0$, $\nu=v_p(a_m)$. For $k\equiv q\bmod p^{\nu+1}$ and $k\ne q$,
$$v_p(u_{Lk+r})=\nu+m v_p(k-q).$$
Thus an inadmissible rational index $q$ rules out its entire residue class. For an admissible index it isolates that zero.

## Why it works

CHECKED. Higher terms have valuation at least $(m+1)v_p(k-q)$, strictly larger. To find a displaced zero for an exponential polynomial, change phases only where they preserve the values on the chosen progression, then check the specific interpolant at $q$.

Example from §5.3. For $u_n=(1+4i)^n+(1-4i)^n+n$, reduction modulo four leaves $n=2\bmod4$. Embed $i\equiv2\bmod5$ in $\mathbb Z_5$. Both $A=-(1+4i)$ and $B=i(1-4i)$ are $1\bmod5$. On this progression $u_n=A^n-B^n+n$. For $C\in1+5\mathbb Z_5$, binomial expansion gives $C^x-1\in5x\mathbb Z_5$ since $v_5((C-1)^j/j)\ge1$. Hence the interpolant at $x=4k+2$ is $x$ times a unit. Its only zero is at $k=-1/2$.

## Limits

This is a certificate given the exact leading term. Approximating a coefficient cannot prove that it vanishes. A twisted algebraic zero in isolation need not be a zero of the chosen interpolant. I did not audit the survey's conditional reductions or run its software.

## Tried on

- **Yang–Mills (2026-12-22)** ARGUED, no direct use. Exact nonvanishing gives neither a real lower bound on spectral separation nor a fixed recurrence as the cutoff changes.
- **Skolem problem (2026-12-22)** Open in general. Try isolated classes when modular exclusion stalls. An identically zero interpolant or unknown multiplicity blocks this certificate.
