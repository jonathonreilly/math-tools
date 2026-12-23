---
name: Mellin sign changes in a winding count
does: Turns a polynomially signed moment into a lower bound on real zero multiplicity including missing poles.
use_when: A global contour counts complex and real zeros together and real samples have an alternating prefactor.
kind: counting
field: Spectral geometry
status: proved
checked: CHECKED by Codex, Rolle bound and both parity counts by hand
source: https://arxiv.org/pdf/2612.33189v1#page=15 (Theorem 6.1, §§6.1–6.3, pp. 15–17)
found: 2026-12-22
---

## Statement

PROVED in §6, CHECKED in this form. Let $M(u)=\int_0^\infty x^u W(x)\prod_{h=1}^d(x-r_h)\,dx$, $r_h>0$, $W\ge0$ positive on an interval, with absolute convergence on an open real interval containing all sample points. It has at most $d$ real zeros there counted with multiplicities. For a real meromorphic function $Z$ on a neighborhood of the indicated interval, take $C\ne0$ real.

- If pole-free on $[1,N]$ and $Z(j)=C(-1)^jM(j)$ at the integers, it has at least $N-1-d$ zeros there.
- On $[1/2,N+1/2]$ suppose the $N$ interior integers are zeros and the only possible poles are simple at $j+1/2$, $0\le j\le N$, of residues $C(-1)^j M(j+1/2)$ with zero meaning removable. If $K$ poles survive there are at least $N+K-1-d$ zeros.

## Why it works

CHECKED. Apply $\prod_h(\partial_u-\log r_h)$ under the integral. Each $(x-r_h)\log(x/r_h)$ is nonnegative, and the result is strictly positive. Conjugating a derivative by an exponential loses at most one zero by Rolle. Between nonzero samples $l$ steps apart one already has $l-1$ zeros. If the moments have the same sign, parity forces at least $l$. Count leading and trailing zeros too. Between genuine poles $l$ apart there are $l$ integer zeros. The left side of the second pole reverses its residue sign, so equal moment signs force at least $l+1$. At most $d$ gaps lose the bonus.

## Limits

Only a lower bound. Subtract from a separately certified total after restoring all poles and comparison zeros. I did not audit the high-dimensional saddle estimates or replay interval certificates.

## Tried on

- Yang–Mills (2026-12-22) — ARGUED, untested. For a signed difference of transfer traces one could count real crossings given a uniform sign-change bound for the spectral measure. Interlacing levels with increasing sign changes defeat that premise. Counting crossings also leaves the magnitude open.
