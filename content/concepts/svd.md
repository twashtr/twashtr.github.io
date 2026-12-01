---
title: SVD
date: 2026-12-01
tags: [derivation, linear-algebra]
status: seedling
---

# SVD

`A = UΣVᵀ`. For `A` of shape `m×n`, `Σ` holds the singular values in descending order.

## What I actually need from it

Only the top `k` singular vectors — because that's what makes a low-rank update cheap. Rank `r << min(m,n)` means you can store two thin matrices instead of one fat one.

## Open

What breaks when the spectrum decays slowly? That's the case where low-rank approximations stop being free.

Best explanation so far: [Wikipedia — Low-rank approximation](https://en.wikipedia.org/wiki/Low-rank_approximation)

[[ai/index|AI]]
