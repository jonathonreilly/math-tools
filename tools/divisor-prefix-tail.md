---
name: A divisor tail from the first small prime factors
does: Gain the inverse square root of a logarithm over a moment bound while sieving many shifted integers together.
use_when: A divisibility sieve controls small moduli and a borderline union bound loses a logarithmic factor.
kind: bound
field: Analytic number theory
status: proved
checked: CHECKED by Codex — checked the class forced by a prefix, the two possible squarefree counts, and cancellation of exponents at the threshold
source: https://github.com/Javilop/erdos-826-divisor-envelopes/blob/7caecea0a11c657ed762dfb1facb685b8a514a55/paper.pdf §§2–4 pp. 3–6, Lemmas 1–2, (7)–(11) and Theorem 1
found: 2026-12-26
---

## Statement

PROVED. Put $T=\log X,\ L=\log T$. Choose $L\le w=o(T)$ and nonnegative $u_k$ bounded termwise by a fixed summable sequence. Set $b_p=\lceil\log w/\log p\rceil,\ Q=\prod_{p\le w}p^{b_p}$. Start with $n=Qm\in[X,2X]$. In band $j$ of primes $p>w,\ X^{2^{-j-1}}<p\le X^{2^{-j}}$, forbid $p\mid n\pm k$ for each $u_k\ge2^{-j}$. Use $j_0\le j\le J=\lfloor\log_2(T/\log w)\rfloor$ with $j_0$ sufficiently large and fixed. Suppose the counts $h_j=2\#\{k:u_k\ge2^{-j}\}$ satisfy $h_J\le w/4,\ \sum h_j\ll w$.

For a uniform survivor, either sign, $N=n\pm k,\ 1\le k\le3X,\ v_k=\min(1,\max(u_k,\log w/T))$, fixed $s>0$, $z=2^s$ and any $y>0$,
$$
\Pr(N>0,\ \tau(N)>y)\ll
\frac{\tau(k)^s}{y^s}\prod_{p\mid k}(1+C_s/p)
\frac{v_k^{1-z}}{\sqrt{\log(2/v_k)}} .
$$
Here $\tau$ counts positive divisors and constants may depend on the sieve parameters and $s$.

## Why it works

PROVED. Write $r_p$ for the number of distinct forbidden residue classes, zero elsewhere, and $W(p)=(1-r_p/p)^{-1}$. Lemma 1 counts survivors up to constants by $(X/Q)\prod_p W(p)^{-1}$. Its upper bound permits one extra excluded class per band prime and prescribing $m$ modulo $d\le X^{1/4}$ at cost $1/d$, omitting primes of $d$ from the product. The paper truncates inclusion-exclusion separately at even orders about $D_0(h_j+j+1)$, making the sum of orders weighted by $2^{-j}$ small via summability.

CHECKED. Divide $N$ by $\gcd(N,Q)$, which divides $k$, leaving $V$. Each $d\mid V$ forces one class of $m$ mod $d$. At $p\le w$ and $p^t\mid V$ one has $p^{b_p}\mid k$ and $(Q/p^{b_p})m\equiv\mp k/p^{b_p}\pmod{p^t}$.

PROVED. Take the longest initial product $b\le X^{1/4}$ of the prime factors of $V$ in ascending order with multiplicity. For next prime $p_*$ put $\ell=\max(1,\lfloor T/\log p_*\rfloor)$, or 1 if finished. Then $\tau(V/b)\le2^{2(\ell+1)}$, and $\ell\ge8$ implies $b>X^{1/8}$. Call $p>w$ available if this shift's residue was not excluded. Define $M=\sum W(p)/p$ on available $p\le X^{1/\ell}$. One has $M\le\log(C/v_k)$ by the lower bound on available primes and $\sum_{p>w}r_p/p^2=O(1)$. Available primes up to $X^{1/(\ell+1)}$ outside $b$ must miss. The adjusted sieve thus bounds this prefix probability by
$$ \ll b^{-1}e^{-M}\prod_{p\mid b}W(p)e^{W(p)/p}. $$

CHECKED. Sum in unit intervals of $\log\tau(b)$ with inserted weight $\tau(b)^s b^{D\ell/T}$, $D>8(2s\log 2+2)$ and $\ell\le T/(4D)$. Separate small primes and repeated powers by Euler products. For each fixed separated part the remaining squarefree count $r$ has at most two values since $2\log 2>1$. Its total weight at fixed $r$ is bounded by $\lambda^r/r!$ with $\lambda=zM+O_{D,s}(1)$ by allowing ordered draws. The largest term costs $O(e^\lambda/\sqrt{1+\lambda})$. Summing all $r$ before the interval restriction would lose the square root. Undoing the inserted weight gives a geometric sum in the log intervals and $e^{-D\ell/8}$ for $\ell\ge8$, enough for the discarded tail. Larger $\ell$ implies primes bounded by $e^{4D}$ and one can use $b^{-1}\le X^{-1/16}b^{-1/2}$.

PROVED application. Put $a=e^{1/e},\ s=1/\log 2,\ w=T/L^2,\ u_k=\tau(k)^{s/e}/(k(\log(2k))^a g(k))$. For nondecreasing $g\ge1$ with $\sum_{j\ge1}1/(jg(2^j))<\infty$, the paper checks $h_j=o(2^j/j)$. Set $y=Ck^{e\log2}\log(2k)^{(ea-1/2)\log2}g(k)^{e\log2}$. The tail bound simplifies to $O(C^{-s}u_k\prod_{p\mid k}(1+C_s/p))$ since $z=e$ and the square root supplies the missing half power. The mean divisor moment on dyadic intervals gives summability. A large fixed $C$ leaves at least $X\exp(-cT/L^2)$ centers simultaneously satisfying these bounds for all positive shifted arguments and nonzero shifts, using the elementary divisor bound beyond $3X$.

## Limits

ARGUED. Counting a prefix requires both a congruence and missing smaller primes. The extra-class version of the sieve is essential. I checked the exponent arithmetic and the local count, without auditing all uniform sieve remainders.

## Tried on

- Yang–Mills (2026-12-26) · ARGUED. No direct use seen. The gain relies on approximate Poisson point probabilities in a discrete count. A positive expansion with only a moment bound does not supply these.
- Erdős–Straus divisor bounds at shifts (2026-12-26) · PROVED partial result. The desired linear forward bound remains outside this construction.
