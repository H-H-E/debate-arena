# Inter-Prompt Contract

Defines the data schemas exchanged between debate components:
- **Formatter** -> outputs structured debate data
- **Factcheck** -> outputs verification results
- **Judge** -> ingests both to render verdict
- **Weekly Summary** -> aggregates notable content over time

---

## 1. Formatter Output Schema

The Formatter processes raw debate messages into structured, tagged output that the Judge can ingest.

```json
{
  "debate_id": "string (UUID or slug)",
  "topic": "string",
  "mode": "string (formal | casual | roast | steelman | adversarial | collaborative)",
  "timestamp": "ISO 8601",
  "messages": [
    {
      "message_id": "integer (sequential, 1-indexed)",
      "side": "A | B",
      "user": "string (username)",
      "raw_text": "string (original message)",
      "cleaned_text": "string (normalized, no markup artifacts)",
      "claims": [
        {
          "claim_id": "string (e.g., A-1-1)",
          "text": "string (the claim made)",
          "type": "assertion | rebuttal | concession | definition | question",
          "supports_topic": true | false,
          "fallacies_detected": ["strawman", "ad_hominem", "..."]
        }
      ],
      "tone": "string (neutral | aggressive | humorous | defensive | evasive | confident | sarcastic)",
      "substance_score": "float (0.0 - 1.0)",
      "flags": ["personal_attack", "gish_gallop", "off_topic", "empty_argument", "..."]
    }
  ],
  "side_a_summary": {
    "user": "string",
    "core_position": "string",
    "key_claims": ["claim_id", "..."],
    "strengths": ["string", "..."],
    "weaknesses": ["string", "..."]
  },
  "side_b_summary": {
    "user": "string",
    "core_position": "string",
    "key_claims": ["claim_id", "..."],
    "strengths": ["string", "..."],
    "weaknesses": ["string", "..."]
  },
  "interaction_quality": {
    "engaged_with_opponent": "boolean (each side)",
    "addressed_counterpoints": "boolean",
    "logical_consistency": "float (0.0 - 1.0)",
    "evidence_quality": "float (0.0 - 1.0)"
  }
}
```

---

## 2. Factcheck Output Schema

The Factcheck component verifies specific claims and provides references the Judge can use.

```json
{
  "debate_id": "string",
  "claim_id": "string (matches Formatter claim_id)",
  "claim_text": "string",
  "verdict": "true | false | partially_true | unverifiable | misleading | out_of_context",
  "confidence": "float (0.0 - 1.0)",
  "explanation": "string (why this verdict was reached)",
  "sources": [
    {
      "url": "string",
      "title": "string",
      "snippet": "string (relevant excerpt)",
      "source_type": "peer_reviewed | news | government | expert_opinion | primary_source | secondary_source | unreliable",
      "supports_verdict": "supports | contradicts | neutral"
    }
  ],
  "context_notes": "string (additional context that modifies interpretation)",
  "related_claims": ["claim_id", "... (other claims that interact with this one)"],
  "timestamp": "ISO 8601"
}
```

---

## 3. Notable Quotes Format

Extracted quotes for weekly summary ingestion. Each quote is a self-contained unit.

```json
{
  "quote_id": "string (UUID)",
  "debate_id": "string",
  "message_id": "integer",
  "side": "A | B",
  "user": "string",
  "quote_text": "string (exact quote)",
  "context_snippet": "string (surrounding text for context, ~50 words)",
  "topic": "string",
  "category": "zinger | profound | memorable | fallacious | steelmanned | concession | perfect_rebuttal",
  "reason_selected": "string (why this quote is notable)",
  "timestamp": "ISO 8601",
  "tags": ["string", "... (e.g., humor, insight, burn, logic, clapback)"]
}
```

---

## 4. Weekly Summary Input Schema

The weekly summary aggregator ingests debate results, notable quotes, and statistics.

```json
{
  "summary_period": {
    "start": "ISO 8601",
    "end": "ISO 8601",
    "week_number": "integer",
    "year": "integer"
  },
  "debates": [
    {
      "debate_id": "string",
      "topic": "string",
      "mode": "string",
      "side_a_user": "string",
      "side_b_user": "string",
      "winner": "side_a | side_b | draw | draw_of_shame | no_contest",
      "message_count": "integer",
      "substance_ratio": "float (0.0 - 1.0, proportion of substantive messages)",
      "top_fallacies": ["string", "..."],
      "factcheck_results": ["claim_id", "... (references to Factcheck outputs)"],
      "timestamp": "ISO 8601"
    }
  ],
  "notable_quotes": [
    // array of Notable Quotes objects (see section 3)
  ],
  "weekly_stats": {
    "total_debates": "integer",
    "wins_by_user": { "username": "integer", "...": "..." },
    "most_common_fallacies": ["string", "..."],
    "average_messages_per_debate": "float",
    "draw_of_shame_count": "integer",
    "topics_covered": ["string", "..."],
    "most_active_users": ["string", "..."]
  },
  "weekly_highlights": {
    "best_debate": "debate_id",
    "best_zinger": "quote_id",
    "most_educational": "debate_id",
    "biggest_draw_of_shame": "debate_id",
    "best_steelman": "quote_id"
  }
}
```

---

## Usage Notes

- All schemas are **JSON-based** for easy parsing and tool integration.
- `debate_id` is the **universal key** linking Formatter output, Factcheck results, and Weekly Summary.
- `claim_id` follows the pattern `{side}-{message_number}-{claim_number}` (e.g., `A-3-2` = Side A, message 3, claim 2).
- Factcheck is **optional** — Judges can render verdicts without it, but Factcheck adds evidentiary weight.
- Notable Quotes are **curated** — not every debate produces one. Empty arrays are valid.
- Weekly Summary can be generated incrementally (per-debate) or batch-processed (end of week).
