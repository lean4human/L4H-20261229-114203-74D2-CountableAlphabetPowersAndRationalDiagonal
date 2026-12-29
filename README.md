# Finite words and infinite sequences over a countably infinite alphabet

## Original statement

For every countably infinite set $A$ and every integer $n\ge 1$, $|A^n|=\aleph_0$ and $|A^{\mathbb N}|=2^{\aleph_0}>\aleph_0$. In particular this holds for $A=\mathbb Q$. For any list $(s_i)_{i\in\mathbb N}$ of rational sequences, set $t_i=2$ if $s_i(i)=1$ and $t_i=1$ otherwise. Then $t_i\in\{1,2\}$ and $t_i\ne s_i(i)$ for every $i$.

## Source or original work

C. M. Hong, Zenodo preprint on Russell’s extension of Cantor’s theorem to rational sequences, version 1.0 (2026), Section 1, Theorem 1 and its proof, p. 1.

## Definitions and assumptions

The power $A^{\mathbb N}$ includes every map from $\mathbb N$ to $A$. Sequence indices start at zero.

[Portal preparation and Lean input](lean/preparation/portal-publication/README.md)

## Original paper

Russell’s Extension of Cantor’s Theorem Fails for Rational Sequences

https://zenodo.org/records/25729880/files/Russell%27s_Extension_of_Cantor%27s_Theorem_Fails_for_%E2%84%9A%5E%E2%84%95.pdf

Paper 6b339806b92476912f36744e / 5 / root

SHA-256: d83700f16a00faed3d119250ffe82f7e47d987e6e263157647fd20e4d1374ecf

Section 1, Theorem 1 and its proof, p. 1

Theorem 1. For a countably infinite alphabet $A$ and positive integer $n$,
$$|A^n|=\aleph_0,\qquad |A^{\mathbb N}|=2^{\aleph_0}>\aleph_0.$$
In particular the second equality holds for rational coordinates.
Proof. Finite positive powers of $\aleph_0$ equal $\aleph_0$. Put $\mathfrak c=2^{\aleph_0}$. Restricting the entries to two elements of $A$ gives $\mathfrak c$ sequences, so
$$\mathfrak c\leq\aleph_0^{\aleph_0}\leq\mathfrak c^{\aleph_0}=2^{\aleph_0\cdot\aleph_0}=\mathfrak c.$$
To see uncountability directly, let $s_0,s_1,\ldots$ be any proposed list of rational sequences. Set $t_i=2$ if $s_i(i)=1$ and $t_i=1$ otherwise. Then $t$ differs from row $i$ at coordinate $i$ for every $i$. Even positive rational entries suffice.
