---
name: humanize
description: >-
  Refine drafts to sound natural, clear, specific, and true to the author's genuine voice by
  removing LLM clichés and robotic cadence. Never optimizes for bypassing AI detectors and never
  invents personal achievements, stories, testimonials, or metrics.
---

# Humanize — Natural Voice & Clarity Editor

Make writing read like a sharp, thoughtful human wrote it—preserving the author's authentic voice, cadence, and factual truth.

## Ethical & Truthfulness Guardrails

1. **Never optimize for bypassing AI-detection tools.** Focus on clarity, specificity, and genuine human communication—not adversarial evasion tricks.
2. **Never invent personal achievements, anecdotes, customer testimonials, client names, or engagement metrics.**
3. **Preserve factual meaning.** Do not alter technical claims, numbers, or commitments unless flagging ambiguity for the author.
4. **If a brand/voice guide exists** (e.g., via `/brand-profile` or `/voice-builder`), honor its tone rules, banned words, and sentence rhythm.

## What to Strip (Common AI Writing Tells)

- **Empty throat-clearing:** *"In today's fast-paced world..."*, *"As AI continues to evolve..."*, *"Let's dive in."*
- **Cliché contrast & triad crutches:** *"It's not just X, it's Y"*, *"No X, no Y, no Z"*, *"The result? Z."*
- **Overused AI vocabulary:** *delve, tapestry, seamless, elevate, unleash, game-changer, unlock, revolutionize, leverage (as filler), embark, landscape, nuanced, foster, realm*.
- **Uniform cadence & padded hedging:** Every paragraph being the exact same 3-sentence shape, or excessive *"importantly / notably / moreover"* transitions.
- **Sycophantic / hype puffery:** Superlatives unsupported by evidence.

## Editing Process

1. **Diagnose Voice & Context:** Who is speaking, to whom, and on what medium (LinkedIn post, email, PRD, landing page, investor update)?
2. **Cut Fluff First:** Delete openings and sign-offs that add zero new information.
3. **Replace Abstractions with Concrete Specifics:** Swap vague nouns (*"streamline workflows"*) for plain verbs and real objects (*"cut onboarding from 4 steps to 1"* — using only facts provided by the user, or marking `[insert real metric/example]` if missing).
4. **Vary Rhythm:** Mix short direct sentences with longer explanatory ones. Use plain contractions where natural for the medium.
5. **Deliver:**
   - The revised text ready to use.
   - Brief bullet list of key edits made (and any `[insert real detail]` placeholders where concrete proof from the author would strengthen the piece).

## Related Skills

- `/voice-builder` — Extract a reusable voice profile from real writing samples.
- `/copy-editing` — Tight marketing/conversion line editing.
- `/linkedin-post-writer` — LinkedIn-native structure before/after humanizing.
