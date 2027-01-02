---
name: Charging discarded tail events to the largest prime per shift
does: Show that an entire class of weighted sieves misses a simultaneous tail bound with probability tending to one.
use_when: A sieve may shield individual shifts but the sum of the largest prime scales it can use is bounded.
kind: counterexample
field: Analytic number theory
status: proved
checked: CHECKED by Codex — checked the tilt, the four Stirling coefficients, the disjoint-event charge and its size relative to the mean
source: https://github.com/Javilop/erdos-826-divisor-envelopes/blob/7caecea0a11c657ed762dfb1facb685b8a514a55/paper.pdf Theorem 3 p. 2, §§5–7 pp. 7–11, especially (12)–(16)
found: 2026-12-26
---

## Statement

PROVED. Write $T=\log X,\ L=\log T,\ a=e^{1/e}$ and
$$ F(k)=k^{e\log2}(\log(2k))^{(ea-1/2)\log2}g(k)^{e\log2}. $$
Suppose $g:\mathbb N_{\ge1}\to[1,\infty)$ is nondecreasing and $\sum_{j\ge1}1/(jg(2^j))$ diverges. On integers $n\in[X,2X]$ take $w(n)=\sum_\alpha c_\alpha\mathbf1_{n\equiv v_\alpha\bmod D_\alpha}\ge0$ with positive integer moduli, $Z=\sum_n w(n)>0$ and $\sum |c_\alpha|\le ZX^{-\eta}$ for fixed $\eta>0$. Use primes $\exp(T^{2/3})<p\le X$ except for a set with bounded reciprocal sum. At each used prime define $B_p=\{v_\alpha\bmod p:c_\alpha\ne0,\ p\mid D_\alpha\}$. Assume $|B_p|\le T^A$ for fixed $A$ and
$$ v(k)=\max\left(\{0\}\cup\{\log p/T:-k\bmod p\in B_p\}\right),\qquad
\sum_{1\le k\le \exp(\sqrt L)}v(k)=O(1). $$
For any fixed $C>0$, under $w/Z$ the probability of $\tau(n+k)\le CF(k)$ for all those $k$ tends to zero. One may omit any fixed initial segment. Reversing shifts requires reversing the tested sign.

## Why it works

PROVED. Choose disjoint dyadic blocks $[K,2K)$ within range, $M=\log K,\ G=g(2K)\le M$ with $S=\sum_K1/(MG)\to\infty$ but $S\le\min_K M$. The omitted larger $G$ terms are summable. Count exact numbers $r\le10\log M$ of small prime hits up to $K^\delta$, imposing caps growing linearly with band index on the bands $(R^{\delta2^{-j-1}},R^{\delta2^{-j}}]$, here $R=K$. For independent hits of means $1/p$ let their probabilities be $p_{Kr}$. Tilting by $a^r$ gives $\sum_r a^r p_{Kr}\asymp M^{a-1}$ since the tilted hit probability is $a/(p+a-1)$ and large enough caps retain a constant fraction.

Set $d_{Kr}=a^r/(KM^aG)$ and $u=A_0d_{Kr}/S$ with $A_0$ large and fixed. Retain $(k,r)$ only when $v(k)<u$. Then every tested residue on the used primes in $(X^u,X^\delta]$ is fresh. Require exactly $h=\lfloor\log_2(CF(2K))-r\rfloor+1$ hits there, with the analogous caps at $R=X$. This forces a violation. The independent large-hit probability is $q_{Kr}\asymp d_{Kr}(S/A_0)^{e-1}$. Indeed the mean is $\mu=M+a\log M+\log G+\log(S/A_0)-r/e+O(1)$. Repeated draws have negligible cost and the caps retain a constant fraction. Stirling gives
$$ \log q=-M+(e-1)(\mu-M)-(h-eM)-\tfrac12\log M+O(1). $$
CHECKED. The coefficients of $\log M,\log G,r,\log(S/A_0)$ are $-a,-1,1/e,e-1$. Thus $\Lambda=\sum_{K,r}Kp_{Kr}q_{Kr}\asymp S(S/A_0)^{e-1}$. For every fixed $n$ only one small count $r$ can occur at each $k$. A discarded event has $d_{Kr}\le Sv(k)/A_0$. Hence its total lost large-event weight is $O((S/A_0)^e\sum_k v(k))$, a fraction $O(1/A_0)$ of $\Lambda$.

PROVED. Sandwich the exact small and large events by bandwise truncated inclusion-exclusion. Average the small polynomials over $k$ at fixed $n$ by congruence counting. Resample fresh residues for one or two shifts using Lemma 4. These give a mean at least $(1-O(\epsilon))\Lambda$ and second factorial moment at most $(1+O(\epsilon))\Lambda^2$ for the retained success count. The diagonal is $O(\Lambda)$. Let $\epsilon$ go to zero after taking the large-$X$ limit.

## Limits

ARGUED. The conclusion excludes positive probability under these weights. It does not exclude isolated centers or weights with too many prescribed residues. The coefficient and moment controls in the polynomial approximation are necessary for this proof. I did not reproduce all those estimates.

## Tried on

- Yang–Mills (2026-12-26) · ARGUED. No direct use seen. A related negative test would need disjoint failure counts and a uniform budget for suppressed scales. Neither has been identified for the Wilson measure.
- Erdős–Straus shift bounds (2026-12-26) · PROVED obstruction for admissible sieve families. It leaves the original existence question open.
