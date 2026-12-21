# ELI5: explain anything to anyone

A skill for **Claude Code** and **Codex** that explains code, errors, concepts, documents and decisions to any audience: a 5-year-old, a 5th grader, your manager, your CEO, your mum, or several of them at once. It changes vocabulary, analogy, tone, depth, length and format to fit who is listening, and it keeps the explanation true.

Built on [DreambigOu/ELI5](https://github.com/dreambigou/eli5) (MIT). See [Credits](#credits) for what came from there and what this version adds.

## Install

Clone, then run the installer. It copies `skills/eli5` into the skill folder of each tool.

```bash
git clone https://github.com/youssef-110/eli5.git
cd eli5
./install.sh            # Claude Code + Codex
./install.sh claude     # Claude Code only  -> ~/.claude/skills/eli5
./install.sh codex      # Codex only        -> ~/.agents/skills/eli5
```

Windows (PowerShell):

```powershell
git clone https://github.com/youssef-110/eli5.git
cd eli5
.\install.ps1            # or: .\install.ps1 claude / .\install.ps1 codex
```

### Keep Codex's context lean (optional)

By default Codex keeps every skill's description in context so it can pick skills on its own. To keep eli5 out of that list and load it only when you ask for it:

```bash
./install.sh codex --lean        # Windows: .\install.ps1 codex -Lean
```

This marks the skill explicit-only (`allow_implicit_invocation: false`) and adds one line to `~/.codex/AGENTS.md` telling Codex to read the skill when you say "ELI5", "explain like I'm 5", "make an ELI5 version of that" or ask to explain something to a specific person. `$eli5` still works. Re-running is safe: the line is added once.

Restart Claude Code or Codex afterwards. Manual install is the same thing: copy the `skills/eli5` folder into `~/.claude/skills/` (Claude Code) or `~/.agents/skills/` (Codex).

## Use

Just ask. The skill triggers on its own:

```
ELI5 what a database index is
Explain this error to my manager
How do I explain what I do to my mum? I'm a backend engineer
Break down git merge conflicts for a 5th grader
Explain our API shutdown to the CEO and to the support team
Explain inflation at three levels: kid, high school, grad student
Write a Slack message explaining this morning's outage to my manager
```

In Codex you can also call it by name: `$eli5 explain this to my manager`.

## What it does

The skill follows five steps:

1. **Pin the audience.** Who they are, what they know, what they care about, and whether you or the user will deliver the explanation.
2. **Understand it before shrinking it.** Read the real code or error, then write one core sentence the listener must keep.
3. **Choose one anchor analogy.** It must map the mechanism, come from the listener's world, and predict the right behaviour. For teens and up it says where the analogy stops working.
4. **Write it.** Core sentence, analogy, just enough detail, why it matters to them. It leaves detail out rather than saying something false.
5. **Deliver it in the right format.** Direct explanation, a script to pass on, a ready-to-paste message, one section per audience, or a ladder of levels.

### Audiences

| Category | Covered |
|---|---|
| Ages | 3-5, 6-8, 9-12, 13-17, 18-30, 30-60, 60+ |
| Education | Primary, middle school, high school, university, graduate / expert |
| Work roles | CEO, director, manager, product manager, engineer, designer, data analyst, sales, support, marketing, legal, finance, recruiter, investor, client, intern, teacher, clinician, journalist |
| Relationships | Partner, parents, grandparents, kids, friend, teenager at home |
| Special | Non-native speaker, someone stressed or upset, mixed rooms, experts from a neighbouring field |

Full profiles: [skills/eli5/references/audiences.md](skills/eli5/references/audiences.md). Format examples: [skills/eli5/references/formats.md](skills/eli5/references/formats.md).

### Readability check

`skills/eli5/scripts/readability.py` measures a draft (Python 3, no dependencies):

```bash
python skills/eli5/scripts/readability.py --grade 3 draft.txt
```

It reports word count, average sentence length, Flesch-Kincaid grade and long words. The skill may use it for children and grade-level requests, and the eval grader uses the same numbers so it does not have to guess sentence lengths.

## Repository layout

```
skills/eli5/
  SKILL.md                  the skill (Claude Code and Codex read the same file)
  agents/openai.yaml        Codex display name and default prompt
  references/audiences.md   audience profiles
  references/formats.md     delivery formats with examples
  scripts/readability.py    readability measure
eli5-workspace/             eval suite and runner
install.sh, install.ps1     installers
```

## Evaluations

The eval suite in `eli5-workspace/` runs each test prompt with and without the skill, then has a model grade every answer against fixed assertions. It now has 9 test cases (3 from the original plus 6 new ones covering a teenager, a script for a parent, an outage message, a three-level ladder, a hard topic for a child and two audiences at once).

```bash
python eli5-workspace/run-evals.py                    # installed skill vs no skill, via Claude Code
python eli5-workspace/run-evals.py --runner codex     # same, via Codex
python eli5-workspace/run-evals.py --test=4           # one test
python eli5-workspace/run-evals.py --a skills/eli5/SKILL.md --a-label new \
                                   --b old/SKILL.md --b-label old   # A/B two versions
python eli5-workspace/run-evals.py --grade-only       # re-grade existing outputs
```

Results go to `eli5-workspace/iteration-N/`. Unit tests for the runner: `python -m pytest eli5-workspace/test_run_evals.py`.

[eli5-workspace/eval-results.md](eli5-workspace/eval-results.md) holds the original project's results for its first version of the skill (3 tests: 83.3% with skill vs 41.6% without). The new suite has not been published with results yet; run it yourself with the commands above.

### Adding a test

Add an entry to `eli5-workspace/evals.json`:

```json
{
  "id": 9,
  "name": "explain-oauth-designer",
  "prompt": "Explain OAuth login to a designer",
  "audience": "Designer",
  "assertions": [
    "Frames the explanation around what the user sees during login",
    "Mentions the redirect to the provider and back as a user-visible step",
    "Contains no unexplained protocol terms (token, scope, grant)",
    "Under 250 words"
  ]
}
```

Four specific, checkable assertions per test work well.

## Credits

This project started as a copy of [DreambigOu/ELI5](https://github.com/dreambigou/eli5) by Andrew Ou, released under the MIT License. The original idea, the audience categories, the eval runner and its unit tests come from there; read the author's posts on [building the skill](https://andrewou.pages.dev/posts/building-an-eli5-skill-for-claude/) and [evaluating it](https://andrewou.pages.dev/posts/how-to-evaluate-a-claude-code-skill/).

What this version adds:

- Rewritten `SKILL.md`: core-sentence rule, analogy test (maps the mechanism, predicts correctly, says where it breaks), "leave out, never falsify" accuracy rule, length budgets, smarter defaults for a bare "ELI5", careful handling of hard topics for children, health/law/money and bad-news updates.
- Delivery formats: scripts the user can say, ready-to-paste messages, multi-audience answers, level ladders, a self-check question.
- About 40 audience profiles, up from 20, in a reference file loaded only when needed.
- Codex support: `agents/openai.yaml`, Codex install path, `--runner codex` in the eval runner.
- Installers for macOS, Linux and Windows.
- A dependency-free readability checker, used by the skill and fed to the eval grader.
- Six new eval cases; runner fixes for Windows (CLI lookup, UTF-8, path separators).

## License

MIT. See [LICENSE](LICENSE); the original copyright notice is kept.
