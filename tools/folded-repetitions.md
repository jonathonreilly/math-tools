---
name: Doubling defects in folded residue counts
does: Forces repeated residues of a blocking set to consume short missing speeds.
use_when: One needs a local packing budget even at composite testing moduli.
kind: counting
field: Diophantine approximation
status: proved
checked: Codex rederived the exceptional count, perturbation and parity exclusion by hand. Lean checked the two short-shift integer implications.
source: https://github.com/yeohj0710/ai-found-math/blob/ccbc448282fb1845c0f7450de68fdf2ad5c1d6b1/studies/lonely-runner-height/paper/Lonely-Runner-Height-EN-HJ-Yeo.pdf §2, Lemma 1, p. 3
found: 2026-12-28
---

## Statement

**PROVED.** Take $N\ge5$ integral and $N-1$ distinct positive integer speeds $V$ with $\max V\le9N/4$. Suppose for every real $t$ some $v\in V$ has $\|tv\|_{\mathbb R/\mathbb Z}<1/N$. Let $p=2N+c$ be odd, $0<c\le N/8$, $p\notin V$. Identify nonzero residues modulo $p$ up to sign using $1\le b\le(p-1)/2$. Put
$$
H_b=\#\{v\in V:v\equiv\pm b\bmod p\},\quad W=\{b:H_b>0,\ H_{2b}\ge2\},\quad T=\sum_b(H_b-2)_+ .
$$
For $E=\{0<e<c:e\text{ even},\ e\notin V,\ 2e\in V\}$,
$$
1+|W|+T\le |E|+\tfrac p2\sum_{q\mid p,\ q\ {\rm prime}}1/q .
$$
Drop the sum for prime $p$.

## Why it works

**CHECKED.** Doubling permutes the classes. Empty classes outnumber multiple ones by $(c+1)/2+T$, since no speed is divisible by $p$. So there are $(c+1)/2+T+|W|$ empty $b$ with $H_{2b}<2$. Charge nonunits to prime divisors. For each unit exception, at $a/p$ with $ab\equiv\pm1$ the only possible blockers have multiplied residue $\pm1,\pm2$. Hence exactly one speed $y$ is in the double class. Choose the sign with $ay\equiv2$.

At $t=(a+c/(Ny))/p$, $y$ hits equality. A new blocker $w$ satisfies $aw-kp=-j$, $j\ge3$, $|jN-cw/y|<p$. Indeed the perturbation increases residues, and positive residues at least three are too far from this particular $kp$. Thus $2w+jy=\ell p$. Substitution gives $|jy-\ell c|<2y$, hence $y<\ell c,\ w>\ell(N-c)$ and $\ell\le2$. For even $y=2b$ we have $b<c$. For odd $y=p-2b$ we have $y<c$, since $\ell=2$ then requires even $j\ge4$. Each odd $i<c$ accounts for at most one of $b=i$ and $b=(p-i)/2$, since these require opposite membership of $i$. Subtract $(c-1)/2$ and charge the remaining even indices to $E$.

## Limits

Count $p+b$ if present. Omitting it breaks the initial identity. Large heights allow $\ell\ge3$. Sparse prime factors matter if $p$ is composite. The later height tables and imported bounds were not verified.

## Tried on

- Lonely runner conjecture (2026-12-28) · **PROVED** local obstruction in the paper. **ARGUED** for increasing the height cap, first enumerate new $\ell=3$ exceptions and test whether the odd pairing survives. Open.
- Yang–Mills (2026-12-28) · **ARGUED** no applicable covering hypothesis on integer speeds.
