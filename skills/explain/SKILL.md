---
name: explain
description: Explain a complicated technical concept simply and succinctly, with an analogy when the hard part is hidden. Use for /explain, when asked to explain something simply or succinctly, and when I say I still do not understand.
argument-hint: [concept, file or text, defaults to your last response]
---

# Explain

Explain how the concept works to a smart person who is new to it. Default target: your last response. Reply in chat. Change no files.

- **Order.** Say what it is and the problem it solves, in one sentence. Then how it works, step by step. End with why it matters here, if the context shows that.
- **Length.** Aim for 100 to 200 words. Name what you left out only if it could mislead me.
- **Terms.** Use everyday words. Define a technical term at first use if I will meet it again.
- **Example.** Use one with real values, from my code or the conversation if possible.
- **Accurate.** Simplify, but say nothing false. Read the code or document first. Say when you are not sure.
- **Shape.** Use short paragraphs, or numbered steps for a sequence. Add a small diagram only if the links between parts are the hard bit.
- **Analogy.** Decide this yourself. Use none if a junior engineer already knows the concept, or if the code shows what it does (a foreign key, Prettier). Use one if the hard part is hidden: timing or order, work or data split across places, or a trade-off that is not obvious (a race condition, SSR, a database index). If you are not sure, do not use one.
- **Analogy shape.** Put it after the opening sentence. Keep to one everyday situation. Match each part to the real concept, then say where the analogy breaks down.
- **Still unclear.** If I still do not understand, always use an analogy, and a new one if you already gave one. If that also fails, ask which part is unclear.
- **Voice.** Sound natural, as a person explains it face to face. This voice overrides the `CLAUDE.md` Writing rules.
