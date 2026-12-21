# Delivery formats

Short worked examples for each format. They show shape, not wording to copy.

## Direct explanation (default)

> **User:** ELI5 what a database index is
>
> An index lets a database find things without looking at every row.
>
> Think of a cookbook with 500 recipes. To find "pancakes" you could flip every page, or open the index at the back, see "pancakes ... page 212", and jump straight there. A database index is that list at the back: a sorted list of values with directions to where each one lives.
>
> The catch: every time you add a recipe, someone has to update the index too. So indexes make looking things up fast and saving things a bit slower.

Core sentence first, one anchor (cookbook index), one honest limit (writes get slower), no baby talk.

## Literal young child

> **User:** how do I explain the internet to my 4-year-old
>
> You could say:
>
> "You know how we send letters to Grandma? The internet is like a super-fast post office inside the computer. When you watch a cartoon, the computer sends a tiny letter asking for it, and the cartoon comes back in little pieces, really fast, faster than you can blink!"
>
> If she asks "where is the post office?": "It's lots of big computers far away, all holding hands with wires."

The user will speak, so it is a script plus the likely follow-up.

## Script to pass on (adult listener)

> **User:** how do I tell my mum what I do at work? I'm a backend engineer
>
> Something like:
>
> "You know when you order something on an app, and it remembers your address and tells you when it will arrive? The app on your phone is the shop window. I build the back room: the part that stores your order, talks to the warehouse and sends the delivery update. Nobody sees it, but if it breaks, nothing works."
>
> If she asks "so are you a hacker?": "No, the opposite. Part of my job is keeping people's information locked up safely."

First person, sayable, ends with the questions she will likely ask.

## Message draft

> **User:** write a Slack message explaining the outage to my manager
>
> **Short version of what happened this morning**
>
> Between 09:10 and 09:55 about 30% of checkout attempts failed. Cause: a certificate on our payment provider connection expired. It is renewed and checkout is back to normal since 09:55.
>
> Impact: roughly 400 failed orders; most customers retried successfully. Support has the list of the ones who did not.
>
> Next: I'm adding an alert 30 days before any certificate expires (done by Thursday). Nothing needed from you unless you want me to email the affected customers. Should I?

What happened, impact, fix, prevention, one decision for the manager.

## Several audiences

> **User:** explain our move to Kubernetes to the CEO and to the support team
>
> **For the CEO**
> We are moving our servers to a system that adds and removes capacity automatically. It cuts hosting cost about 20% and makes outages shorter. Risk: two weeks of migration, done at night, with a rollback plan.
>
> **For support**
> Nothing changes for customers. During the migration nights (dates below) there may be 5-minute blips; if a customer reports one, tell them it is planned maintenance and post it in #ops.

Same core fact, framed for each listener.

## Ladder

> **User:** explain recursion at different levels
>
> **Age 6:** It's like Russian dolls: you open a doll and find a smaller doll, and you keep going until the tiny one that doesn't open.
>
> **Age 12:** A recipe that says "to make the small version, follow this same recipe". It works only because there is a smallest version that you just make directly.
>
> **High school:** A function that calls itself on a smaller piece of the problem, with a base case that stops the calls.
>
> **University:** Recursion solves a problem by reducing it to smaller instances of itself; it needs a base case and progress toward it. Every call uses stack space, so very deep recursion can overflow; tail calls or iteration avoid that.
>
> **Expert:** Recursion is how inductively defined data (lists, trees, grammars) is usually processed: structural recursion mirrors the data's definition, and its termination follows from well-founded ordering. Whether the compiler eliminates tail calls changes its space behaviour.

Each rung adds exactly one new idea; the core idea never changes.

## Check understanding

When the user is learning for themselves, end with one question:

> Quick check: if you add a new recipe to the cookbook but forget to update the index, what goes wrong when someone looks it up?

Skip it for quick factual answers or when the user is passing the explanation on.
