# Image Prompt Cookbook

Every content piece carries TWO image fields:

1. `image_description` — model-agnostic, narrative. A "script for the image" a human or any image model can interpret.
2. `image_prompts.nano_banana` + `image_prompts.gpt_image_2` — model-optimized variants.

This document specifies the grammar for each.

---

## 1. `image_description` (model-agnostic)

Read like a film treatment, not a parameter list. Audience: the user, who may render with any model OR brief a designer.

### Required elements (in order)
1. **Subject** — what/who is the main focus.
2. **Action / pose** — what the subject is doing.
3. **Setting** — where, time of day, environment cues.
4. **Composition** — framing (close-up, wide, overhead), focal point.
5. **Lighting / mood** — natural/studio, warm/cool, soft/hard.
6. **Style cue** — editorial, documentary, photo-illustration, etc.
7. **Brand cue** — color anchors, typography note (if applicable), product-screen-region if shown.

### Template
```
A [subject] [doing action] in [setting], shot in [framing] with [lighting]. The mood is [adjective]. Style: [editorial / documentary / poster-graphic / minimalist]. Brand palette: [color names]. [If product visible: include a [device] showing [product screen region].]
```

### Example
```
A teenager in a small Tel Aviv apartment hunched over a laptop at 1am, illustrated in editorial photography style. Mid-shot from over their shoulder, warm desk-lamp lighting against cool blue moonlight from the window. The mood is determined, quietly exhausted. Brand palette: teal accent, deep indigo background. On the laptop screen, a code editor with a Bagrut-style question visible.
```

### Forbidden in this field
- Model-specific syntax (`--ar`, `::`, parameter flags).
- Negative prompts.
- Style references by brand name (e.g. "in Annie Leibovitz style") — keep style descriptive, not derivative.

---

## 2. `image_prompts.nano_banana` (Gemini 2.5 Flash Image / Nano Banana 2)

Nano Banana 2 thrives on **conversational, descriptive natural language** + explicit composition cues. It is excellent at text rendering and instruction-following.

### Prompt grammar
- One paragraph, full sentences.
- Front-load the most important subject.
- Specify camera language ("close-up portrait", "wide establishing shot", "overhead flat-lay").
- Specify lens-like detail ("shallow depth of field", "background blurred").
- If text is in the image, **quote it verbatim** in the prompt and specify font feel ("clean sans-serif", "handwritten marker").
- Specify aspect ratio in natural language ("vertical 9:16 composition for Instagram Reels", "square 1:1 for feed post").
- Brand-color reference: name the hex if memorable, else use color names + adjectives ("muted teal #1e88a8", "deep indigo background").

### Example for a reel cover
```
A vertical 9:16 photo composition for an Instagram Reel cover: close-up portrait of a Hebrew-speaking high-school student leaning forward at a desk lit by a single warm desk lamp, deep indigo wall behind them. Their face is half in shadow, focused, looking down at a laptop. On the laptop screen, in clean sans-serif white text, the words "מתכונת בבגרות?" are visible. The mood is intimate, late-night, determined. Shallow depth of field, background slightly out of focus. No additional graphic overlays.
```

### Example for a glossary featured image (1200×630)
```
A wide 1200x630 horizontal editorial illustration. Clean minimalist composition: a single muted teal circle on a deep indigo gradient background, with the word "Recursion" rendered in elegant serif typography in soft cream. To the right, a thin diagram of three nested circles representing recursive function calls. Style: editorial, magazine-cover quality, no clutter. No people, no laptops, no clichéd code symbols.
```

### Strengths to lean on
- Text-in-image works well — use it for hook overlays.
- Instruction adherence is high — be specific about what NOT to include.
- Good at illustrative + photographic styles equally.

### Weaknesses to plan around
- Sometimes adds unrequested decorative elements — explicitly forbid them ("no additional graphic overlays", "no people").

---

## 3. `image_prompts.gpt_image_2` (GPT Image 2.0)

GPT Image 2.0 prefers **structured natural language** with strong subject-attribute-context separation. It is best-in-class for in-image text rendering and detailed product mockups.

### Prompt grammar
- Subject line first, then attribute lines, then context.
- Use the format: `Subject: …. Style: …. Lighting: …. Composition: …. Text in image (if any): "..."`
- Aspect ratio specified in plain language at the start ("Vertical 9:16 aspect ratio.").
- For product mockups: be explicit about screen content, frame, perspective.

### Example for a feed post (1:1)
```
Vertical square 1:1 aspect ratio.

Subject: A clean editorial-style infographic.
Style: Magazine-cover minimal, flat illustration with subtle paper grain.
Color palette: Deep indigo background (#1a1f3a), muted teal accents (#1e88a8), soft cream text (#f5f0e6).
Composition: Centered. Bold serif headline at top reads "60% of CS students fail the first matkonet — here's why". Below: three numbered bullets in clean sans-serif, each with a small icon. Generous whitespace.
Text in image: "60% of CS students fail the first matkonet — here's why" rendered exactly as written in elegant serif.
No people. No code screenshots. No decorative gradients.
```

### Example for a reel cover
```
Vertical 9:16 aspect ratio.

Subject: A teenage student in profile, half-shadowed, at a desk in a small apartment at night.
Style: Documentary photography, slightly desaturated, editorial feel.
Lighting: Single warm tungsten desk lamp on the right, cool moonlight from the left window.
Composition: Subject occupies left two-thirds. Right third is dim wall with deep indigo paint. Empty space at top suitable for hook text overlay (do not render text — leave clean).
Text in image: none.
Mood: determined, quietly intense.
```

### Strengths to lean on
- Text rendering — best in class.
- Photorealistic product mockups (laptop screens, phone screens).
- Multi-element compositions with clear hierarchy.

### Weaknesses to plan around
- Can over-saturate colors — specify muted/desaturated when in doubt.
- Tends to add stock-photo people unless you specify "no people".

---

## 4. Mapping `image_description` → model prompts

When the generator produces `image_description`, it should produce the two model-specific prompts by:

1. Extracting the core scene (subject + action + setting + composition).
2. **For Nano Banana**: rewrite as a single descriptive paragraph with camera language and explicit "no [forbidden element]" guards.
3. **For GPT Image 2.0**: rewrite as labeled sections (Subject / Style / Lighting / Composition / Text in image), with the aspect ratio statement at the top.

The model-specific prompts should NEVER contradict the `image_description` — they are different surface forms of the same underlying scene.

---

## 5. Brand consistency across pieces

To avoid the campaign looking like 30 disconnected images:

- The skill ships a `references/voice.md`-paired `visual_style` section authored at the same time as voice ingestion. It defines:
  - Primary palette (2-3 colors with hex if possible).
  - Secondary palette (1-2 accents).
  - Type feel (serif/sans, weight).
  - Photo treatment (saturated/muted, warm/cool, documentary/editorial).
  - Recurring motifs allowed (e.g. "warm desk lamp", "single subject in profile").
  - Forbidden visuals (e.g. "no stock-photo handshakes", "no neon", "no cartoon mascots").

Every image_description references the visual_style profile. Every model-specific prompt re-anchors the palette.

---

## 6. Aspect ratios by piece type

| Type | Aspect | Notes |
|---|---|---|
| Reel cover (and reel frames) | 9:16 (1080×1920) | Vertical |
| Feed post | 1:1 (1080×1080) | Square — safest for cross-platform |
| Feed post (alternate) | 4:5 (1080×1350) | Portrait — more space on phone |
| Carousel slide | 1:1 (1080×1080) | All slides same ratio |
| Story | 9:16 (1080×1920) | Vertical |

Always specify the ratio at the top of both model-specific prompts.

---

## 7. Verification note (model behavior)

Nano Banana 2 (Gemini 2.5 Flash Image) and GPT Image 2.0 are recent. On first dogfood:
- Generate 1 sample image per pattern from each model.
- Verify text rendering, palette adherence, "no [forbidden]" instruction adherence.
- If a model consistently ignores certain instructions, update this cookbook with the workaround pattern.
