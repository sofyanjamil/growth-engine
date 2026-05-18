# Output JSON Schemas

Canonical shapes for every JSON artifact the plugin emits. Treat these as contracts — downstream automation (Buffer / Later / Publer / n8n) depends on them.

---

## 1. `01-research/verdict.json`

```json
{
  "$schema": "https://json-schema.org/draft/2020-12/schema",
  "type": "object",
  "required": ["product", "verdict", "score", "rationale", "top_risks", "top_opportunities", "generated_at"],
  "properties": {
    "product": {
      "type": "object",
      "required": ["name", "category", "primary_market"],
      "properties": {
        "name": { "type": "string" },
        "category": { "type": "string" },
        "primary_market": { "type": "string" },
        "url": { "type": ["string", "null"] }
      }
    },
    "verdict": { "enum": ["PROCEED", "PIVOT", "KILL"] },
    "score": { "type": "number", "minimum": 1, "maximum": 10 },
    "rationale": { "type": "string", "description": "2-4 sentence explanation of verdict + score" },
    "top_risks": {
      "type": "array",
      "minItems": 3,
      "maxItems": 5,
      "items": {
        "type": "object",
        "required": ["risk", "severity", "mitigation"],
        "properties": {
          "risk": { "type": "string" },
          "severity": { "enum": ["low", "medium", "high", "critical"] },
          "mitigation": { "type": "string" }
        }
      }
    },
    "top_opportunities": {
      "type": "array",
      "minItems": 3,
      "maxItems": 5,
      "items": {
        "type": "object",
        "required": ["opportunity", "leverage", "action"],
        "properties": {
          "opportunity": { "type": "string" },
          "leverage": { "enum": ["low", "medium", "high"] },
          "action": { "type": "string" }
        }
      }
    },
    "framework_scores": {
      "type": "object",
      "description": "Per-framework qualitative summary",
      "properties": {
        "market_validation": { "type": "string" },
        "business_model": { "type": "string" },
        "financial": { "type": "string" },
        "competitive": { "type": "string" },
        "metrics": { "type": "string" },
        "data_sources": { "type": "string" },
        "ai_landscape": { "type": "string" },
        "funding": { "type": "string" }
      }
    },
    "generated_at": { "type": "string", "format": "date-time" }
  }
}
```

---

## 2. `02-content/calendar.json` (index)

```json
{
  "$schema": "https://json-schema.org/draft/2020-12/schema",
  "type": "object",
  "required": ["campaign", "days"],
  "properties": {
    "campaign": {
      "type": "object",
      "required": ["product", "duration_days", "languages", "target_users", "target_impressions", "bucket_ratio", "generated_at"],
      "properties": {
        "product": { "type": "string" },
        "duration_days": { "type": "integer", "minimum": 1 },
        "languages": { "type": "array", "items": { "type": "string" } },
        "target_users": { "type": "integer", "description": "2500 default" },
        "target_impressions": { "type": "integer", "description": "1000000 default" },
        "bucket_ratio": {
          "type": "object",
          "properties": {
            "trust": { "type": "number" },
            "engagement": { "type": "number" },
            "product": { "type": "number" }
          }
        },
        "generated_at": { "type": "string", "format": "date-time" }
      }
    },
    "days": {
      "type": "array",
      "items": {
        "type": "object",
        "required": ["day", "weekday", "theme", "bucket", "pieces"],
        "properties": {
          "day": { "type": "integer", "minimum": 1 },
          "weekday": { "enum": ["Mon", "Tue", "Wed", "Thu", "Fri", "Sat", "Sun"] },
          "theme": { "type": "string", "description": "e.g. 'Teaching/data', 'Pain/story', 'Founder/personal'" },
          "bucket": { "enum": ["trust", "engagement", "product"] },
          "pieces": {
            "type": "array",
            "items": {
              "type": "object",
              "required": ["id", "type", "pattern", "virality_score", "file"],
              "properties": {
                "id": { "type": "string", "description": "e.g. day-07-reel" },
                "type": { "enum": ["story", "carousel", "post", "reel"] },
                "pattern": { "type": "string", "description": "Primary virality pattern from virality.md" },
                "secondary_tags": { "type": "array", "items": { "type": "string" } },
                "virality_score": { "type": "integer", "minimum": 1, "maximum": 10 },
                "file": { "type": "string", "description": "Path to per-day JSON containing full piece detail" }
              }
            }
          }
        }
      }
    }
  }
}
```

---

## 3. `02-content/per-day/day-NN.json`

```json
{
  "$schema": "https://json-schema.org/draft/2020-12/schema",
  "type": "object",
  "required": ["day", "weekday", "theme", "bucket", "stories", "carousel", "post", "reel"],
  "properties": {
    "day": { "type": "integer" },
    "weekday": { "type": "string" },
    "theme": { "type": "string" },
    "bucket": { "enum": ["trust", "engagement", "product"] },
    "stories": {
      "type": "array",
      "minItems": 3,
      "maxItems": 3,
      "items": { "$ref": "#/$defs/story" }
    },
    "carousel": { "$ref": "#/$defs/carousel" },
    "post": { "$ref": "#/$defs/post" },
    "reel": { "$ref": "#/$defs/reel" }
  },
  "$defs": {
    "piece_base": {
      "type": "object",
      "required": ["id", "type", "pattern", "virality_score", "hook", "caption", "hashtags", "cta", "image_description", "image_prompts", "personalization_slots"],
      "properties": {
        "id": { "type": "string" },
        "type": { "type": "string" },
        "pattern": { "type": "string" },
        "secondary_tags": { "type": "array", "items": { "type": "string" } },
        "virality_score": { "type": "integer" },
        "hook": { "type": "string" },
        "caption": { "type": "string", "description": "Includes SEO keywords inline" },
        "hashtags": { "type": "array", "items": { "type": "string" } },
        "cta": { "type": "string" },
        "image_description": { "type": "string", "description": "Model-agnostic scene script" },
        "image_prompts": {
          "type": "object",
          "required": ["nano_banana", "gpt_image_2"],
          "properties": {
            "nano_banana": { "type": "string" },
            "gpt_image_2": { "type": "string" }
          }
        },
        "personalization_slots": { "type": "array", "items": { "type": "string" } }
      }
    },
    "story": {
      "allOf": [{ "$ref": "#/$defs/piece_base" }],
      "properties": {
        "sticker_prompt": {
          "type": "object",
          "description": "Story-only: which IG sticker to add",
          "properties": {
            "kind": { "enum": ["poll", "question", "quiz", "slider", "none"] },
            "text": { "type": "string" },
            "options": { "type": "array", "items": { "type": "string" } }
          }
        }
      }
    },
    "carousel": {
      "allOf": [{ "$ref": "#/$defs/piece_base" }],
      "properties": {
        "slides": {
          "type": "array",
          "minItems": 7,
          "maxItems": 10,
          "items": {
            "type": "object",
            "required": ["slide_number", "headline", "body", "image_description", "image_prompts"],
            "properties": {
              "slide_number": { "type": "integer" },
              "headline": { "type": "string" },
              "body": { "type": "string" },
              "image_description": { "type": "string" },
              "image_prompts": {
                "type": "object",
                "properties": {
                  "nano_banana": { "type": "string" },
                  "gpt_image_2": { "type": "string" }
                }
              }
            }
          }
        }
      }
    },
    "post": {
      "$ref": "#/$defs/piece_base"
    },
    "reel": {
      "allOf": [{ "$ref": "#/$defs/piece_base" }],
      "properties": {
        "reel_details": {
          "type": "object",
          "required": ["video_prompt", "on_screen_text", "shot_list", "duration_seconds"],
          "properties": {
            "video_prompt": { "type": "string", "description": "Model-agnostic video description (Sora/Runway/etc)" },
            "on_screen_text": { "type": "array", "items": { "type": "string" } },
            "shot_list": {
              "type": "array",
              "items": {
                "type": "object",
                "required": ["t", "shot"],
                "properties": {
                  "t": { "type": "string", "description": "e.g. 0:00-0:02" },
                  "shot": { "type": "string" }
                }
              }
            },
            "duration_seconds": { "type": "integer", "minimum": 7, "maximum": 90 }
          }
        }
      }
    }
  }
}
```

### Forbidden fields (do not emit)
- `audio` / `music_suggestion` — explicit user requirement.
- `posting_time` / `scheduled_at` — explicit user requirement (just what to post per day).

---

## 4. SEO page markdown frontmatter

```yaml
---
pillar: blog | vs | alternatives | integrations | glossary
slug: kebab-case-slug
title: "Page title — meta title (50-60 chars)"
meta_description: "120-155 char benefit-driven description with primary keyword."
canonical_url: "https://product.com/<pillar>/<slug>"
primary_keyword: "..."
secondary_keywords: ["...", "..."]
search_intent: informational | commercial | transactional
target_persona: "<ICP segment label>"
estimated_search_volume: low | medium | high
date_published: "2026-05-11"
date_modified: "2026-05-11"
og_image: "/growth/03-seo/assets/<slug>-og.jpg"
og_image_alt: "Alt text doubling as image-gen prompt seed."
schema:
  - type: Article | Product | DefinedTerm | HowTo
    # type-specific fields
  - type: FAQPage
    questions:
      - q: "..."
        a: "..."
  - type: BreadcrumbList
    crumbs: [{ name: "Home", url: "/" }, { name: "Blog", url: "/blog" }, { name: "<title>", url: "<canonical>" }]
internal_links:
  - /glossary/term-1
  - /vs/competitor
  - /blog/related-topic
---

# <H1 — entity-first>

<TL;DR — citation-magnet single sentence>

...
```

---

## 5. `03-seo/WIRE-UP.md` structure (for `growth-wire` command)

```markdown
# Wire-up: growth-engine SEO pages → <detected framework>

Detected framework: **Next.js 14 App Router** (or Astro, SvelteKit, plain HTML)
Detected style: Tailwind v3

## Edits

### Edit 1 of N — Add /blog page at `src/app/blog/[slug]/page.tsx`

**File**: `src/app/blog/[slug]/page.tsx` (create new)

**Content**:
\`\`\`tsx
// Generated by growth-engine
import { getPage } from "@/lib/growth-pages";
export async function generateStaticParams() { ... }
export default async function BlogPage({ params }) { ... }
\`\`\`

### Edit 2 of N — Drop content files under `content/blog/`

**Files** (one per generated page):
- `content/blog/how-to-x-when-y.md`
- ... etc

### Edit 3 of N — Wire llms.txt at public/llms.txt

**File**: `public/llms.txt` (create new)
**Content**: copied from `./growth/03-seo/llms.txt`

...

## Idempotency

Re-running `/growth:wire` detects already-applied edits via marker comments and skips them.
```
