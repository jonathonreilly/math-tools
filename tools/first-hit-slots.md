---
name: First-hit losses with a compressed color state
does: Rejects every completion of a partial two-color cover by charging disjoint overlaps in a one-dimensional dynamic program.
use_when: Future sets can be colored either way and adding their separate capacities counts the same demand many times.
kind: computation-to-proof
field: Combinatorial number theory
status: proved
checked: CHECKED by Codex — disjoint first-hit charges, direction of relaxation and the first interval by hand
source: https://github.com/Javilop/erdos-467-prime-covers/blob/6b22ed25d878cf3c7b1190837737745cbeecb187/paper.pdf §§2–4 Lemmas 2–4 pp. 2–4
found: 2026-12-26
---

## Statement

PROVED criterion. Each prime through $z$ is red or blue and chooses one residue, and each color must cover $1,\dots,z-1$. Fix integers $3\le x\le z\le y$, colors $A,B$ of an initial prime segment through at most $x$, remaining increasing primes $Q$ through $x$, $N=x-1,\Delta=\pi(y)-\pi(x)$. For $C=A,B$ bound survivors in $h$ terms of any progression of step coprime to $C$ by $L_C(h),U_C(h)$. Start with $h,h$ and on adjoining $p$ use
$$L'=\max(0,L(h)-U(\lceil h/p\rceil)),\quad U'=U(h)-L(\lfloor h/p\rfloor).$$
For nonnegative integer weights $s,t$ put $a_q=sU_A(\lceil N/q\rceil), b_q=tU_B(\lceil N/q\rceil), H_q=\max(a_q,b_q)$. For each free $p<q$ take $0\le m_{pq}\le\lfloor N/(pq)\rfloor$ integral and form
$$c_C(p,q)=[L_C(m_{pq})-\sum_{r\in Q,r<p}U_C(\lceil m_{pq}/r\rceil)]_+.$$
Give $p$ exactly $w_p=\lfloor S/p\rfloor$ slots for fixed positive integer $S$. Distribute each charge as evenly as possible among its slots, ignoring zero-slot primes. Let $\ell_{C,q}(j)$ sum the $j$ cheapest earlier slots for that color and $q$.

Start with $F(0)=0$, other costs infinite. If $W$ slots precede $q$, minimize into a fresh array from each finite $F(r)$ by adding either $H_q-a_q+s\ell_{A,q}(r)$ at $r+w_q$ or $H_q-b_q+t\ell_{B,q}(W-r)$ at $r$. After all $q$, reject if
$$sL_A(N)+tL_B(N)-\max(s,t)\Delta-\sum H_q+\min F>0.$$

## Why it works

CHECKED. In the $p,q$ intersection take $m_{pq}$ terms and exclude every earlier free hit of either color before $p$. The remaining sets for different $p$ are disjoint by least free hit. Same-color losses must be paid at $q$. Splitting primes into slots can only lower the charge for any real coloring. Each extra prime hits at most one of the first $N$ positions. With $x=3,y=6$, empty prefix and unit weights the deficit is $4-1-2=1$ already.

## Limits

The paper reports a computer-assisted exclusion through $10^8$. I did not execute its checker or certify that range in Lean. The card establishes the implication for a leaf only.

## Tried on

- Yang–Mills (2026-12-26) · ARGUED. No direct use. A partition-function contribution need not have a nonnegative unique first hit.
- Erdős 467 (2026-12-26) · ARGUED, open beyond the reported range. Test a new interval with the cheapest-slot relaxation before increasing branch depth.
