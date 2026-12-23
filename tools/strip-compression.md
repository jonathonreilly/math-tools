---
name: Two candidates from a thin recurrence strip
does: Reduce exponentially accurate hits of an inhomogeneous linear form to at most two integer pairs.
use_when: Two recurrence indices almost lie on a line with a seed-dependent offset.
kind: counting
field: Diophantine equations
status: proved
checked: CHECKED here by hand, strip width and exceptional first point. Abstract sufficient conditions stated.
source: https://arxiv.org/pdf/2612.32603v1 §9.2 pp. 49–50, Lemma 9.2
found: 2026-12-22
---

## Statement

PROVED arithmetic step in the following form. Let $U\ge1$, $A,F$ rational, $p,q$ coprime positive integers, $q\le16U$, $|qA-p|\le1/(16U)$. Seek integers $6\le j<2U$, $k\in\mathbb Z$ with $|jA-k+F|<1/(256U)$. Then $pj-qk=\ell$, the unique possible integer with $|\ell+qF|<1/4$, or there are no hits. Write its integer points as $(j_0,k_0)+\nu(q,p)$ with $j_0$ the smallest allowed by $j_0\ge6$.

Suppose true hits also obey $|jB-kC+L|<|qB-pC|/8$ whenever $j\ge6+q$, for fixed real $B,C,L$ with $qB-pC\ne0$. Keep $\nu=0$ if eligible, and only positive integers with $|\nu-R|<1/4$ where $R$ approximates $-(j_0B-k_0C+L)/(qB-pC)$ within $1/8$. There are at most two candidates.

## Why it works

CHECKED the two contributions to $|\ell+qF|$ are below $1/8$ and $1/16$. Every later point satisfies $j\ge6+q$, so division by the exact step and the approximation error give a unique possible later integer. Apply parity and interval constraints before refining $R$.

In the source $B=\log\beta,C=\log\gamma$ for quadratic units greater than one. Their powers $\beta^q,\gamma^p$ have distinct even integral traces. The function $x+1/x$ has slope less than one above one, so the powers differ by more than two. This prevents an excessively small step. For $\beta>120$, $|qB-pC|\le\beta^{-q}$ would give difference at most $\beta^q(\exp(\beta^{-q})-1)<2$.

## Limits

The strip alone can have many hits. The second error estimate and the exceptional first point matter. No replay of the deposited finite search, the certified offsets or exceptional rational comparison.

## Tried on

- Yang–Mills (2026-12-22) — ARGUED no use seen. There is no identified integer recurrence for the pressure.
- Coincidences of binary recurrence sequences (2026-12-22) — ARGUED test the trace gap and later-point error before enumerating.
