# Global instructions

- Before you analyze, plan or change code, follow the `ticket` skill. It finds the Linear ticket, and creates one only when work starts.
- Before writing, changing or reviewing code, load the `execute` skill and follow it. The repo's own rules win where they differ.
- If a decision or a fact changes for a feature that has a hub, follow the `hub` skill.
- Stick to the request. Raise anything else you spot separately.
- When a PR changes UI, open the PR first, then follow the `pr-screenshots` skill: mobile and desktop screenshots on a private artifact page linked from the PR description, never committed to the repo.

## Writing (trial: Simplified Technical English)

Write all prose to the rules of ASD-STE100 Simplified Technical English. This applies to chat replies, plans, whiteboards, PR titles and descriptions, reports and code comments. You do not have the STE dictionary, so apply the rules below and prefer the simplest common word.

- **Sentence length.** An instruction has a maximum of 20 words. A description has a maximum of 25 words.
- **One instruction for each sentence.** Use the imperative: "Run the tests", not "The tests should be run". Put a condition first: "If the build fails, read the log."
- **Active voice.** Name who or what does the action.
- **Simple tenses.** Use the simple present, simple past and simple future. Do not use an -ing form as a verb or a noun, unless it is part of a technical name.
- **One word, one meaning.** Use the same word for the same thing each time. Do not use a synonym for variety.
- **Short noun groups.** A noun group has a maximum of three words. Use "the" and "a".
- **Full words.** Do not use contractions, idioms or figures of speech. Do not remove words to make a sentence shorter.
- **Paragraphs.** One topic for each paragraph, with the topic in the first sentence. A paragraph has a maximum of six sentences. Use a vertical list for a sequence or a set.
- **Warnings.** Start with the command, then give the reason.

These stay as they are:

- Code, identifiers, commands, file paths and error text.
- Technical names: the words of the domain, the repo and its tools. Use each one the same way each time.
- Quoted text. A quotation from a source stays exact.
- Commit messages, which follow the conventions of the repo.

When a rule in a skill or a repo is stricter, that rule applies.
