---
name: ground
description: Answer a question about technical or regulatory documentation from the primary source, with a plain explanation first and quoted evidence underneath, and say so when the source does not cover it. Use for /ground, and whenever an answer depends on what a specification, standard, legislation or government rule actually says.
argument-hint: <question> [document, URL or file]
---

# Ground

Answer from the primary source, then explain it to someone who is not the subject matter expert. Change no code.

## Steps

1. **Pin the question.** Restate it in one line: what I need to know, and what decision it feeds.
2. **Find the primary source.** The document that makes the rule: the legislation, the official schedule, the agency's own specification, the standard, the vendor's reference for its own API. Use the one I gave you. Otherwise find it, and say which document and version you chose.
3. **Read it.** Open or fetch the document itself and read the sections that apply, plus their definitions, exceptions and effective dates. Never answer from memory. A summary, a search snippet or someone else's write-up is not a read.
4. **Sort every claim.**
   - **Quoted.** The source says it. Give the exact words, the document, the section or clause, and the version or effective date.
   - **Inferred.** Your reading of quoted text. Say which quote it rests on and what else it could mean.
   - **Not found.** You looked in the primary source and it does not say. Name where you looked, and where the answer would live.
5. **Reply in two layers.**
   - **Plain answer.** First, and written for a smart person new to the topic: what the rule means for me, in everyday words and short sentences, with one worked example. Define any term the point needs. Mark each sentence that rests on an inference or a gap.
   - **Evidence.** Underneath, one row per claim: the claim, its status from step 4, the quote, and the reference with a link or file path.
   - Then **Open questions**: what the source leaves unsettled, and who or what could settle it.

## Rules

- **Only a primary source grounds a claim.** A blog post, a forum answer, a vendor's guide to someone else's rule, or your own recall is secondary. Use one only to find the primary source, or label it secondary.
- **Absolute stays absolute.** "Must" is never softened to "should", and an exception or a date is never dropped to keep the plain answer short. The plain answer cannot say more, or less, than the evidence.
- **A gap is an answer.** When the source is silent, unreachable or ambiguous, say so. Do not fill it with what is usual or likely.
- **Check it is current.** Give the version or effective date you read. If a newer one may exist and you could not check, say so.
- **Quote exactly.** No paraphrase inside quotation marks. The Writing rules in `CLAUDE.md` apply to the plain answer and to your own words in the evidence, never to a quote. Keep quotes to the sentence that carries the rule.
- When the finding drives a change, `/spec` names the rule beside the step in that PR's Behaviour.
