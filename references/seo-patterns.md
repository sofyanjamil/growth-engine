# SEO Page Pattern Library

5-pillar template set used by `seo-engine`. Every generated page conforms to one of these patterns and ships with the canonical schema.org markup.

---

## Pillar 1: `/blog` (TOFU educational)

**Intent**: Informational. User is in problem-awareness or solution-awareness phase.
**Goal**: Earn trust + capture broad search demand + funnel to product page via product-led inline mention.

### Structure
```
<H1 — exact long-tail keyword phrase>
<TL;DR — 2-3 sentence answer in plain entity-first language>
<Why this matters / who this is for>
<Section 1: H2 keyword variant>
  - subsections, examples, original data, screenshots
<Section 2: H2 keyword variant>
<Section 3: Tactical "how to"> — product-led, shows your tool in the workflow
<FAQ block — 4-6 entity-rich Q&As, schema.org/FAQPage>
<CTA — soft, value-additive: "Want this automated? [link to product]">
<Related reading — 3 internal links to other /blog or /glossary pages>
```

### Frontmatter template
```yaml
---
pillar: blog
slug: how-to-x-when-y
title: "How to X when Y — A Practical Guide for [Persona]"
meta_description: "120-155 char benefit-driven description with primary keyword + qualifier."
primary_keyword: "how to x when y"
secondary_keywords: ["x for y", "y problem solving", ...]
search_intent: informational
target_persona: <ICP segment>
estimated_search_volume: <low|medium|high — LLM-estimated>
schema:
  type: Article
  ...
internal_links:
  - /glossary/x
  - /vs/competitor-a
  - /blog/related-topic
---
```

### Schema.org snippet
```json
{
  "@context": "https://schema.org",
  "@type": "Article",
  "headline": "...",
  "datePublished": "<ISO>",
  "dateModified": "<ISO>",
  "author": { "@type": "Organization", "name": "<product>" },
  "publisher": { "@type": "Organization", "name": "<product>", "logo": { "@type": "ImageObject", "url": "..." } },
  "mainEntityOfPage": "<canonical URL>"
}
```

---

## Pillar 2: `/vs` (head-to-head comparison)

**Intent**: Commercial-investigation. User is comparing options and close to purchase.
**Goal**: Highest-conversion page type. Be honest — winning fairly converts.

### Structure
```
<H1: "[Your Product] vs [Competitor]: Honest Comparison for [Persona] (<Year>)">
<TL;DR — one-sentence verdict by use-case>
<Side-by-side table — pricing, top 5 features, target user, integrations, support>
<Where [Your Product] wins>
<Where [Competitor] wins> — be honest, this earns trust
<Which to choose by use-case> — 2-3 concrete persona scenarios with picks
<FAQ — pricing, switching, integration questions>
<CTA — "Start free with [Your Product]" + a soft "[Competitor] is still a solid choice for X — here's their site">
```

### Schema
- `schema.org/Product` for your product + competitor (`competitor` as `@type: SoftwareApplication`)
- `schema.org/FAQPage` for FAQ
- `schema.org/Table` allowed but rarely needed

---

## Pillar 3: `/alternatives` (alternatives to competitor)

**Intent**: Commercial-investigation. User is dissatisfied with competitor and shopping.
**Goal**: Capture defection demand. Position your product as one of N alternatives — readers trust honest catalogues more than "we're the only choice."

### Structure
```
<H1: "Best [Competitor] Alternatives for [Persona] in <Year>">
<TL;DR — top 3 picks at a glance>
<Why people leave [Competitor]> — empathetic, evidence-based (Reddit / G2 review snippets if permissible)
<Alternative 1: Your Product> — concise, benefit-led, with screenshot
<Alternative 2: Competitor-B>
<Alternative 3: Competitor-C>
<Alternative 4-5: Long-tail options>
<Comparison table — pricing, target user, free tier yes/no>
<How to migrate from [Competitor]> — your product's migration path detailed
<FAQ>
```

### Schema
- `ItemList` listing the alternatives
- `schema.org/SoftwareApplication` for each (your product gets full markup; competitors abbreviated)

---

## Pillar 4: `/integrations` or `/use-cases` (mid-funnel)

**Intent**: Solution-aware buyers checking if your product works with their stack or scenario.
**Goal**: Reduce friction-to-purchase by proving fit.

### Structure
```
<H1: "[Your Product] for [Use-Case / Integration Partner]">
<Lede — who this is for, in one paragraph>
<What you can do — 3-5 concrete capabilities, each with screenshot + 1-sentence outcome>
<How it works — 3-step diagram or numbered list>
<Customer story — testimonial or anonymized case>
<Pricing for this use-case>
<Get started — feature-specific CTA>
<Related: links to /blog and /glossary topics>
```

### Schema
- `schema.org/HowTo` for the "how it works" steps
- `schema.org/Product` for your product

---

## Pillar 5: `/glossary` (programmatic mass-volume)

**Intent**: Definition / "what is X?" informational.
**Goal**: Mass top-of-funnel impressions via long-tail. Each page should be short (300-600 words) but entity-dense.

### Structure
```
<H1: "What is [Term]? Definition, Examples, and How It Works">
<Definition — single concise sentence answering "what is X"> — this is the AI-search citation magnet
<Why it matters — 1 paragraph>
<Example — concrete scenario>
<Common variants / related terms — 3-5 with internal links>
<How [Your Product] uses or relates to this concept> — short, product-led, no hard CTA
<Related glossary — 5 internal links>
<FAQ — 2-3 entity-rich Q&As>
```

### Schema
- `schema.org/DefinedTerm` is ideal
- Fall back to `schema.org/Article` if `DefinedTerm` doesn't render well in target framework

### Programmatic generation rules
- One term = one page. Never combine.
- URL: `/glossary/<kebab-cased-term>`
- Definition sentence MUST start with "[Term] is …" or "[Term] refers to …" — LLM crawlers cite this verbatim.

---

## Cross-pillar rules

### Internal linking
- Every page links to at least 3 other pages on the domain.
- Glossary pages link UP to blog/vs/integrations.
- Blog pages link DOWN to glossary.
- /vs and /alternatives link sideways to each other.

### Featured image
- Always include `og:image` and `twitter:image` references in frontmatter.
- 1200×630 standard. Provide an alt-text description that doubles as image-prompt input.

### Authorship + freshness
- Always include `datePublished` + `dateModified` in schema.
- For programmatic glossary, `dateModified` rotates monthly even without content changes (the skill's refresh mode handles this).

### URL hygiene
- Lowercase, kebab-case, no trailing slash, no `.html` extension.
- Stable forever — never change once published. Redirects only if absolutely required.
