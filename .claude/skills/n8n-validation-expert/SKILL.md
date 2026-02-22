---
name: n8n-validation-expert
description: Interpret validation errors and guide fixing them. Use when encountering validation errors, validation warnings, false positives, operator structure issues, or need help understanding validation results. Also use when asking about validation profiles, error types, or the validation loop process.
---

# n8n Validation Expert

Expert guide for interpreting and fixing n8n validation errors.

---

## Validation Philosophy

**Validate early, validate often.** Validation is typically iterative: expect 2-3 validate → fix cycles. Average: 23s thinking about errors, 58s fixing them.

---

## Error Severity Levels

### 1. Errors (Must Fix) - Blocks workflow execution
- `missing_required` - Required field not provided
- `invalid_value` - Value doesn't match allowed options
- `type_mismatch` - Wrong data type
- `invalid_reference` - Referenced node doesn't exist
- `invalid_expression` - Expression syntax error

### 2. Warnings (Should Fix) - Workflow can be activated but may have issues
- `best_practice`, `deprecated`, `performance`

### 3. Suggestions (Optional) - Nice to have

---

## The Validation Loop

**Pattern**: Configure → validate_node (23s thinking) → Read errors → Fix → validate_node again (58s fixing) → Repeat until valid (usually 2-3 iterations).

---

## Validation Profiles

- **minimal**: Quick checks during editing. Only required fields.
- **runtime** (RECOMMENDED): Pre-deployment. Required fields, value types, allowed values, basic dependencies.
- **ai-friendly**: AI-generated configs. Reduces false positives.
- **strict**: Production. Maximum safety, more warnings.

---

## Common Error Types & Fixes

### missing_required
Add the missing field. Use `get_node` to see required fields.

### invalid_value
Check error message for allowed values. Use `get_node` to see options.

### type_mismatch
Convert value to correct type (e.g. number not string).

### invalid_expression
Use n8n Expression Syntax skill. Check for missing `{{}}` or typos.

### invalid_reference
Check node name spelling. Verify node exists in workflow.

---

## Auto-Sanitization System

Runs on ANY workflow update (n8n_create_workflow, n8n_update_partial_workflow).

**Fixes**: Binary operators → removes singleValue. Unary operators (isEmpty, isNotEmpty) → adds singleValue: true. IF/Switch metadata.

**Cannot fix**: Broken connections (use `cleanStaleConnections`), branch count mismatches, corrupt states.

---

## Recovery Strategies

1. **Start Fresh**: Note required fields from get_node, create minimal valid config, add incrementally.
2. **Clean Stale Connections**: `n8n_update_partial_workflow({id, operations: [{type: "cleanStaleConnections"}]})`
3. **Use Auto-fix**: `n8n_autofix_workflow({id, applyFixes: false})` to preview, then `applyFixes: true`.

---

## Summary

**Key Points**:
1. **Validation is iterative** (avg 2-3 cycles)
2. **Errors must be fixed**, warnings optional
3. **Auto-sanitization** fixes operator structures automatically
4. **Use runtime profile** for balanced validation
5. **Read error messages** - they contain fix guidance
