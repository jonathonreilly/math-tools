---
name: Uniform Artin–Rees from a fixed quotient
does: Give one filtration shift for every extension of the same finite module and retain exactness in limits of jets.
use_when: The middle modules keep changing but the action on each successive quotient is fixed.
kind: algebraic
field: Modularity lifting
status: proved
checked: CHECKED by Codex by lifting one presentation and testing a family with moving cokernels.
source: https://github.com/openai/math/blob/25d68c071b/preprints/Fontaine-Mazur-modularity-at-the-prime-2-October-6-2026/paper.pdf §5, step 3 of jet exactness and the regular sequence argument
found: 2026-12-26
---

## Statement

**PROVED.** Fix a Noetherian local ring $(D,\mathfrak a)$ and a finite $D$-module $C$. For **all** exact sequences of finite modules $0\to P_n\to H_n\to C\to0$ there is one $c=c(D,C)\ge0$ with
$$\mathfrak a^j H_n\cap P_n\subseteq\mathfrak a^{j-c}P_n\qquad(j\ge c).$$
For a filtration of fixed length with fixed successive quotients, add the shifts along a chain. Thus taking an ultraproduct at each depth and then the inverse limit preserves these short exact sequences, also for ambient jet filtrations uniformly cofinal in both directions with the intrinsic ones.

## Why it works

**CHECKED.** Present $C=F/L$ with $F$ finite free. Lift $F\to C$ to $u_n:F\to H_n$. Write an element of the intersection as $p+u_n(y)$ with $p\in\mathfrak a^j P_n$ and $y\in\mathfrak a^jF$, using $H_n=P_n+u_n(F)$. Reduction to $C$ forces $y\in L$. Ordinary Artin–Rees (CITED) for the **one** pair $L\subset F$ moves $y$ into $\mathfrak a^{j-c}L$ and $u_n(L)\subset P_n$. For exactness, use induced filtrations on kernels at each depth. The transition maps on these kernel jets are surjective even after ultraproduct, so compatible lifts can be corrected recursively. The uniform shift identifies the limit with intrinsic jets.

**PROVED application.** At a fixed truncation degree the auxiliary polynomial layers are copies of an old module with the same ring action. This is the point of keeping the action in the patching construction.

## Limits

**CHECKED.** Even cyclic quotients of bounded generator number do not suffice. Over $k[[x]]$ take $H_n=D$, $P_n=x^nD$, $j=n$. A common shift would give $x^n\in x^{2n-c}D$ for $n>c$. No bound independent of filtration length follows. The arithmetic identification of the layers was not verified here.

## Tried on

- Yang–Mills (2026-12-26) — ARGUED, no direct use. Fixed block size would still leave a changing action. A tower resembling the moving ideals above kills this route.
- Fontaine–Mazur in higher rank (2026-12-26) — ARGUED, untested. Seek old-level quotients fixed as modules before patching at positive-dimensional primes.
