# Summaries

Summaries and cheat sheets for the Computer Science degree at OST, written in [Typst](https://typst.app).

## Setup

**1. Install the plugin**

| Editor | Plugin |
|---|---|
| IntelliJ, PyCharm etc. | [Typstwriter](https://plugins.jetbrains.com/plugin/36603-typstwriter) (recommended) |
| VS Code | Tinymist Typst |


## Adding a module

Create `module/module.typ`, e.g. `cn1/cn1.typ`:

```typst
#import "/template/cheatsheet.typ": *
#show: cheatsheet.with(cols: 4)
 
= First topic
Text, *bold*, `code`
```