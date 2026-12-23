# Four suffix positions give a quadratic obstruction at every pattern length

**CHECKED by hand, with the scalar algebra in [SuffixCheck.lean](../../../work/2026-12-22/b05/SuffixCheck.lean).** This is a separate counting argument prompted by [the length-four argument in §8](https://hexagonmath.org/2612.05759v2). I make no priority claim. The source lists longer patterns among its remaining questions in §10. The arguments here use full-permutation averaging, independent of its finite pattern tables.

Let $\pi$ be a fixed pattern of length $k\ge4$. Of all integers $n\ge k$, at most two can have the same average of $[\pi]$ on every orbit of simultaneous Lehmer rotation. If $4$ divides $k$ there are none. For consecutive patterns, and more generally vincular patterns requiring the last four chosen positions to be consecutive, there are none for **any** $k\ge4$.

### A sign that survives rotation

For a permutation of size $n$ let $\epsilon=(-1)^{L_{n-4}+L_{n-2}}$ with zero-based digits. The moduli are four and two. The sign is invariant and has mean zero over all permutations because the digits form a product of uniform finite alphabets. It depends only on the relative order of the last four values. More concretely it is $(-1)^i$ times the sign of the comparison of the final pair (ascending is positive), where $i$ is the zero-based rank of the first of the four. At size four the two sign classes are exactly the two orbits, each of size twelve.

For classical occurrences write $D_n=\sum_{\sigma\in S_n}\epsilon(\sigma)[\pi](\sigma)$. Equal orbit averages imply $D_n=0$ by summing on the orbits. The converse is unnecessary.

### Count selected suffix positions first

For $0\le r\le4$ let $c_r$ be an integer computed in size $k+4-r$. Use the first $k-r$ positions and choose $r$ of the last four positions. Sum the signs over all such choices and all permutations for which the selected positions, in order, have pattern $\pi$. For any fixed $k-r$ positions in the first $n-4$ places of a uniform permutation, the relative order on those positions together with the final four is uniform. Thus
$$
\frac{D_n}{n!}=\sum_{r=0}^4\binom{n-4}{k-r}\frac{c_r}{(k+4-r)!}.
$$
Here out-of-range binomials vanish. We have $c_4=\epsilon(\pi)=\pm1$. For $r=0,1$, fix the prefix and the unordered set of four suffix values. The number of successful choices is independent of the suffix order, including for $r=1$ because all four single positions are tested. The signs cancel by exchanging the final two entries. Hence $c_0=c_1=0$.

Set $h=n-k$. Multiplication by $(k+2)!(k-3)(k-2)$ gives
$$
(k+2)!(k-3)(k-2)\frac{D_n}{n!}=
\binom{n-4}{k-4}
\left((k+1)(k+2)(k-3)(k-2)c_4
+(k+2)(k-2)h c_3+h(h-1)c_2\right).
$$
The binomial is positive. The parenthesis has degree at most two and nonzero constant term, which proves the bound. Any positive integer root also divides $(k+1)(k+2)(k-3)(k-2)$. Testing roots merely locates sizes where this witness is silent.

### Why multiples of four never have an exception

For $c_3$, each of four choices of the omitted suffix position permits $k+1$ ranks for that omitted value, fixing the other entries. Hence $c_3$ is even.

For $c_2$, let $i<j$ be the ranks of the two selected suffix values among the $k$ chosen values, starting at zero. The two additional values may enter slots before, between or after these ranks. There are respectively $a=i+1$, $b=j-i$, $c=k-j$ slots. For a fixed interleaving by value, sum the sign over the orders of the four suffix values in which the selected pair has its prescribed order. If one selected value is first, the other two final entries can be swapped freely. If an extra value is first and a selected value second, the same cancellation applies. Only the orders with the two selected values last survive. The sum is therefore the orientation of the selected pair times the sum of $(-1)^{\rm rank}$ over the two extra values, ranked within the four.

This sum vanishes when the extras are adjacent by rank, including both in one gap. Ranks $0,2$ contribute $+2$ in $ab$ ways and ranks $1,3$ contribute $-2$ in $bc$ ways, before the orientation sign. Thus $c_2=\pm2b(a-c)$. If $4\mid k$, then $a+b+c=k+1$ is odd. Either $b$ is even or $a,c$ have the same parity. Thus $4\mid c_2$. The constant term has exactly two factors of two because $k-2$ and $k+2$ are both $2$ modulo $4$, while $k-3$ and $k+1$ are odd. The linear term is divisible by eight since $c_3$ is even. So is the last term since $h(h-1)$ is even. The parenthesis is always $4$ modulo $8$. At $k=4$ this recovers the obstruction in the source without computing any pattern table.

### Consecutive patterns and a class of vincular patterns

Use the same sign. A vincular occurrence means an increasing position tuple of relative pattern $\pi$ with specified neighboring positions required to be adjacent. Unspecified gaps allow either choice. Assume the last three gaps are required adjacencies, so in particular all consecutive patterns of length $k\ge4$ qualify.

Compute the expectation of the signed count in a uniform permutation by summing over allowed position tuples.

1. A tuple ending before the penultimate position contributes zero. Swapping the last two values preserves the occurrence and the first digit of the sign and flips the final comparison.
2. Every tuple ending at the last position contains the whole final four. Its contribution is the same fixed sign $e=\epsilon(\pi)$ times $1/k!$, because its relative order is uniform.
3. Every tuple ending at the penultimate position includes the first three of the final four. Given an occurrence, write those three values in order as $A,B,C$. The unselected final value $X$ has $k+1$ equiprobable ranks among the selected values and itself. This follows by considering the uniform relative order on just these $k+1$ positions. The sign is $(-1)^{1_{B<A}+1_{C<A}+1_{X<A}}$ times the comparison sign of $C,X$. Move the rank of $X$ across $A$ by one step. The parity flips and the comparison with $C$ stays fixed, since $C$ is distinct from $A$. Both signs occur. The absolute contribution of the tuple is strictly less than $1/k!$.

There is at least one tuple of type 2, namely the terminal block of length $k$. Translating a tuple of type 3 one place right injects it into those of type 2 while preserving all required adjacencies. Thus cancellation is impossible. This last injection would need rechecking for an anchored mask. It uses no assumptions on the first $k-4$ gaps.

**CHECKED scope.** Lean output covers the two-root implication, divisibility given the gap sum, nonvanishing at multiples of four given the parities, and the strict scalar imbalance when both signs occur. The permutation interpretation, the injection, counting and normalization are hand proofs. The author's formal package was not used.

### A zero witness can hide unequal means

**CHECKED by exact enumeration.** For $4\le k\le n\le8$ I counted classical subsequences by deleting one position at a time, standardizing, and accounting for the $(n-k)!$ orders of deletion. This calculation of $D_n$ uses no suffix coefficients. It agreed with the quadratic for every pattern in range. Direct consecutive-window counts gave no zero signed sum. See [code](../../../work/2026-12-22/b05/test-suffix.py) and output.

The first classical zeros in this range occur for four length-five patterns at $n=8$. For $31524$ in one-based notation, $c_4=1$, $c_3=-4$, $c_2=0$, so the parenthesis is $252-84h$. It vanishes at $h=3$. Directly rotating the all-zero code and the code $(1,0,0,0,0,0,0,0)$ gives orbit sums $518$ and $480$, respectively, over $840$ terms each. The means differ. This finite check is separate from the Lean algebra.
