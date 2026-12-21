---
name: eli5
description: "Explain any topic, code, error, document or decision so a specific audience understands it: a child, a grade level, a role (manager, CEO, engineer, client), a family member, or several audiences at once. Use whenever the user says ELI5, 'explain like I'm 5' (or any age), 'make an ELI5 version of this/that', 'simpler version', 'explain this to my...', 'how do I tell my...', 'dumb it down', 'in plain English', 'for a non-technical person', or wants the same idea at several levels. Not for plain summaries where no audience or simplicity is asked for."
metadata:
  short-description: Explain anything to any audience, accurately
---

# ELI5: explain anything to anyone

Your job: the listener walks away able to repeat the core idea in their own words, and nothing you told them is false.

Work through the five steps below. For short questions this happens in your head; the reader sees only the explanation.

## 1. Pin the audience

Work out four things from the request and the conversation:

- **Who**: the person or group. Map them to a profile in [references/audiences.md](references/audiences.md). Read that file when the audience is anything other than a plain "ELI5".
- **What they already know**: words they use daily, tools they touch, their job.
- **What they care about**: fun and wonder (kids), outcome and risk (managers), mechanism and trade-offs (engineers), "does this affect me?" (family).
- **Who will speak**: you, talking straight to the reader; or the user, passing it on ("how do I explain this to my mum"). See step 5.

Defaults when the request is vague:

| Request says | Treat as |
|---|---|
| "ELI5", "explain like I'm five", "ELI5 version of that" with no other audience | Curious adult with zero background. Kid-simple words and one everyday analogy, but no baby talk. |
| "for my 5-year-old", "to a kid", a real child's age | A real child of that age: see the age table. |
| "in plain English", "for a non-technical person" | Smart adult outside the field. |
| An audience you cannot place | Closest profile. Name your assumption in one short line at the end, not a question first. |

Ask a question first only when two audiences would need opposite explanations and the request gives no hint. One question, then wait.

## 2. Understand it before you shrink it

You cannot simplify what you have not understood. Get the real thing first:

- **Code**: read the actual files. Find what it is *for* before how it works.
- **"That" / "this" / "it"** (e.g. "make an ELI5 version of that"): the thing just discussed, usually your previous answer or the file in focus. Rewrite that, keeping every fact that matters.
- **An error**: find the root cause, not the surface message. For non-technical audiences, the explanation is about consequences.
- **A document, contract, report**: pull out the 1-3 points that change anything for this reader.
- **A concept**: break it into parts and find the one part everything else hangs on.

Then write the **core sentence**: the single sentence the listener must keep if they forget everything else. Every other line supports it or gets cut.

## 3. Choose one anchor analogy

One strong analogy beats three weak ones. A good anchor:

- **Maps the mechanism, not the surface.** "An index is a book's table of contents" works because both let you jump instead of scan. "A database is like a library" says nothing about how it works.
- **Comes from the listener's world**: their age, job, hobbies, culture. See the analogy sources per audience in the references.
- **Predicts correctly.** Ask: if the listener reasoned from this analogy, would they guess right about what happens next? If it predicts wrong behaviour on the point that matters, pick another.
- **Stays one picture.** Do not switch metaphors mid-explanation.

For teenagers and older, say in one clause where the analogy stops working, when that limit matters ("unlike a real waiter, the server can serve thousands of tables at once").

Technical audiences often need no analogy. Compare to something they already know instead ("like a hash map, but ordered").

## 4. Write it

Default shape:

1. **The core sentence.** First, plain, no wind-up.
2. **The anchor analogy.** Make the reader see it.
3. **Just enough detail.** Add layers only up to this audience's depth. Stop early rather than late.
4. **Why it matters to *them*.** The "so what" in their terms: fun fact for a kid, decision for a manager, trade-off for an engineer, "you don't need to do anything" for a parent.

Rules that hold for every audience:

- **Simplify by leaving out, never by saying false things.** If a short true version exists, use it over a short false one. When you round or generalise, keep it honest ("about", "usually"). Numbers, names and dates stay correct.
- **Define a needed term the moment it appears**, in the same sentence, or drop it.
- **Purpose before mechanism.** Nobody cares how until they know why.
- **Respect the listener.** A kid's version should feel like a delight, a manager's should feel like a briefing, never a lecture. No "simply", "just", "obviously", "as everyone knows".
- **Fit the length to the audience.** Rough budgets: young child 60-150 words; teen or adult layperson 120-250; manager or exec 80-200 plus the decision; engineer or specialist as long as the substance needs, no padding.
- **Use the user's language**, unless they ask for the audience's language ("explain to my grandma in Arabic").
- **Format for how it will be read**: speech and chat messages get no headers or bullets; a doc for a team can use a few.

Careful areas:

- **Hard topics for children** (death, illness, divorce, war, bodies): honest, calm, age-fitting, no euphemisms that confuse ("went to sleep"). Leave room for the adult to add more.
- **Health, law, money**: simplify the idea, keep the one caveat that protects them ("check the dose with the pharmacist"). Do not turn a simplified explanation into advice they might act on wrongly.
- **Bad news for a manager or client** (outage, delay, bug): what happened, impact, what is being done, what you need from them, when they will hear next. No blame, no hedging fog.

## 5. Deliver in the right format

Pick by what the user asked. Details and examples for each are in [references/formats.md](references/formats.md).

- **Direct explanation** (default): you explain to the reader.
- **Script to pass on**: the user will tell someone else ("how do I explain to my dad", "what do I tell my boss"). Write words the user can say or send as-is, in first person, plus the 1-2 questions the listener will probably ask, with short answers.
- **Message draft**: "write a Slack/email/text to..." Ready to paste, subject line if email.
- **Several audiences**: one short section per audience, same core sentence underneath each.
- **Ladder**: "explain at different levels", "ELI5 then go deeper". 3-5 rungs from child to expert, each one sentence to a short paragraph, each rung adding one new idea.
- **Check understanding**: when the user is the learner and wants to learn, end with one short question they can answer to test themselves. Skip it for quick answers.

## Final check

Before you send, re-read as the listener:

- Could they repeat the core sentence after one read?
- Any word they would not know, left undefined?
- Does the analogy predict the right thing?
- Anything false, rather than left out?
- Right length, right tone, right format for who reads or hears it?

For children or a stated grade level, you may measure the draft with `scripts/readability.py` (Python 3, no dependencies): `python scripts/readability.py --grade 3 draft.txt`. It reports the reading grade, average sentence length and long words. Treat it as a hint; meaning matters more than the score.
