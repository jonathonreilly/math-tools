---
name: Two-input Cartier sections with degree linear in precision
does: Decide whether a coefficient of a variable power of the binary partition series hits a specified residue.
use_when: The exponent and coefficient index both vary, and a fixed-parameter automaton would have too many states.
kind: computation-to-proof
field: Partitions and automatic sequences
status: proved
checked: CHECKED the invariant, truncation and degree bound and the c = 3 step by hand. Full colour classifications not replayed.
source: https://github.com/sarveshkapre/discoveries/blob/8c8e8715d8111c91f8149a639cdd40c64316693c/solves/binary-partition-thresholds/paper.pdf Theorem 2 pp. 3–4 and §§11–12 pp. 11–12
found: 2026-12-28
---

## Statement

PROVED. Write $F=\prod_{j\ge0}(1-z^{2^j})^{-1}$, $c\ge1$, $e\ge2$, $D=1-z$, $d=e-1$, $B=2^d$, all coefficients modulo $2^e$. To compute $[z^n]F^c$ for a nonnegative integer $n$, start $v=c+1,\ P=D^{d-1}$. For $v=2w+b,\ n=2i+u$ with bits $b,u$, put $t=(c-w)\bmod B$ and
\[
Q_t=\sum_{j=0}^d\binom{t+d}j2^j(-1)^{t+d-j}D^{d-j}.
\]
Replace $(P,v,n)$ by $(\Lambda_u(PD^bQ_t),w,i)$ where $\Lambda_u\sum a_jz^j=\sum a_{2k+u}z^k$. Always $\deg P\le e$. At $n=0$ the answer for the original coefficient is $P(0)$. To ask for existence, keep both index branches and after $v=0$ test reachability of a target constant term with the fixed zero-color-bit transition. For fixed precision the first hit, if it exists, is $O_e(c)$.

## Why it works

CHECKED. Maintain $[z^n]P S_v$ with $S_v=D^{v-d}(F/D)^c$. From $DF=F(z^2)$ obtain $S_v/S_w(z^2)=D^b(1+z)^d((1+z)/D)^{c-w}$. The ratio is 1 mod 2, so its $B$th power is 1 mod $2^e$. Expand $1+z=2-D$ to kill all terms with $j\ge e$. Sectioning halves the degree bound $e+1+d$. For $e=c=3$, the initial product modulo 8 is $1+3z+3z^2+z^3$ giving constants 1 and 3. The finite graph after reading the color needs no repeated vertex on a shortest path. A fixed window of $d$ remaining bits and $c\bmod B$ suffices for each transition.

## Limits

ARGUED. Quotient by odd units only for divisibility or invariant target sets. Do not do so for an arbitrary residue. The finite graph may still be large.

## Tried on

- Yang–Mills (2026-12-28). ARGUED · No direct use. Congruences give no Archimedean control on partition functions.
