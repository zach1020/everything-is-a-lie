# Writing for people

Everything a person reads in this repository follows this guide: the README, the roadmap, `AGENTS.md`, the background chapters in `docs/`, the paper, and the atlas. The [README](README.md) is the model to copy.

The test is simple. A physicist or mathematician who has never seen this project reads the first screen. Within two minutes, can they say what question we asked, what we found, and why they should believe it? If not, the text is not done.

## The story

Every human-facing piece tells the same story, in this order:

1. **The question.** How many knobs does a theory really have? Does every extension of the Standard Model add as many knobs as it explains?
2. **The surprise.** There was no precise definition of a knob. We made one: count on the output side, by the smallest number of dials that sweeps out everything the theory allows.
3. **What we found.** The suspicion is false: genuinely predictive theories exist. But every one we catalogued has either failed a test (simplest SU(5)) or has not been tested yet (the A₁ neutrino pattern, Starobinsky inflation, the QCD axion).
4. **The symmetry library** that made the counting possible.
5. **How to check it**, and **what we do not claim**.
6. **Where it is going.**

Shorter pieces tell part of it. No piece contradicts it.

## Rules

**1. No internal identifiers in text meant for people.** Ledger numbers, dead-end numbers, review numbers, agent or unit names, and project-internal labels ("Wing", "Pillar", "Tier", "Judge", "island", "surplus") do not appear. Lean theorem and module names do not appear in prose. Name each thing by what it is: "the simplest SU(5) unification", not its ledger number or its theorem.
  - *Allowed:* one link per result to the Lean file that proves it, in a "where to check" table, footnote or appendix. Theorem names may appear in code blocks and in an appendix that maps results to Lean.
  - *Where identifiers belong:* `CATALOG.md` and commit messages only. Not in Lean comments or scripts (see rule 3).

**2. Lead with the result.** The first sentence of every piece, section and table says what is true. History, method and caveats come after.

**3. State what is true now. Do not narrate the project's past.** No "after the refutation of…", no "following the external review…", no "honest verdict". A reader of the paper needs the result, not our journey to it.

  **This applies to code too.** Everything outside `archive/` — Lean files and their doc comments, `statements/`, `scripts/`, and every deliverable — describes what the code *is* and *proves*, never its history. No references to past milestones, roadmap steps, work units, review items, ledger or dead-end IDs, earlier bugs, regressions, fixes, refutations, or "previously"/"now"/"no longer" wording. A docstring says what a theorem states and why it matters, nothing about how we got there. History lives in git.

**4. Explain each term once, in plain words, before using it.** Parameter, prediction, anomaly, hypercharge, representation. If a sentence needs three new terms, it is two sentences.

**5. Short sentences, one idea each.** Aim for under 25 words. No chains of parentheses. No bold on every other phrase. No walls of text in a table cell.

**6. No hype and no vanity numbers.** Do not lead with line counts, theorem counts, module counts or citation counts. They measure effort, not results. Avoid "ultimate", "battle-tested", "end-all", "epistemic architecture", "Library of Alexandria" and the like.

**7. Use the same words everywhere.**

| Say | Meaning |
| --- | --- |
| **parameter** | a dial, counted on the output side (smallest number of dials that sweeps out everything the theory allows) |
| **prediction** | number of measurable quantities minus parameters |
| **tested prediction** | a prediction about a quantity that is already measured |
| **future prediction** | a prediction about a quantity not yet measured well enough |
| **ruled out** | a tested prediction that the data contradicts |
| **proved** | checked in Lean, standard axioms only |
| **encoded** | rests on a table typed in from the literature, not proved |
| **open** | not yet proved |

Always report tested and future predictions separately. Never add them into a single "net" number.

**8. Say what is not claimed, once, plainly.** Experimental numbers are inputs, not theorems. We do not solve the mass gap or explain the Standard Model's numbers.

**9. Show, don't list.** One worked example beats ten bullet points. The two-dials, three-numbers SU(5) example is the canonical one; reuse it.

## Briefs for each deliverable

### README.md — done

It is the model. Keep it under about 150 lines. Update numbers in its findings table only when a proof changes them.

### ROADMAP.md — done

It replaces the old roadmap and the four-phase plan. Keep it in plain language.

### The paper (`paper/everything-is-a-lie.tex`)

Rewrite it. Do not patch it. Target: 20–25 pages, readable by a mathematical physicist.

- **Title:** something like *What Counts as a Parameter? A Machine-Checked Answer, and What It Says About Physics Beyond the Standard Model.*
- **Abstract, under 200 words, in four moves:** the question; the definition; the findings (simplest SU(5): 2 parameters, 1 prediction, ruled out; A₁ neutrinos: 5 parameters, 4 future predictions including no neutrinoless double-beta decay and a mass sum of 0.059–0.073 eV; no catalogued model yet passes a tested prediction); everything checked in Lean 4.
- **Sections:**
  1. Introduction: the question, why counting the knobs in the equations fails, the results in one table.
  2. Defining a parameter: the definition, then the four properties (rewriting can't cheat, knobs can't hide, menus don't help, a prediction is a real risk), with the finite-precision bound.
  3. Counting real models: SU(5), A₁, Starobinsky, the axion. One table with tested and future predictions in separate columns.
  4. The symmetry library: anomaly safety, Standard Model charges, embeddings into SU(5) and SO(10), running couplings, the ten-dimensional Green–Schwarz result.
  5. What is not claimed.
  6. Outlook: the roadmap in one page.
  - Appendix A: map from each result to its Lean file and theorem. This is the only place theorem names appear.
  - Appendix B: how to reproduce.
- **Cut:** identifiers in section titles, the case-split taxonomy, accounting-convention checks, the loophole map, the benchmark-landscape section, and all narration of earlier formalizations that failed.

### The atlas (`atlas/index.html`)

Turn it from an index into a guided story that a visitor scrolls through. Keep it offline and self-contained.

1. **The question,** in one sentence.
2. **The definition, shown:** an interactive picture of simplest SU(5). Two sliders sweep a surface inside the three-dimensional space of the three force strengths. The measured point sits visibly off the surface.
3. **Findings as cards,** one per model: parameters, measurable quantities, predictions, status (ruled out / not yet tested). Each future prediction names the experiment that will test it.
4. **The neutrino window:** a number line from 0.05 to 0.08 eV showing A₁'s window (0.059–0.073 eV) and DESI's current limit (0.072 eV) cutting into it.
5. **The symmetry library,** as five short cards.
6. **Check it yourself** and **what we don't claim.**

Remove from the front page: the identifier-packed hero text, the statistic tiles (modules, lines, theorems, declarations, citations), the case-split taxonomy, the loophole matrix and the module catalog. If any of it is kept, it goes behind a "For contributors" link.

### Background chapters (`docs/`)

Fifteen chapters is too many, and most are reference dumps. Consolidate them into about five chapters that each read start to finish:

1. *What is a parameter?* The definition and its properties, with examples.
2. *Counting real models.* Each model, its count, and its tests.
3. *The symmetry library.* Lie algebras, anomalies, the Standard Model's charges, unification.
4. *Beyond four dimensions.* Orbifolds, six-dimensional anomalies, Green–Schwarz.
5. *Open problems and limits.*

The large reference tables (Cartan matrices, branching rules, running-coupling coefficients) become appendices or generated data files. `docs/README.md` becomes a reading order of five links with one sentence each.

### AGENTS.md — done

It is the one file of rules for people and agents who change the repository. It replaced the old separate agent playbook. Keep it plain and short.

### Catalog (`CATALOG.md`)

Generated from the live Lean library and `docs/`. Lead with the result, keep sentences short, and drop the hype words in rule 6.

## Enforcement

Add a check to `scripts/verify_all.py` that fails if `README.md`, `ROADMAP.md`, `AGENTS.md`, `docs/*.md`, the body of the paper before its appendices, or the visible text of `atlas/index.html` match any of these patterns: `EIAL-`, `DE-[0-9]`, `\bR[0-9]{1,2}\b`, `Zerg`, `swarm`, `Wing`, `Pillar`, `Judge`, `surplus`. Fix each match by renaming the thing for what it is. Do not weaken the check.

Also remove every remaining mention of the old external review file. It has been deleted. Its still-open items are now in the roadmap (Step 1).
