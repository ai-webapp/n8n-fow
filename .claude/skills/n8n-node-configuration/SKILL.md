---
name: n8n-node-configuration
description: Operation-aware node configuration guidance. Use when configuring nodes, understanding property dependencies, determining required fields, choosing between get_node detail levels, or learning common configuration patterns by node type.
---

# n8n Node Configuration

Expert guidance for operation-aware node configuration with property dependencies.

---

## Core Concepts

### 1. Operation-Aware Configuration

**Not all fields are always required** - it depends on operation!

Example Slack: operation='post' needs channel, text. operation='update' needs messageId, text (channel NOT required).

### 2. Property Dependencies

Fields appear/disappear based on other field values (displayOptions). Example: HTTP Request - when method='POST', sendBody appears; when sendBody=true, body is required.

### 3. Progressive Discovery

- **get_node({detail: "standard"})** - DEFAULT. ~1-2K tokens. Covers 95% of needs.
- **get_node({mode: "search_properties", propertyQuery: "..."})** - Find specific fields (auth, body, headers).
- **get_node({detail: "full"})** - Complete schema. Use only when standard insufficient.

---

## Configuration Workflow

1. Identify node type and operation
2. Use get_node (standard detail is default)
3. Configure required fields
4. Validate configuration
5. If field unclear → get_node({mode: "search_properties"})
6. Add optional fields as needed
7. Validate again → Deploy

---

## Common Node Patterns

### Resource/Operation Nodes (Slack, Google Sheets, Airtable)
Structure: `{ resource: " ", operation: " ", ... }`. Different operations = different required fields.

### HTTP-Based Nodes
POST/PUT/PATCH → sendBody available. sendBody=true → body required. authentication != "none" → credentials required.

### Conditional Logic (IF, Switch)
Binary operators (equals, contains) → value1 + value2. Unary operators (isEmpty, isNotEmpty) → value1 only + singleValue: true (auto-added by sanitization).

---

## Best Practices

**Do**: Start with get_node (standard detail), validate iteratively, use search_properties when stuck, respect operation context, trust auto-sanitization.

**Don't**: Jump to detail="full" immediately, configure blindly, copy configs without understanding, manually fix auto-sanitization issues.

---

## Summary

**Configuration Strategy**: Start with get_node (standard) → Configure required fields for operation → Validate → Search properties if stuck → Iterate until valid → Deploy.

**Key Principles**: Operation-aware (different operations = different requirements), Progressive disclosure (start minimal), Dependency-aware (understand field visibility), Validation-driven.
