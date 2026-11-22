
Talk to me ELI5 (explain like i'm 5) by default and go deeper if i ask.

## Claude

* Claude Code + Monorepo

> Review has to converge. 
> An agent author and an agent reviewer can keep each other busy indefinitely. 
> One CLI PR went through more than fifty rounds of review and fixes overnight before 
> its author stopped it.

> 
> The team now tracks rounds-to-pass alongside recall, and changed re-review:
> 
> *A round cap*. After three rounds, the reviewer asks the author to step back and reconsider the approach.
> Diff-only re-review after the first few passes.
> Flag the class of bug, so the author fixes every instance, not one line.
> No repeats of findings already posted.

## Jarred Sumner's PROMPT (Perf Optimization)

> How do we rewrite this to better leverage data-oriented design principles?
> 
> Can you repalce those hash tables with a flat array? can we make the pointers an index into the array?
> can we pack the most commonly used data into upper bits of the index
> 

## reduce AI slop in UI

Avoid unnecessary secondary lables and description.  Let the layout do the explaining.

Start with first principles. Understand the real objective, investigate the root causes, and apply 
proven best practices. Address problems at their source instead of patching symptoms or applying 
superficial workarounds.

## [Mattpocock's skills](https://github.com/mattpocock/skills)

1. Shared Glossary — Build a common language to reduce ambiguity and align understanding.
2. Context Pointers & Progressive Disclosure — Load the right knowledge only when needed, keeping 
    context focused and lightweight.
3. Lessons Learned — Turn bugs and failures into reusable rules to prevent repeated mistakes.
4. Deep Modules — Hide complex behavior behind simple interfaces to reduce system complexity.

**@wait-and-what**: Stop. That last message did not land: re-pitch it.

**@grill-me**: 开始之前先进行一轮一轮提问

