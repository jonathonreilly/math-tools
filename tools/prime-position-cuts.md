---
name: Controlling first multiples by counting crossings at every cut
does: Bounds displacement and exceptional hits for prime positions in a block whose small factors are prescribed.
use_when: An arithmetic progression starts near its step on one side only and a few forbidden later positions must be avoided.
kind: counting
field: Multiplicative number theory
status: proved
checked: CHECKED by Codex — occupancy induction, the cut at W/j, recovery of the multiplier and a separate sum-of-images check
source: https://github.com/Javilop/erdos-1094-smooth-blocks/blob/c7a4b7228ea44aac06945968e5636d793409f1ff/paper.pdf §6 Lemma 9, pp. 7–9 and proof of Theorem 3
found: 2026-12-26
---

## Statement

PROVED. Here is the input used in the proof, stripped of how the block was found. Take integers $k,A,a,Y$, $0\le a\le A$, $A\ge3$, $A^2\le k/A$ and $(k/A)^2>k+a$. Assume every positive integer $\le k/A$ divides $Y$. Use positions $a+1\le w\le k+a$ with $Y+w\ne0$. Mark a nonempty set of $t$ exceptional positions, first at $T$. At unmarked positions assume the product of **all** prime powers in $|Y+w|$ with prime base $\le k$ is $< k$ (one maximal power per base). Set $U=\min(T,\lfloor k/2\rfloor)\ge k/A$. For primes $k/A<p\le U$ assume exactly $M=\lfloor k/p\rfloor$ positions satisfy $p\mid Y+w$.

Except for at most $E(A,t)$ primes, these positions in order satisfy
$$w_i=i q_i,\qquad k/A<q_i\le p+a,\qquad q_i\text{ prime},$$
are all unmarked and obey $\sum_p(p-q_1)_+\le Ek$ over the survivors. Start $E=0$ and repeat $A-2$ times, computing $F=(A+2)(E+2A+3)$ then adding $2F+At(F+2A+3)+A+1$ to $E$.

## Why it works

For an unmarked hit write its smooth part $pu_i$, $u_i\le M$. Then $u_i\mid w_i$. Any prime $\ell\le k/A$ in $w_i/u_i$ would force an extra power into the entry, since the next power when $\ell\mid u_i$ is at most $A^2$. Thus the quotient is 1 or one large prime.

Process $M=A-1,\ldots,2$ with $B=k/(M+1)$. For each $u\le M$ every earlier surviving prime occupies a distinct position $uq$ with $k/A<q\le B+a$. Two primes above $k/A$ cannot share an unmarked entry. Hence at most $E+A+1$ such positions are free per $u$. Discard current primes hitting those positions or $u$ at an unmarked entry. Discard also marked first hits, possible only for $p\in[T-a,T]$. These cost at most $F$. Now $u_i\le i$ at every unmarked hit, since $w_i\le k+a-(M-i)p\le(i+1)B+a$. In particular $w_1=q(p)$ is a distinct prime in $(B+a,p+a]$.

CHECKED. At a cut $b$ in the group the primes up to $b$, except at most $F$, have already claimed distinct slots up to $b+a$. At most $F+A+1$ arrows can cross left, $q(p)\le b<p$. Integration bounds total left displacement. Independently, replacing the survivor primes by the same number of smallest primes above $B$ saves at most $Fk$ in their sum. Right movements total at most $ak$, giving another bound on left movement. If $w_j=W$ is marked and $q(p)<p$, its arrow crosses the **fixed** cut $W/j$. Otherwise $W/j-a\le p\le W/j$. Discard these primes for each of the at most $At$ choices. Finally the first $i$ quotients $(Y+w_j)/p$ are consecutive integers. A multiple of $i$ cannot occur earlier than $i$ since $u_j\le j$. Thus $i\mid u_i$ and $u_i=i$.

## Limits

The constants grow rapidly in $A,t$. The exact occupancy assumption matters for every lower group. The paper derives it from the binomial condition by counting multiples of each prime power. I did not verify the separate proof producing the bounded displacement of the whole block.

## Tried on

- Yang–Mills (2026-12-26) · ARGUED. No use seen. Energy levels can have multiplicities, and no injection with this one-sided position control is known here.
- Erdős 1094 (2026-12-26) · PROVED in the stated regime. If $p\nmid Y$, the first two positions give a nonconstant prime progression $p,q_2,q_1$. Large steps consume displacement, small steps admit a sieve. ARGUED. Extending to growing $A$ first requires controlling $E(A,t)$ relative to the prime count.
