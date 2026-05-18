# AI-SEO Tactics

Tactics for getting cited by ChatGPT, Perplexity, Claude search, Gemini, and other LLM-powered search surfaces. Layered on top of `seo-patterns.md`.

---

## 1. `llms.txt` and `llms-full.txt`

### `llms.txt` (root: `/llms.txt`)
A markdown index that tells LLM crawlers what your site is about and where to find content. Modeled after `robots.txt` but written for LLMs.

```markdown
# <Product Name>

> <One-sentence product description with primary entity name>

<Product Name> is <category>. It serves <ICP> by <core value prop>.

## Docs
- [Getting started](https://product.com/docs/start): Onboarding guide.
- [API reference](https://product.com/docs/api): Full API specification.

## Blog
- [How to X when Y](https://product.com/blog/how-to-x-when-y): Practical guide for [persona].
- [Common mistake Z](https://product.com/blog/mistake-z): Pitfall analysis.

## Comparisons
- [Product vs Competitor-A](https://product.com/vs/competitor-a): Side-by-side.

## Glossary
- [What is Term-1](https://product.com/glossary/term-1): Definition.
- [What is Term-2](https://product.com/glossary/term-2): Definition.

## Optional
- [Pricing](https://product.com/pricing): Plans and tiers.
- [About](https://product.com/about): Team and mission.
```

**Rules**:
- One-sentence per link description. Entity-rich, no fluff.
- Organize by intent, not by site structure.
- Keep under 100 entries on `llms.txt`; full inventory goes in `llms-full.txt`.

### `llms-full.txt`
Same format, comprehensive. Every page on the site. Used by deep-crawl LLM systems.

---

## 2. Schema.org markup checklist

Every generated page must include at least ONE of:

| Page pillar | Required schema | Optional schema |
|---|---|---|
| /blog | `Article` + `FAQPage` | `HowTo` if tactical |
| /vs | `Product` (yours) + `Product` (competitor abbreviated) + `FAQPage` | `Review` if you cite scores |
| /alternatives | `ItemList` + `SoftwareApplication` (each) | `Review` |
| /integrations | `Product` + `HowTo` | `VideoObject` if demo embedded |
| /glossary | `DefinedTerm` (preferred) or `Article` | — |

### Universal additions
- `BreadcrumbList` on every page (helps Google + LLMs understand site hierarchy).
- `Organization` in site-wide footer JSON-LD (defines your brand entity once).
- `WebSite` with `SearchAction` on homepage.

---

## 3. Citation Magnets

Content patterns LLMs love to cite verbatim. Inject at least ONE per page.

### Magnet 1: Definitive single-sentence definitions
```
"X is the practice of Y, performed by [persona] to achieve [outcome]."
```
Open the page with this. LLM search engines lift it as the snippet answer.

### Magnet 2: Original statistics
A first-party claim with a source.
```
"In our analysis of 10,000 [items], 47% [observation]."
```
Source must be linkable. If you don't have first-party data, synthesize from public aggregates + cite both.

### Magnet 3: Definitive enumerated lists
```
"The 5 most common reasons X fails are: (1) … (2) … (3) … (4) … (5) …"
```
LLMs prefer to cite explicit lists over implicit ones. Number them.

### Magnet 4: Comparison tables
LLMs ingest tables as structured data. A clean 5-column × 5-row comparison gets reused across answer engines.

### Magnet 5: "Last updated" date
LLMs prefer recent content. Surface `dateModified` prominently in the page (not just in schema).

---

## 4. Entity-first writing

LLMs index by entity (canonical noun phrase), not just keywords.

### Rules
- H1, H2, first sentence of each section must contain the canonical entity name.
- Avoid pronoun-heavy openings ("It is a great tool…" → "[Product] is …").
- Use the full noun phrase on first mention in each section, even at the cost of repetition.
- Disambiguate: if the term is ambiguous (e.g. "Python" → language vs animal), include a disambiguating phrase in the opening.

### Entity-first H2 patterns
- "What [entity] is" (definition)
- "How [entity] works" (mechanism)
- "When to use [entity]" (intent)
- "[Entity] vs alternatives" (comparison)
- "[Entity] examples" (illustration)
- "[Entity] limitations" (honesty signal)

---

## 5. FAQ Schema (high-leverage)

`FAQPage` schema is one of the easiest ways to get cited in AI Overviews / Perplexity citations.

### Pattern (4-6 Q&A pairs per page)
```json
{
  "@context": "https://schema.org",
  "@type": "FAQPage",
  "mainEntity": [
    {
      "@type": "Question",
      "name": "Is [entity] X?",
      "acceptedAnswer": {
        "@type": "Answer",
        "text": "Yes/No, because [entity] [explanation in 1-2 sentences with canonical entity name]."
      }
    }
  ]
}
```

### Question selection rules
- Pull from PAA (People Also Ask).
- Pull from Reddit/Quora real questions.
- Phrase questions in natural language ("Is X better than Y?") not keyword-stuffed.
- Each answer must be self-contained — readable out of context. LLMs extract them individually.

---

## 6. Sitemap.xml priority hints

```xml
<url>
  <loc>https://product.com/vs/competitor-a</loc>
  <lastmod>2026-05-11</lastmod>
  <changefreq>monthly</changefreq>
  <priority>0.9</priority>
</url>
```

| Pillar | Priority |
|---|---|
| Homepage | 1.0 |
| /vs, /alternatives | 0.9 |
| /integrations, /use-cases | 0.8 |
| /blog | 0.7 |
| /glossary | 0.5 |

---

## 7. Stable canonical URLs

- Every page declares `<link rel="canonical" href="...">` to itself.
- Never change a URL once published. If you must, 301 redirect.
- Strip tracking params from canonical (`?utm_*` → bare URL).

---

## 8. Semantic HTML

LLM crawlers parse semantic structure. Default Tailwind divs without semantics weaken parseability.

| Use | Not |
|---|---|
| `<article>` for the page body | `<div class="prose">` alone |
| `<section>` for top-level content blocks | `<div>` |
| `<nav>` for nav | `<div role="navigation">` |
| `<aside>` for related content | `<div class="sidebar">` |
| `<time datetime="...">` for dates | `<span>` |
| `<figure>` + `<figcaption>` for images | `<img>` alone |

The wire-up step ensures `WIRE-UP.md` emits semantic-HTML page templates.

---

## 9. Brand entity consistency

Across every page, the brand entity must be:
- Spelled identically (no "ProductCo" + "Product Co" + "Product, Co.").
- Linked from `Organization` schema once site-wide.
- Disambiguated in homepage's `Organization` schema with `sameAs` array (Wikipedia if applicable, LinkedIn, GitHub, official social handles).

This makes you a graspable entity in LLM knowledge graphs.

---

## 10. What NOT to do

- ❌ Hide content behind login/JS-only. LLM crawlers render less than Google.
- ❌ Use `noindex` on programmatic pages — let LLMs see them.
- ❌ Spammy keyword stuffing — modern LLM relevance models penalize, not reward.
- ❌ Block `GPTBot`, `ClaudeBot`, `Perplexity-User`, `OAI-SearchBot` in `robots.txt` unless you have a strong reason — you'll lose AI-search distribution.
