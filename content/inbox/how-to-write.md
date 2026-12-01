---
title: How to write here
date: 2026-12-01
tags: [meta]
status: evergreen
description: Everything this site can render, with examples.
---

# How to write here

A reference for myself. Every block below is live on this page — copy from it.

## Frontmatter

```yaml
---
title: Roofline
date: 2026-12-03
tags: [kernels, benchmark]
status: seedling        # seedling | growing | evergreen
description: One line shown in previews and search.
aliases: [roofline-model]
unlisted: true          # hides from graph, search, RSS, sitemap — URL still works
password: hunter2       # client-side encryption (not real security)
---
```

Only `title` is required. `status` is my depth marker — there is no separate "depth" field.

## Text

**bold**, *italic*, ~~strikethrough~~, ==highlight==, `inline code`.

> A blockquote. Good for quoting a paper.

## Lists

- plain item
- another

1. numbered
2. second

- [ ] open task
- [x] done task

## Table

| Metric               | Value       | Note          |
| -------------------- | ----------- | ------------- |
| achieved BW          | 71% of peak | HBM3          |
| arithmetic intensity | 8 FLOP/byte | compute-bound |

## Code

```python
import torch
x = torch.randn(4096, 4096, device="cuda")
```

```cuda
__global__ void add(float* a, float* b, float* c, int n) {
  int i = blockIdx.x * blockDim.x + threadIdx.x;
  if (i < n) c[i] = a[i] + b[i];
}
```

## Math

Inline: the ridge point is $I = \pi / \beta$ FLOP per byte.

Block:

$$
\text{AI} = \frac{\text{FLOPs}}{\text{bytes moved}} \qquad
\text{ridge} = \frac{\text{peak FLOP/s}}{\text{peak bytes/s}}
$$

KaTeX, so `\text{}`, `\frac{}`, `\sum_{i=1}^{n}` all work.

## Links

- Wikilink: [[about]]
- Wikilink with label: [[about|who I am]]
- Link to a heading: [[how-to-write#Math]]
- External: [Quartz docs](https://quartz.jzhao.xyz)

A link to a page that doesn't exist shows up broken — so create a stub the same minute.

## Embeds

Images live anywhere under `content/` and get copied automatically:

```markdown
![[scope-trace.png]]
![](./scope-trace.png)
```

Embed a whole note (transclusion):

```markdown
![[concepts/svd]]
```

## Callouts

> [!note]
> General note.

> [!warning] Careful
> The bus browns out at 2.9V under load.

> [!tip] Good practice
> Put the number in the title.

Also: `[!info]`, `[!danger]`, `[!example]`, `[!quote]`, `[!abstract]`.

## Footnotes

Claim with a source.[^1]

[^1]: The footnote text lives at the bottom.

## Citations

Needs an entry in `bibliography.bib` at the repo root:

```bibtex
@article{vaswani2017,
  title={Attention is all you need},
  author={Vaswani, Ashish and others},
  year={2017}
}
```

Then cite it: [@vaswani2017]

## Comments

Anything in double percent signs is stripped from the output. %%like this%%

## Tags

`tags: [kernels, benchmark]` creates `/tags/kernels` and `/tags/benchmark`, each listing every note with that tag. This is how cross-cutting ideas stay connected without folders.

## Automatic

These need no syntax — they come from the site itself:

- **Search** (`Cmd/Ctrl+K`)
- **Graph view** and **backlinks** on every note
- **Table of contents** on the right
- **Dark / light mode**, **reader mode**
- **Popover previews** on internal links
- **RSS feed** at `/index.xml` and a **sitemap**
- **Recently updated** in the sidebar
- **Canvas** (`.canvas`) and **Bases** (`.base`) files, if I ever use them
- **Folders with an `index.md`** become their own page
