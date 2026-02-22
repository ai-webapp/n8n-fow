---
name: n8n-workflow-patterns
description: Proven workflow architectural patterns from real n8n workflows. Use when building new workflows, designing workflow structure, choosing workflow patterns, planning workflow architecture, or asking about webhook processing, HTTP API integration, database operations, AI agent workflows, or scheduled tasks.
---

# n8n Workflow Patterns

Proven architectural patterns for building n8n workflows.

---

## The 5 Core Patterns

1. **Webhook Processing** (Most Common) - Receive HTTP requests → Process → Output. Pattern: Webhook → Validate → Transform → Respond/Notify
2. **HTTP API Integration** - Fetch from REST APIs → Transform → Store/Use. Pattern: Trigger → HTTP Request → Transform → Action → Error Handler
3. **Database Operations** - Read/Write/Sync database data. Pattern: Schedule → Query → Transform → Write → Verify
4. **AI Agent Workflow** - AI agents with tools and memory. Pattern: Trigger → AI Agent (Model + Tools + Memory) → Output
5. **Scheduled Tasks** - Recurring automation. Pattern: Schedule → Fetch → Process → Deliver → Log

---

## Pattern Selection Guide

- **Webhook Processing**: Receiving data from external systems, form submissions, payment webhooks
- **HTTP API Integration**: Fetching data from APIs, syncing with third-party services
- **Database Operations**: Syncing between databases, ETL, scheduled queries
- **AI Agent Workflow**: Conversational AI, AI with tool access
- **Scheduled Tasks**: Recurring reports, periodic data fetching, maintenance

---

## Workflow Creation Checklist

### Planning Phase
- [ ] Identify the pattern (webhook, API, database, AI, scheduled)
- [ ] List required nodes (use search_nodes)
- [ ] Understand data flow (input → transform → output)
- [ ] Plan error handling strategy

### Implementation Phase
- [ ] Create workflow with appropriate trigger
- [ ] Add data source nodes, configure auth
- [ ] Add transformation nodes (Set, Code, IF)
- [ ] Add output/action nodes, configure error handling

### Validation Phase
- [ ] Validate each node (validate_node)
- [ ] Validate complete workflow (validate_workflow)
- [ ] Test with sample data

### Deployment Phase
- [ ] Activate workflow using `activateWorkflow` operation
- [ ] Monitor first executions

---

## Common Gotchas

### 1. Webhook Data Structure
Data is nested under `$json.body`. Use `{{$json.body.email}}` not `{{$json.email}}`.

### 2. Node Execution Order
Check workflow settings → Execution Order. v1 (connection-based) is recommended.

### 3. Expression Errors
Use `{{}}` around expressions. See n8n Expression Syntax skill.

---

## Integration with Other Skills

- **n8n MCP Tools Expert**: Find nodes (search_nodes), create workflows (n8n_create_workflow), deploy templates (n8n_deploy_template)
- **n8n Expression Syntax**: Write expressions, access webhook data ({{$json.body.field}})
- **n8n Node Configuration**: Configure operations for pattern nodes
- **n8n Validation Expert**: Validate workflow structure, fix errors

---

## Summary

**Key Points**:
1. **5 core patterns** cover 90%+ of workflow use cases
2. **Webhook processing** is the most common pattern
3. Use the **workflow creation checklist** for every workflow
4. **Plan pattern** → **Select nodes** → **Build** → **Validate** → **Deploy**
