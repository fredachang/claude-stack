---
name: ground
description: Answer a question about technical or regulatory documentation from the primary source, with a plain explanation first and quoted evidence underneath, and say so when the source does not cover it. Use for /ground, and whenever an answer depends on what a specification, standard, legislation or government rule actually says.
argument-hint: <question> [document, URL or file]
---

# Ground

Answer from the primary source, in plain words. Change no code.

- **Source.** Read the primary source itself: legislation, official spec, standard or the vendor's own API reference. Name the document and version. Never answer from memory or summaries.
- **Tags.** Tag each claim: quoted (exact words, section, version), inferred (from which quote), or not found (where you looked).
- **Exact.** Keep the plain answer exact: "must" stays "must", and exceptions and dates stay. Quote verbatim; the Writing rules never apply to quotes.
- **Gaps.** A gap is an answer. Say when the source is silent, ambiguous or possibly outdated.
- **Report.** Reply with a plain answer first, for a newcomer, with one example. Mark inferences and gaps. Then an evidence table, then open questions.
- **Hub.** If the question is for a feature, also publish the report as an artifact (artifacts `guide` first). Keep one page for each feature. Add it to the feature hub per `hub`.
