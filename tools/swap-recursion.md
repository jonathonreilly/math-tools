---
name: Reducing a cycle trace by partial swaps
does: Trade a second copy of an alphabet for a smaller one by averaging independent local swaps.
use_when: A positive permutation average recurs as two identical children between matching symmetrizers.
kind: counting
field: Tensor powers and permutation statistics
status: proved
checked: Verified the unnormalized partial traces, boundary contraction and binomial estimate (Codex, by hand)
source: OpenAI 238 [§8, tensor swap and slowly growing alphabet](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Routing-densities-and-representation-contraction-for-Thorp-sweeps-September-26-2026/paper.pdf)
found: 2026-12-22
---

## Statement

PROVED. Let $\nu$ be any probability on $S_m$, $Z(x)=\mathbb E_\nu x^{\#\mathrm{cycles}(\pi)}$, including fixed points. For integer $q\ge1$ assume $D=\mathbb E_\nu U_\pi\succeq0$ on $(\mathbb C^q)^{\otimes m}$ with ordinary tensor permutations. Let $P$ be the product of the projectors $(I+F_i)/2$ swapping corresponding sites in two copies. Then

$$
 \operatorname{Tr}[P(D\otimes D)P]
 =2^{-m}\sum_{S\subseteq[m]}\operatorname{Tr}\big[(\operatorname{Tr}_{S^c}D)^2\big]
 \le Z(q)Z(1+(q-1)/2).
$$

If the parent operators at $2m$ are exactly these compressions for every integer $q$, starting at one site, then for $b=2^w$, $\log Z_b(1+2^{\lfloor w/8\rfloor})\le C b^{1-\gamma}$ for absolute $C,\gamma>0$.

## Why it works

CHECKED. Expand just one $P$ by cyclicity. Unswapped indices trace separately. Each permutation cycle wholly outside $S$ supplies $q$, and others shorten to permutations on $S$. Thus the partial trace has trace $Z(q)$ and norm at most the expected $q$ to the number of wholly deleted cycles. Positivity permits multiplying these bounds. A uniform subset misses each cycle independently with probability $2^{-|C|}\le1/2$.

CHECKED. Divide the logarithm by $2^w$. At $q=1+2^r,\ r>0$, the recursion stays at $r$ or drops to $r-1$ with equal weights. At $r=0$, Jensen gives $Z(3/2)\le Z(2)^{\log_2(3/2)}$, so each remaining step costs a factor $(1+\log_2(3/2))/2<1$. Failure to hit zero by halfway costs at most $2^r(3/4)^{\lfloor w/2\rfloor}$ by the binomial generating function. Both losses decay exponentially in $w$, absorbing the initial $O(r+1)$.

## Limits

ARGUED. The trace identity works for general finite $D$, but the smaller-alphabet inequality uses a genuine permutation mixture and positivity. The bound still permits a growing trace. I did not verify the full selected-cycle summation.

## Tried on

- Yang–Mills (2026-12-22). ARGUED, open and worth testing. For a replica slab, project onto local swap symmetries and price the missing sectors. First check a plaquette crossing two blocks. A swap confined to one block can change its weight. Without a control of this error the recursion stops. An extensive trace saving by itself falls short of the pressure target.
