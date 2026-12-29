---
name: Removing dummy columns and erasing dense row fibers
does: Turns rank-one agreement of an arbitrary partial table into a positive probability of finding useful linear row data.
use_when: The output alphabet and the column dimension may grow after the density constants must be fixed.
kind: local-to-global
field: Grassmann expansion and PCPs
status: proved
checked: Codex checked the projection multiplicity and both endpoint losses, without rederiving the cited expansion theorem
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Perfect-completeness-for-2-to-1-games-September-23-2026/paper.pdf §2.2–2.3, matrix extraction, padding and partial tables
found: 2026-12-26
---

## Statement

**PROVED** using **CITED** Grassmann expansion of Khot, Minzer and Safra. Given $0<\eta<1$ there exist $\alpha>0$, integers $r\ge1,\ell_0$ depending only on $\eta$. Take $\ell\ge\ell_0$, $K=\mathbb F_2^\ell$, any finite binary space $H$ and any finite alphabet $Y$. Let $f:\operatorname{Hom}(H^*,K)\to Y\cup\{\bot\}$. Suppose independent uniform $M\in\operatorname{Hom}(H^*,K)$, $a\in K\setminus\{0\}$ and $h\in H$ give
\[
 \Pr(f(M)=f(M+a\otimes h)\ne\bot)\ge\eta.
\]
For independent uniform $A:K\to\mathbb F_2^r$ linear and $M$, with probability at least $(\eta/4)2^{-r\ell}$, the fiber $AX=AM$ admits at most $r$ column equations $Xq_i=v_i$ cutting out a nonempty slice with some defined label of uniform density at least $\alpha$. The witness can depend just on $f,A,AM$. The slice has conditional mass at least $2^{-r\ell}$.

## Why it works

**CHECKED.** Use inverse constants for threshold $\eta/2$. Pad by a dummy binary space $D$ to the dimension required by matrix expansion. Both the uniform point and step project to the original laws, even for $H=0$. Agreement is the sum over defined fibers of mass times conditional retention. One fiber has retention at least the threshold. The matrix consequence of expansion in §2.2 gives density on a bounded row and column slice.

Write the padded constraints as $AX=U, AY=U_D, Xq_i+Yd_i=t_i$. Keep $AX=U$ and precisely the column combinations from a basis of $\{c:\sum c_i d_i=0\}$. These make $Y$ well defined on the span of the $d_i$. Compatibility with $AY=U_D$ there follows from one padded solution and $AX=U$. Extending over a complement gives exactly $2^{(\dim D-\dim\langle d_i\rangle)\dim\ker A}$ lifts of every retained $X$.

Erase all row fibers admitting a witness for the original table, over every $A$. Erasing a union of mass below $\eta/4$ costs less than $\eta/2$ because each endpoint is uniform. Extraction on the remaining table would certify a row fiber already erased. Thus at least $\eta/4$ of points have a suitable map, among $2^{r\ell}$ possibilities. The column equations cost at most $r\ell$ scalar bits.

## Limits

The bounded-slice extraction from retention is a deep separate input. This argument gives no useful numerical size for its constants. The row map is sampled, and may be deficient in rank. Undefined matches never count.

## Tried on

- Yang–Mills (2026-12-26) — ARGUED, no use identified. The stationary matrix step here has a very specific incidence geometry.
- Unique Games Conjecture (2026-12-26) — ARGUED, untested for permutation constraints. Test whether the same local data determine a unique label after erasure. Density alone allows ties.
