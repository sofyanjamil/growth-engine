# Virality Pattern Library

The internal pattern catalog every content piece is tagged with and scored against. Used by `content-month` and `content-week-writer`.

## How to use

1. Every piece must be tagged with **exactly one** primary pattern from §1 (and may layer one secondary).
2. Score the piece 1–10 using the rubric in §3.
3. Pieces scoring < 6 should be regenerated before commit to `calendar.json`.

---

## 1. Hook Patterns (primary tag)

### `curiosity-gap`
Open an information loop the viewer must close. Withhold the punchline until end of caption / end of reel.
- **Hook templates**: "The reason no one tells you about X is…" · "I tried X for 30 days. Here's what actually happened." · "Most people get this wrong. Here's why."
- **Use when**: Educational, contrarian, behind-the-scenes, founder.
- **Watch out**: Don't bait — payoff must justify the gap or trust collapses.

### `pattern-interrupt`
Open with a frame the audience does NOT expect from a product like yours.
- **Hook templates**: "Stop doing X." · "Your [tool/method/teacher] is lying to you." · "Unpopular opinion: …" · A wild visual that has nothing to do with the niche, then a hard pivot.
- **Use when**: Saturated niche, cold audience, low save rate.
- **Watch out**: Avoid clickbait that under-delivers. The interrupt must lead somewhere true.

### `contrarian`
Take a stance against industry consensus.
- **Hook templates**: "Everyone says X. They're wrong because…" · "I'd never tell my own students to do X — even though every textbook does."
- **Use when**: Building thought-leadership, differentiating from competitors, in trust bucket.
- **Watch out**: Stance must be defensible. Bring receipts.

### `list-bait`
Promise a finite, scannable list with a number in the hook.
- **Hook templates**: "7 things I wish I knew before X" · "3 mistakes that cost me Y" · "The only 5 [tools/frameworks/habits] you need for Z"
- **Use when**: Save-driven content (carousels especially).
- **Watch out**: Each list item must stand alone. No filler.

### `before-after`
Stark transformation in first 1–3 seconds.
- **Hook templates**: Visual: split screen ugly→clean. Verbal: "My grade before / my grade after." · "30 days ago vs. today."
- **Use when**: Product+CTA, social proof, founder story.
- **Watch out**: Before must be authentic. Fake befores are immediately spotted.

### `three-act-story`
Setup → conflict → resolution, 3-beat structure in 60–90 sec.
- **Hook templates**: "I was about to quit. Then…" · "Day 14 of [challenge]. The thing nobody warned me about…"
- **Use when**: Reels in engagement/pain bucket, founder bucket, Sat content.
- **Watch out**: Conflict must be real, not manufactured. Resolution can be soft.

### `controversial-truth`
A truthful claim the audience secretly agrees with but rarely hears spoken.
- **Hook templates**: "You don't have a [X] problem. You have a [Y] problem." · "The [system/curriculum/industry] is broken because…"
- **Use when**: Engagement/pain bucket, building tribe identity.
- **Watch out**: Truth, not bait. Back it with evidence.

### `behind-the-scenes` (BTS)
Show the unpolished reality of building/teaching/running the product.
- **Hook templates**: "Here's the actual file I use to [task]." · "My desk at 2am working on [feature]."
- **Use when**: Wed BTS slot, trust bucket. Humanizes founder.
- **Watch out**: Avoid hustle-porn aesthetic. Show real, not staged.

### `struggle-to-success`
First-person journey of a hard problem solved.
- **Hook templates**: "I failed [thing] 4 times. Here's what finally worked." · "Why I almost gave up on [product/idea]."
- **Use when**: Founder Sat content, Tuesday pain content.
- **Watch out**: Don't valorize struggle. The audience cares about the WHAT, not the heroics.

### `niche-down`
Take a broad topic and slice it to one hyper-specific audience.
- **Hook templates**: "If you're a [very specific persona] taking [very specific exam], watch this." · "This is only useful if you're [niche]. Everyone else scroll on."
- **Use when**: Cold audience, low CTR, need to over-index on relevance.
- **Watch out**: Scares away potential broad followers. Pair with broad-reach content elsewhere in the week.

### `social-proof-stack`
Lead with proof, not pitch.
- **Hook templates**: "[N] students used this to [outcome]." · "Reviews don't lie. Here's what [persona] actually said…"
- **Use when**: Thu social-proof slot, Sun product+CTA.
- **Watch out**: Real testimonials only. Screenshots > paraphrasing.

---

## 2. Secondary Tags (optional, layer on primary)

- `loop-back` — final shot/line rewinds to the hook for replay completion.
- `comment-bait` — closes with a question that demands disagreement or sharing personal stake. ("Which one is YOUR experience?")
- `save-bait` — phrasing that flags utility for later. ("Save this for when you need it.")
- `share-bait` — phrasing that flags utility for someone the viewer knows. ("Tag the friend who needs this.")
- `dm-bait` — sends viewer to DM for personalized payoff. ("Comment 'X' and I'll send you the template.")
- `meme-format` — uses a current/timeless visual meme template as carrier.

---

## 3. Scoring Rubric (1–10)

Score each dimension 0–2, sum × 1.0 → final 1–10.

| Dimension | 0 | 1 | 2 |
|---|---|---|---|
| **Hook strength** (first 1.5s) | Generic opener | Specific but flat | Specific + visual or verbal interrupt + curiosity |
| **Retention triggers** | None | One mid-piece payoff | Multiple payoffs, loop-back, or escalating stakes |
| **Shareability** | No share trigger | Implicit relatability | Explicit share-bait or universal truth phrased for tagging |
| **Saveability** | One-time consume | Reference value | Tactical utility worth returning to |
| **Comment-bait** | No prompt | Soft question | Hard prompt that demands a stake |

10 raw → score 10. 5 raw → score 5.

**Minimum for ship**: 6/10. Anything below → regenerate.

---

## 4. Anti-patterns (forbid)

- **Manufactured urgency** ("Only 3 spots left!" when there aren't).
- **Empty list-bait** ("5 things every founder needs to know" — without concrete items).
- **AI-tell phrases**: "In today's fast-paced world", "It's important to note that", "Let's dive in", "Game-changer", "Unlock your potential", "Level up", emoji-spam openings.
- **Performative struggle** — exaggerated hardship for sympathy.
- **Bait-and-switch** hooks where payoff doesn't match the open.
- **Generic motivation** unattached to the product's actual outcome.

---

## 5. Bucket alignment

| Bucket | Preferred primary patterns | Forbidden patterns |
|---|---|---|
| **Trust** (60%) | curiosity-gap, list-bait, contrarian, behind-the-scenes, controversial-truth | hard-sell CTA |
| **Engagement/Pain** (30%) | three-act-story, struggle-to-success, controversial-truth, niche-down | product features |
| **Product+CTA** (10%) | before-after, social-proof-stack, list-bait (feature-focused) | abstract value-stack without proof |

---

## 6. Weekday × pattern preferences

| Day | Theme | Bucket | Preferred patterns |
|---|---|---|---|
| Mon | Teaching/data | Trust | list-bait, curiosity-gap, contrarian |
| Tue | Pain/story | Engagement | three-act-story, controversial-truth, niche-down |
| Wed | Behind-the-scenes | Trust | behind-the-scenes, curiosity-gap |
| Thu | Social proof | Trust | social-proof-stack, before-after |
| Fri | Trick/hack | Trust | list-bait, pattern-interrupt, curiosity-gap |
| Sat | Founder/personal | Engagement | struggle-to-success, three-act-story |
| Sun | Product+CTA | Product | before-after, social-proof-stack |
