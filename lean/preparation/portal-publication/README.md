# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    A subpolynomial bound for the divisor-sum length of factorials

## Original statement

    For every real $\varepsilon>0$, does there exist an integer $N\ge2$ such that $h(n!)<n^\varepsilon$ for every integer $n\ge N$?

## Source or original work

    Paul Erdős, Some of my Favourite Problems in Number Theory, Combinatorics, and Geometry, Resenhas 2(2), 165–186, 1995. Printed page 172, item 13, the request for an arbitrary positive power bound.

## Definitions and assumptions

    For a positive integer $m$, call it practical if every integer $t$ with $1 \le t < m$ is a sum of distinct positive divisors of $m$. For practical $m$, let $h(m)$ be the least nonnegative integer $k$ such that every such $t$ has a representation with at most $k$ summands. The summands may depend on $t$. For every positive integer $n$, the factorial $n!$ is practical.

## Source attribution

Authors: Paul Erdős

Location: Printed page 172, item 13, the request for an arbitrary positive power bound

Conjectures.io reports a kernel-verified proof submitted as JenW1N for the eventual strict bound at every positive exponent.

Previous manuscript commit: `ca20083e4a5fa47fea3126ba7b9847330b51e74d`

## 中文题名

阶乘的互异因子和项数的任意正幂上界

## 中文题面

对每个实数 $\varepsilon>0$，是否都存在整数 $N\ge2$，使每个整数 $n\ge N$ 都满足 $h(n!)<n^\varepsilon$？

## 中文假设

正整数 $m$ 若满足每个 $1 \le t < m$ 的整数 $t$ 都可表示为 $m$ 的互异正因子之和，就称为实用数。对实用数 $m$，令 $h(m)$ 为使每个这样的 $t$ 都有至多 $k$ 项表示的最小非负整数 $k$。各个 $t$ 可以选用不同的因子。 对每个正整数 $n$，阶乘 $n!$ 都是实用数。

## 中文来源说明

Paul Erdős, Some of my Favourite Problems in Number Theory, Combinatorics, and Geometry, Resenhas 2(2), 165–186, 1995。印刷页 172，第 13 项，阶乘因子和项数的任意正幂上界。

## Mathematical value

Tests whether the worst representation length for factorials eventually falls below every fixed positive power of the factorial index.

## 中文价值说明

核验阶乘最难表示的目标整数所需的项数，最终是否低于阶乘指标的任一固定正幂。
