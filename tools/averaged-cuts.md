---
name: Averaging rank cuts with separate loss budgets
does: Splice two assignments while charging each scale only for the cuts that can reject its items.
use_when: A single splice overloads one scale and rounding separately by item size would spend the same copies twice.
kind: construction
field: Scheduling and integral rounding
status: proved
checked: CHECKED by Codex — rederived the rejection, dyadic loss, common inventory and excess estimates.
source: https://hexagonmath.org/2612.05705v1 — §7, fractional and integral assignments at a fixed state, equations labelled average and round1–round3
found: 2026-12-22
---

## Statement

PROVED (static splice). The same finite set of positive jobs in nonincreasing size order has two assignments to the same machines, with left and right loads $X_i,Y_i$. Machine $i$ must also keep a prefix of work $P_i$ made of jobs at least as large as every job in this set. Divide the set into $K-1$ consecutive parts, $K\ge2$. Let $Z_l$ equal all prefix work plus the total size of parts strictly before $l$, $1\le l\le K$. Put $H_i=\max(P_i+X_i,Y_i)$ and let $p_0$ be the largest size in the set, zero for an empty set.

Fix $0<\xi<1$. Suppose for every dyadic $U=2^k$ there are at most $d$ distinct (part, size) types of size in $(\xi U,U]$. Put $D=d+K$. There is an integral partial assignment with loads $R_i$ excluding the prefix and omitted volume $W_j$ in part $j$, satisfying
$$P_i+R_i\le(1+2\xi)H_i,\qquad
 W_j\le\frac2K\sum_{l\le j}Z_l+(4D/\xi+1)p_0,$$
$$\sum_i(P_i+R_i-Y_i)_+\le K^{-1}\sum_l Z_l+4\xi Z_K.$$
In particular $Z_l\le c Q_l$ with $Q_{l+1}\ge2Q_l>0$ gives a leading omission term at most $4cQ_j/K$ even when the final total is much larger.

## Why it works

At cut $l$ retain the prefix and earlier left parts, of load $A_i$ on machine $i$. Append later right parts in rank order until first overflow at $H_i$, dropping the remaining tail. CHECKED. Upon overflow $A_i>0$, the first failing job has size at most $A_i$, and the right jobs alone fit. Thus rejection is at most $2A_i$ and excess over $Y_i$ at most $A_i$. Part $j$ can lose only at cuts $l\le j$. Average uniformly.

Group machines by $U/2<H_i\le U$. Up to $U\le p_0/\xi$ round the mixture to a vertex while preserving one choice per machine in total, counts of types larger than $\xi U$, small volume per part and total excess. These last constraints cost at most $D$ rows, so at most $D$ machines remain fractional. Drop their overlap. The sum of $DU$ over such groups is at most $2Dp_0/\xi$. Higher groups take average small quotas, using convexity for excess.

Reserve retained large copies **globally** before filling small quotas. Each type's retained count is bounded by its fractional large count. The old small fractions therefore still fit in the remaining inventory, even when a type changes category. Redistribute those fractions by part within each group and send leftovers to one dummy bin per part. Sort fractions by decreasing size in each recipient and split into unit job-count slots. The fractional matching gives an integral one by Hall (CITED). Each slot after the first costs at most the preceding slot's fractional work. The overshoot is at most $p_0$ per dummy bin and $2\xi H_i$ per machine. Sum using $\sum H_i\le2Z_K$.

## Limits

Only a static existence result. It needs interchangeable copies and no eligibility restrictions on the receiving machines. Prefix order is essential to pay for the first failing job. I did not check the paper's full maintenance cost or its lower-bound construction.

## Tried on

- Yang–Mills (2026-12-22) · ARGUED. No direct use seen. A seam in a Wilson integral lacks the interchangeable positive inventory used in the rounding. The splice is relevant to bounded migration under changes of load.
