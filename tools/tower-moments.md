---
name: Vanishing from a finite matrix of dilation moments
does: Force an exact telescoping identity at every length using estimates on only a few geometric sequences.
use_when: Polynomial division leaves finitely many moments and the boundary factor itself may have large valuation.
kind: multiscale
field: p-adic summation
status: proved
checked: CHECKED the inverse induction by hand and the exceptional matrix at three by Lean kernel reduction in work/DigitChecks.lean. The general digit matrix estimate is attributed to the paper.
source: https://hexagonmath.org/2612.09699v1 §§4–6, especially §5 on detecting the remainder
found: 2026-12-29
---

## Statement

PROVED in the base-eight setting. CHECKED general matrix step. Write $v_p$ of a vector or matrix for the minimum entry valuation. For $r\ge r_0$ suppose square matrices satisfy $C_{r+1}=C_r B+E_r$ over $\mathbb Q_p$, with $v_p(B^{-1})\ge-b$, $v_p(C_{r_0}^{-1})\ge-br_0-d$ and $v_p(E_r)>br+d+b$. If a fixed vector $u$ satisfies $v_p(C_ru)-br\to+\infty$, then $u=0$.

PROVED application. For odd $p$, $u_k=(2k)!(3k)!/(8^k(k!)^5)$, $S(n)=\sum_{k<n}(10k+3)u_k$ starting at zero and $n\ge1$,
$$\frac{S(pn)-pS(n)}{(pn)^4u_n}\equiv-\frac{49H_{p-1}}{4p^2}\pmod p,$$
where $H_j=\sum_{i=1}^j1/i$ and the difference has valuation at least one.

## Why it works

Factor $C_{r+1}=C_r(I+C_r^{-1}E_rB^{-1})B$. The middle inverse is integral by the strict inequality. Induct to get $v_p(C_r^{-1})\ge-br-d$ and multiply the bound on $C_ru$ back.

In the application put $a=8,e=3$ except $a=108,e=2$ at five. Set $v_k=(8/a)^k u_k$, $P(k)=a(k+1)^3v_{k+1}/v_k$. Divide block discrepancies by $Z\mapsto P(X)Z(X+1)/a-X^3Z(X)$. Weighted summation telescopes to $n^3v_n Z(n)$. The remainder of degree below $e$ is detected by $(C_r)_{mj}=\sum_{k<mp^r}v_k k^j$ for $1\le m\le e$, $0\le j<e$. The paper obtains $b=2$, $r_0=d=0$ except $r_0=d=3$ at three, error valuation at least $3r+3$, and residual valuation at least $3r-O(1)$. With the remainder gone, the stronger $4r-O(1)$ discrepancy at $n=p^r$ forces $Z(0)=0$ by continuity. This recovers another multiplier factor.

## Limits

CHECKED at three by factorial sums modulo $3^{14}$, determinant valuation 13 and minimum cofactor valuation 4, giving the required loss 9. The proof needs a fixed remainder vector across heights. In an ordinary real norm the middle inverses may accumulate losses.

## Tried on

- Yang–Mills (2026-12-29) · ARGUED. A finite closure of blocked operators would invite an inverse-growth test. The pressure is needed small at physical size, and no cutoff-independent finite closure or faster error decay is known here. Reject a truncation if it drops a winding contribution of the target size. Untested.
