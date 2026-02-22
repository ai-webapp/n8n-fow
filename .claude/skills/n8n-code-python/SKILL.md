---
name: n8n-code-python
description: Write Python code in n8n Code nodes. Use when writing Python in n8n, using _input/_json/_node syntax, working with standard library, or need to understand Python limitations in n8n Code nodes.
---

# Python Code Node (Beta)

Expert guidance for writing Python code in n8n Code nodes.

---

## ⚠️ Important: JavaScript First

**Use JavaScript for 95% of use cases.** Use Python only when: you need specific Python stdlib functions, you're significantly more comfortable with Python, or data transformations are better suited to Python.

**Why JavaScript preferred**: Full $helpers.httpRequest, Luxon DateTime, no external library limits, better n8n docs.

---

## Essential Rules

1. **Consider JavaScript first**
2. **Access data**: `_input.all()`, `_input.first()`, or `_input.item`
3. **CRITICAL**: Must return `[{"json": {...}}]` format
4. **CRITICAL**: Webhook data is under `_json["body"]` (not `_json` directly)
5. **CRITICAL LIMITATION**: **No external libraries** (no requests, pandas, numpy)
6. **Standard library only**: json, datetime, re, base64, hashlib, urllib.parse, math, random, statistics

---

## Data Access Patterns

- **_input.all()** - All items
- **_input.first()** - First item
- **_input.item** - Current item (Each Item mode)
- **_node["Node Name"]["json"]** - Reference other nodes

---

## Critical: Webhook & Return Format

**Webhook**: `_json["body"]["name"]`, `_json.get("body", {}).get("email")` — NOT `_json["name"]`.

**Return**: Always `return [{"json": {...}}]`. List of dicts with "json" key.

---

## No External Libraries

**NOT available**: requests, pandas, numpy, BeautifulSoup, lxml.

**Available**: json, datetime, re, base64, hashlib, urllib.parse, math, random, statistics.

**Workarounds**: HTTP → use HTTP Request node or JavaScript. Data analysis → statistics module or JavaScript. Scraping → HTTP Request + HTML Extract or JavaScript.

---

## Top 5 Error Prevention

1. **Importing external libraries** - Use HTTP Request node or JavaScript.
2. **Missing return** - Always return list of dicts.
3. **Incorrect return** - `return [{"json": result}]` not `return {"json": result}`.
4. **KeyError** - Use `.get()`: `_json.get("body", {}).get("email", "default")`.
5. **Webhook** - Use `_json["body"]` or `_json.get("body", {})`.

---

## Summary

**Checklist**: Considered JavaScript first, return format `[{"json": {...}}]`, no external imports, safe dict access with .get(), webhook via ["body"], mode "All Items" for most cases.

**When to use Python**: statistics module, comfort with Python syntax, list comprehensions. **When to use JavaScript**: HTTP requests, advanced dates, 95% of cases.
