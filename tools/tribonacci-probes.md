---
name: Three orbit probes recognize scaled Tribonacci powers
does: Isolate one cyclic descent inside a branching monoid using linear commutation and three membership tests.
use_when: A reachability predicate is available but the sequence of moves is hidden.
kind: rigidity
field: Logic and integer dynamics
status: proved
checked: CHECKED by Codex for the conjugation and by Lean for the dominance implication
source: https://arxiv.org/pdf/2612.41401 · §3.2 Lemmas 3.3–3.7, pp. 10–14
found: 2026-12-26
---

## Statement

**PROVED.** Let $M(x,y,z)=(z,x+z,y+z)$, $e=(1,1,1)$. Say $T(v,g)$ if a positive triple reaches $(g,g,g)$ by repeatedly keeping the leftmost smallest entry and subtracting it from the other two, stopping at the first zero. Write $T(v)$ if this holds for some positive $g$. For $C\in M_3(\mathbb Z)$ with $CM=MC$ and integer $g>0$,
$$C=gM^n\text{ for some }n\ge0\quad\Longleftrightarrow\quad
T(Ce,g),\ T(C(2,1,2)),\ T(C(2,2,1)).$$
Consequently summing $Ce$ realizes the relation $y=g s_n$ using only these tests and linear constraints, with $s_0=3,s_1=5,s_2=9$ and subsequent terms the sum of the preceding three.

## Why it works

**CHECKED.** Inverse positive steps $\rho_i$ add coordinate $i$ to both others. Successful triples are exactly their words on $ge$. Permuting coordinates preserves success, and $M$ is a rotation followed by $\rho_1$. Let $Dv=(\sum v_i)e-2v$. Then $D\rho_i=\rho_i^TD$. Every success thus gives a positive $Dv$, either constant or with one coordinate strictly exceeding the sum of the others, revealing the outermost inverse step. First-coordinate dominance permits peeling $M$.

Write $DCe=(a,b,c)$ and denote the images under $DC$ of $(2,2,1)$ and $(2,1,2)$ by $r,s$. These probes are $2e-M^{-j}e$ for $j=1,2$. Commuting gives
$$r=(2a-b,2b-c,3c+b-a),\quad s=(2a-c,3b+c-a,a+2c-2b).$$
If $Ce\ne ge$, positivity of $s_3$ rules out dominance of $b$ and $s_1+r_2>0$ rules out $c$. Put $h=a-b-c>0$. Then $r_1-r_2=h+s_3,\ r_1-r_3=3h+b,\ s_1-s_2=3h+c,\ s_1+s_2-s_3=2r_2+b$ are positive. The dominance alternatives force the first coordinate in all three cases. Replace $C$ by $M^{-1}C$, decreasing the sum of $Ce$. At equality $Ce=ge$, commutation on the basis $e,M^{-1}e,M^{-2}e$ gives $C=gI$.

## Limits

An arbitrary commuting matrix passing the first probe need not be a power. For $C=3M-2I$, $Ce=(1,4,4)$ succeeds but $C(2,2,1)$ has negative first entry. The descent allows intermediate signed matrices. The [Lean check](../work/2026-12-25/b17/Transfer.lean) proves the three simultaneous strict dominances from positivity and the stated alternatives. I did not check generalizations to other recurrences.

## Tried on

- **ARGUED · Yang–Mills (2026-12-26).** No use seen. Three probes work because there is an exact dominance trichotomy and a common peeling operation.
