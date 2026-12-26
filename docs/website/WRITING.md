# Writing a page

One file in `pages/` makes one web page. `plan.txt` says which classes it covers. The builder owns the format: the order of the sections, the evidence tables, the tables of ports and parameters. You write the content. The builder stops when a page leaves the format.

The reader is an engineer who wants to use the class today, or who has to judge whether it can be relied on. English may not be their first language.

## Steps

1. `python3 tools/dossier.py <page>` lists the classes with their files, the tests with their results, and the validation pages. Read the code of every class, its help page, the base classes it extends, the tests and the validation pages named.
2. Write `pages/<page>.md`. Look at `pages/pump.md` (a component), `pages/tube-bank.md` (a correlation) and `pages/pipe.md` (many options) first.
3. Write the example in `examples/<page>.mo` and run it in OpenModelica. State the result it gives.
4. Make a figure where a picture explains better than words.
5. `./run.sh <out folder> <page>` builds the page and names the first thing that is wrong.

## The front matter

```yaml
title: Four-quadrant pump            # what it is, in words; no class name
class: TRANSFORM.Fluid.Machines.Pump_FourQuadrant   # the main class of plan.txt
kind: component                      # component, correlation, material, function or package, as in plan.txt
summary: At most three sentences. What it calculates, from what, for which cases.
limit: The one limit that most often leads to a wrong result. One or two sentences.
scope: {code: "...", calculation: "...", validation: "..."}      # a few words each: what was compared
none: {validation: "No measurement has been compared yet. ..."}  # for each kind without a check: why, and what the user can do
not_applicable: {calculation: "The function evaluates a formula. Nothing is divided in space or time."}
checks:
- kind: code                         # code, calculation or validation; see guide.md
  what: "Quantity, with the conditions"
  reference: "What it is compared with [Key]"
  test: TRANSFORMTest....            # or tests: [a, b]
  vars: ["unitTests.x[1]"]           # the tracked variables, exactly as in the dossier
  unit: K                            # needed when the error is not relative
  page: pump-four-quadrant           # folder in docs/validation
  # result: "..." instead of vars, for a comparison without a limit; numbers from the analysis page
  # show: value and unit, for a quantity whose value matters, such as an observed order
  # level: system, for a whole circuit
  # only: OpenModelica, for a test that is marked for one tool; say it in `what`
not_covered: |
  - What nobody has checked, and what a reader could think is checked.
references:
- {key: Wylie1978, text: "Authors. *Title.* Publisher, year. Where in it."}
```

- **code**: exact solution, hand calculation, independent calculation, printed calculation. **calculation**: mesh or time step refined. **validation**: measurements only. A correlation that agrees with its own formula is code verification.
- Only tests with a limit from an outside reference count as checks. A result that was only recorded from the model proves nothing; leave it out.
- Read what the test really does before you describe it. Do not merge two checks with different limits into one row when the reader would be misled; do not list twenty rows of the same thing either.
- `what` begins with the quantity in words. No variable names of the test.

## The sections

| Section | Rules |
| --- | --- |
| Choosing | Needed when the page has more than one class. A table: case, class. Every class is named when there are at most 12; otherwise by family. |
| Equations | The equations that define the class, with every symbol explained at first use. Name the parameter where it is the symbol. Cite the source. |
| Assumptions and limits | Where it holds, and **what happens outside**: message, stop, or nothing. For a correlation a table: quantity, range, outside. |
| Use | How to set it up, connect it, start it. Decisions a user has to make, with the default and when to change it. Mistakes that give a wrong number without a message. |
| Example | A small complete model that can be copied, with the result. It must run as printed. |
| Implementation | Numerical choices that change a result or a run time. Leave it out if there are none. |

Ports and parameters, Verification and validation, and References are made by the builder.

## Words

- Short sentences, everyday words, active voice, present tense. American spelling. Units in SI with a space.
- Current state only: never what was different before, never a list of repaired faults.
- No praise and no comfort: say what is so and how large it is. No "accurate", "robust", "simply", "very".
- No "we". No dashes as punctuation. No heading that is a question.
- Say what the reader gets, not what the code does. Class and parameter names in backticks, only where the reader needs them.
- A number has a source: the code, a test result, or a calculation you ran. Never from memory.
- A statement about the literature needs a reference that you know from the code, the help page or the validation page. Do not invent or complete a citation.
- Never claim approval, qualification or fitness for any use.
- No names of plants, projects, people or machines that are not in published sources.

## Examples

- Short code in the text goes in a fenced block (three backticks); a formula goes in `$...$` or `$$...$$`.
- Complete: `within` is not used, an `inner` system is there when fluid components are used (`TRANSFORM.Fluid.SystemTF system` for the pipes and volumes of the library), the experiment annotation gives the stop time. No graphics.
- Between about 10 and 40 lines, one idea, realistic numbers. Name components for what they are.
- Run it with OpenModelica (`tools/try.sh examples/<page>.mo`), and check the result against a hand calculation. State one to three results with the digits that both tools agree on.

## Figures

`figures/<name>.html` holds markup and one `<script>` with a block `{ ... }`, without imports. In the text: `{{figure name | caption}}`.

- A figure answers one question of the section it stands in. A slider is there only when moving it teaches something. A plain sketch in SVG is fine; no figure is better than a decoration.
- The figure uses the equations of the class. Compare at least three points with the class run in OpenModelica, and say in your report how far they agree.
- Colors from `style.css`: `var(--model)` for the subject, `var(--port)`, `var(--mute)`, `var(--ink)`, `var(--rule)`; `#dc2626` for heat or a warning. Never color alone: add a label.
- It works at 340 px and at 760 px: use the `box` helper as in `figures/tube-bank.html`. Every text at least 13 px. Every input has a label with its value and unit. Results go in `<p class="read" aria-live="polite">`.
- Pages of materials: `{{curves | caption}}` draws density, heat capacity, conductivity and viscosity of every material of the page, evaluated from the library. No own figure is needed.
- Ids start with letters of their own, so that two figures on one page do not meet. No NaN at the ends of any slider.

## The help page in the library

Every class keeps a short help page that can be read without a network (`TRANSFORM.UsersGuide.Conventions.Documentation`). A script adds the link to the web page; do not write it yourself.

- No help page, or one that says less than the class needs: write it. One to three sentences first; `Assumptions and limits` and `Use` only when a user would make a mistake without them.
- A long one: keep what a user needs while building a model, and cut what the web page explains better. Nothing that is true may get lost: it is then on the web page.
- A parameter or port without a description gets one, in the declaration.
- Never change an equation, a default or a start value. If the code looks wrong, write it in the report with file, line, the evidence and what it should be.
