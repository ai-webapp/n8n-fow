---
name: n8n-code-javascript
description: Write JavaScript code in n8n Code nodes. Use when writing JavaScript in n8n, using $input/$json/$node syntax, making HTTP requests with $helpers, working with dates using DateTime, troubleshooting Code node errors, or choosing between Code node modes.
---

# JavaScript Code Node

Expert guidance for writing JavaScript code in n8n Code nodes.

---

## Essential Rules

1. **Choose "Run Once for All Items" mode** (recommended for most use cases)
2. **Access data**: `$input.all()`, `$input.first()`, or `$input.item`
3. **CRITICAL**: Must return `[{json: {...}}]` format
4. **CRITICAL**: Webhook data is under `$json.body` (not `$json` directly)
5. **Built-ins**: $helpers.httpRequest(), DateTime (Luxon), $jmespath()

---

## Data Access Patterns

- **$input.all()** - All items (batch, aggregation). Most common.
- **$input.first()** - First item only (single object, API response).
- **$input.item** - Current item in "Run Once for Each Item" mode only.
- **$node["Node Name"].json** - Reference other nodes.

---

## Critical: Webhook Data & Return Format

**Webhook**: Data is under `.body`. Use `$json.body.name`, `$json.body.email` — NOT `$json.name`.

**Return**: Always `return [{json: {...}}]` or array of `{json: {...}}`. Never return plain object or string.

---

## Top 5 Error Prevention

1. **Empty code or missing return** - Always return data.
2. **Expression syntax in code** - Use JavaScript: `` `${$json.field}` `` or `$input.first().json.field`, NOT `"{{ $json.field }}"`.
3. **Incorrect return** - `return [{json: result}]` not `return {json: result}`.
4. **Missing null checks** - Use `item.json?.user?.email` or guard clauses.
5. **Webhook body** - Use `$json.body.email` not `$json.email`.

---

## Built-in Functions

- **$helpers.httpRequest({method, url, headers})** - HTTP requests.
- **DateTime** (Luxon) - now, toFormat, plus, minus.
- **$jmespath(data, query)** - Query JSON.

---

## When to Use Code Node

Use when: Complex transformations, custom logic, aggregation across items, API response parsing.

Prefer other nodes when: Simple field mapping (Set), basic filtering (Filter), simple conditionals (IF/Switch), HTTP only (HTTP Request node).

---

## Summary

**Checklist**: Code not empty, return exists, return format `[{json: {...}}]`, data access correct ($input.all/first/item), no n8n expressions in code, webhook data via .body, mode "All Items" for most cases.
