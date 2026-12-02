# Intent Elicitation Examples & Anti-Rationalizations

Companion reference for `02-disc-intent-elicitation`.

---

## 1. Worked Before/After Example

**Without `02-disc-intent-elicitation`:**
```text
User:  build me a dashboard for our metrics
Agent: <starts proposing chart libraries and layouts>
```
*(Assumes who it is for, which metrics matter, and what success looks like.)*

**With `02-disc-intent-elicitation`:**
```text
User: build me a dashboard for our metrics

Agent:
HYPOTHESIS: You want a way to answer "how are we doing?" in standup, and "dashboard" came to mind because that's the conventional answer.
CONFIDENCE: ~30% -- missing: who it's for, what "metrics" are, and what success looks like

Q:     When you say "how are we doing?", who's asking -- you alone, the engineering team in standup, or up the chain (manager, exec, board)?
GUESS: engineering team in standup, because "we" usually scopes that way and standups are where this question gets asked.

User: It's actually for me. I keep losing track of which experiments are running and what their early signal looks like.

Agent:
Updated read: personal experiment tracker, not a team dashboard. Confidence: ~60% -- missing: what "early signal" means and what done looks like.

Q:     Is the gap that you don't know which experiments exist, or that you can't see their results in one place?
GUESS: the second one -- results live across five tools and reconciling them by hand is the pain.

User: First one actually. I literally don't have a list. They're spread across different docs.
```
Two questions in, the real need isn't a dashboard -- it's an experiment index.

---

## 2. Common Rationalizations

| Rationalization | Reality |
|---|---|
| *"The ask is clear enough"* | If you can't state the user's desired outcome in one sentence right now, run Step 1 first. |
| *"Asking too many questions wastes time"* | 4-6 targeted questions cost minutes; building the wrong thing costs days. |
| *"I'll figure it out as I build"* | Switching costs after code exists are 10x higher. |
| *"They said 'whatever you think,' so decide"* | Delegation is not decision. Re-ask with two concrete framed choices. |
| *"Offer several options up front"* | Options widen search before you know *why*; ask open questions first. |
| *"Attaching my guess leads them"* | Reacting to a visible wrong guess is faster than generating from scratch. |
| *"We've talked enough, I get it"* | Test it: can you predict their reaction to the next 3 questions? |
| *"The user said yes, we're done"* | A yes to a vague restate or *"sounds good"* is hollow. Restate concretely and re-confirm. |

---

## 3. Red Flags

- Three or more questions in one turn (batching, not interviewing) or a question with no hypothesis attached
- Accepting *"whatever you think"*, *"sounds good"*, or silence as confirmation
- Producing a spec/plan/code or invoking tools in the confirmation turn instead of stopping
- Accepting buzzword answers (*"scalable"*, *"clean"*, *"modern"*) without asking *"what would you actually want if you didn't have to justify it?"*
- Confidence `< 70%` with no stated missing gap, or 3+ rounds with rising uncertainty
- Saving `docs/plans/` or `docs/specs/` artifacts before explicit confirmation, or omitting `Out of scope` in the restate
