---
name: Forcing centralization by class-size valuations
does: Get a normal complement from a quotient class and force large prime powers in every nontrivial action index.
use_when: Class sizes exclude a square and the normalizer induces large power automorphisms.
kind: algebraic
field: Finite group theory
status: proved
checked: Codex checked the coset count, Sylow adjustment and character orbit by hand
source: https://arxiv.org/pdf/2612.35543v2 §2 Lemmas 2.1–2.2, pp. 3–4 and §3 Steps 1–3
found: 2026-12-26
---

## Statement

PROVED. Let $N\triangleleft G$ be finite and $p$ prime. (i) If no class size of $G$ is divisible by $p^2$ but one in $G/N$ is divisible by $p$, then $N$ has a characteristic normal $p$-complement. (ii) If $p\nmid |N|$, $|x|=p$ in $G$ and $x^b=x^a$ for some $b\in G$ with $a$ of order $e$ modulo $p$, then every prime $r$ dividing $D=[N:C_N(x)]$ satisfies $r^e\mid D$. Use (ii) on the complement furnished by (i).

## Why it works

CHECKED. In (i), for every lift $y$ the class size contains the product of the quotient class size and $[N:C_N(y)]$. Hence each lift centralizes some Sylow $P$ of $N$ at $p$. Cover the whole coset by the centralizers of the conjugates. Their intersections with it have size at most $|C_N(P)|$, yielding $|N|\le[N:N_N(P)]|C_N(P)|$. Apply Burnside's normal complement theorem (CITED).

In (ii) extend a Sylow $r$-subgroup of $C_N(x)$ to a maximal $x$-stable $r$-subgroup $R$ of $N$. If not Sylow, its normalizer has larger Sylows at $r$, one $x$-fixed by orbit counting. Thus $[R:C_R(x)]$ is the $r$-part of $D$. Choose $u\in N$ sending $R^b$ to $R$. Then $x^u$ normalizes $R$. Conjugate $\langle x^u\rangle$ back to $\langle x\rangle$ in $N_N(R)\langle x\rangle$ by $v\in N_N(R)$. Projection modulo $N$ forces $x^{uv}=x$, so replace $b$ by $buv$. On $R/\Phi(R)$ the action is nontrivial since fixed cosets admit fixed representatives by coprimality. Mod out the fixed space. Over a splitting field one nontrivial character forces an orbit of $e$ characters under $b$. This costs at least $e$ dimensions and hence $e$ powers of $r$.

## Limits

The first condition alone does not construct $x$ or $b$. The alternating-group application uses CITED composition-factor and Sylow results. I did not verify the classification inputs.

## Tried on

- Thompson recognition problem (2026-12-26) · PROVED application. For a long $p$-cycle the power orbit costs $(p-1)/2$, exceeding the remaining factorial valuations for $p>4n/5$, $n\ge23$.
- Yang–Mills (2026-12-26) · ARGUED. No use identified. Compact Lie centralizers do not supply the finite divisibility budget.
