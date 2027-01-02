---
name: Transferring a reversible entropy drift through a resolvent
does: Return a bound for the updated density to the input density with a quadratic small-step loss.
use_when: An implicit Markov step obscures cancellation against the incoming reference law.
kind: bound
field: Kinetic theory
status: proved
checked: CHECKED the two square completions and mass normalization by hand.
source: https://arxiv.org/pdf/2612.36337v1#page=18 PDF pp. 18–19, §3, entropy transfer lemma
found: 2026-12-28
---

## Statement

**PROVED, finite version.** Let $A g(x)=\sum_y k_{xy}(g(y)-g(x))$ on a finite space, $k_{xy}\ge0$ reversible for a positive measure $\mu$. Write integrals against $\mu$. For positive densities $F,p$, $h>0$, let $q=(I-hA)^{-1}F$. If $\int Aq\log(q/p)\le\int q\Phi$ and $|\Phi|\le M$, then
$$\int \frac{q-F}{h}\log(F/p)\le\int F\Phi+\min(2M,hM^2/4)\int F.$$
Two possible choices are $\Phi=Ap/p$ and $\Phi(x)=\tfrac18\sum_y k_{xy}\log^2(p(y)/p(x))$. One may use different choices on different reversible parts of the generator and sum the resulting functions.

## Why it works

**CHECKED.** For the first choice move $A$ by reversibility and use $\log z\le z-1$ on the ratio of $q/p$ across an edge, then interchange endpoints. For the second symmetrize and use
$$(a-b)(u-\log(a/b))\le(a-b)u-2(a-b)^2/(a+b)\le(a+b)u^2/8.$$
Take $a=q(y),b=q(x)$ and $u=\log(p(y)/p(x))$. The resolvent identity gives the input log by subtracting $h^{-1}\int(q-F)\log(q/F)$. Apply the same square with $a=q,b=F,u=h\Phi$. Equal masses give $hM^2/4$, and dropping the nonnegative dissipation costs at most $2M$.

## Limits

The split must respect edge reversal. Singular infinite kernels require a convergence argument. The paper truncates the generator with the full resolvent held fixed. I did not verify all angular singularities or the final chaos rates.

## Tried on

- Yang–Mills (2026-12-28). CHECKED · Identifying links by starting site gives two relative entropies whose sum grows like twice the coupling times the number of rewired plaquettes. See the [seam test](../coverage/2026-12-23.md). ARGUED · Worth testing only after matching the local costs on a common block space. Use an exact reversible local resolvent and keep the linear drift signed before summing. Reject a proposal if its quadratic error accumulates per plaquette or per seam link. This estimate alone is group independent and supplies no entropy contraction.
