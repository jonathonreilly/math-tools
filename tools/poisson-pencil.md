---
name: Centered Poisson tests for sparse projective incidence
does: Describe a small set capturing a constant fraction of a hidden support with few incidences to a large dual set.
use_when: The support product nearly saturates the incidence bound but uniform sampling sees mostly ordinary hyperplanes.
kind: construction
field: Ramsey theory
status: proved
checked: Codex checked the score expectation, one-batch overlap formula and scale comparison, not the high-moment enumeration.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/The-Sharp-Logarithmic-Exponent-of-r-5-t-September-24-2026/paper.pdf (Sparse-pair theorem and Poisson score) https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/The-Sharp-Logarithmic-Exponent-of-r-5-t-September-24-2026/build/predictor-statement.tex#L18-L55
found: 2026-12-28
---

## Statement

PROVED. Fix \(0<\eta<1/10\), \(\beta=\eta/10^7\), \(C_b>0\). For sufficiently large prime \(q\), let \(\sigma=\log q\), \(\sigma^\beta\le D\le\sigma^{1-\eta/2}\), \(L=D\sigma^{8\beta}\), and \(R\) even in \([\sigma^\beta,2\sigma^\beta+2]\). Write \(P=LR\). In projective dimension \(2\le j\le4\), let nonempty hidden sets \(S,T\) of points and hyperplanes of \(\mathrm{PG}(j,q)\) lie in known domains \(U_S,U_T\). Orient by duality so \(|S|\le|T|\). Require
\[
 |S||T|\ge q^{j+1}e^{-b},\quad 0\le b\le C_b D\sigma^{6\beta},\qquad
 e(S,T)/(|S||T|)\le\tau/q,\quad 0<\tau\le\sigma^{-200\cdot2^{j-2}\beta}.
\]
Here \(e\) counts incidences. With independent public random proposal rows and failure probability \(O(e^{-cq})\), a message of at most
\(CqP(\log(|U_S|/|S|)+\log(|U_T|/|T|)+P)\) bits specifies \(W\subseteq U_S\) with \(|W|\le|S|e^{CP}\) and \(|W\cap S|\ge c|S|\). Constants depend only on fixed parameters.

PROVED [companion §§2–4](https://github.com/openai/math/blob/25d68c071b/preprints/Sharp-Logarithmic-Exponents-for-Fixed-Off-Diagonal-Ramsey-Numbers-September-24-2026/paper.pdf). For each fixed \(d\ge5\) the same statement holds for \(2\le j\le d\) with \(0<\tau\le C_b\sigma^{-100\beta}\) and constants also depending on \(d\). It reduces higher dimensions by [repeated projection](collision-lifts.md).

## Why it works

Remove or record large flats first. On a prepared \(S'\subset S\) of comparable size let \(O_x\) be the assigned cells of query \(x\), fraction \(f\), known for membership of sampled points. Take \(R\) independent Poisson batches of mean \(qL\) uniform on \(S'\). For each hyperplane through \(x\), multiply over batches the indicator that its own-cell part is empty times the outside emptiness indicator centered at \(e^{-L(1-f)}\). Sum over that pencil. An entirely empty hyperplane contributes almost one. Use threshold \(z/(2q)\), with \(z\) the transmitted count of all empty exceptional hyperplanes (abnormal total or cell incidence). Include sampled points and low scores.

CHECKED. Outside masses \(a,b\) and overlap \(u\), in units \(q/|S'|\), give one-batch emptiness covariance \(e^{-L(a+b)}(e^{Lu}-1)\). Centering at the nominal mean adds the product of the two mean errors. Across batches this expression is raised to power \(R\) after fixing own-cell schedules, with zero if either own test fails. Small overlap is thereby suppressed. The paper groups large overlaps into connected components in a high moment and uses a cheaper second moment for training points. Public proposals simulate a successful hidden row by sending its index.

## Limits

No efficient search guarantee or representative distribution of the captured subset. Near-critical product size and the rich-line bounds are substantive. A small training error alone does not bound ambient size. The more permissive sparsity threshold uses the companion's proof.

## Tried on

- Yang–Mills (2026-12-28) — ARGUED, no direct use. Independent batches replicate the signal with the noise. A mode of size \(1-\epsilon\) survives for \(R\epsilon\ll1\). No sparse projective incidence law has been identified.
- Off-diagonal Ramsey numbers (2026-12-28) — ARGUED, open for sharper factors. First compare the public message length with the entropy surplus as \(\eta\) decreases. The proof fixes \(\eta\) before \(q\).
