# Claude – n8n Workflow Builder

## Obiettivo

Creare workflow n8n di **alta qualità** usando il server MCP n8n e le 7 skill n8n.
Dopo ogni creazione o aggiornamento di un workflow, restituire **sempre** il link diretto all’istanza.

---

## Strumenti disponibili

### 1. Server MCP (n8n-MCP)

Configurato in `.cursor/mcp.json` con accesso diretto all’istanza n8n live.

- **Istanza**: `https://aiwebapp.space`
- **Tool principali**:
  - Discovery: `tools_documentation`, `search_nodes`, `get_node`, `search_templates`, `get_template`
  - Validazione: `validate_node` (minimal/full), `validate_workflow`
  - Gestione: `n8n_create_workflow`, `n8n_update_partial_workflow`, `n8n_validate_workflow`, `n8n_autofix_workflow`, `n8n_test_workflow`

### 2. n8n Skills

7 skill in `.claude/skills/` che si attivano automaticamente in base al contesto:

| Skill | Quando si attiva |
|-------|-----------------|
| **Expression Syntax** | Espressioni `{{ }}`, variabili `$json`/`$node` |
| **MCP Tools Expert** | Ricerca nodi, template, validazione, gestione workflow |
| **Workflow Patterns** | Progettazione workflow, architettura, connessioni |
| **Validation Expert** | Errori di validazione, debug, falsi positivi |
| **Node Configuration** | Configurazione nodi, dipendenze tra proprietà |
| **Code JavaScript** | Codice JS nei Code node |
| **Code Python** | Codice Python nei Code node |

---

## Processo di build

1. `tools_documentation()` – verifica i tool disponibili
2. `search_templates` – cerca template esistenti (template first)
3. `search_nodes` + `get_node` – se nessun template adatto
4. Configura **tutti** i parametri esplicitamente (usa le skill)
5. `validate_node(minimal)` → `validate_node(full, runtime)` → `validate_workflow`
6. `n8n_create_workflow` o `n8n_update_partial_workflow`
7. **Restituisci il link** (vedi sezione sotto)

**Note tecniche:**
- `n8n_update_partial_workflow` → `addConnection`: usa parametri separati `source`, `target`, `sourcePort`, `targetPort`
- Nodi IF: `branch: “true”` (uscita TRUE) o `branch: “false”` (uscita FALSE)
- Lanciare in parallelo le operazioni indipendenti (ricerche, validazioni)

---

## Output obbligatorio dopo ogni build

Dopo `n8n_create_workflow` o `n8n_update_partial_workflow`, includere **sempre**:

```
✅ Workflow pronto: https://aiwebapp.space/workflow/{id}
```

L’`id` viene estratto dalla response del tool (campo `id` del workflow creato/aggiornato).

---

## Principi operativi

1. **Template first** – Cercare sempre tra i template prima di costruire da zero
2. **Never trust defaults** – Impostare esplicitamente tutti i parametri rilevanti
3. **Validazione a livelli** – minimal → full → workflow, sempre prima del deploy
4. **Attribuzione template** – Se si usa un template: citare autore, username e link n8n.io
5. **Parallelo** – Eseguire in parallelo le operazioni indipendenti

---

## Sicurezza

- Non modificare workflow in produzione senza backup
- Esportare i workflow importanti prima di modificarli
- L’API key è in `.cursor/mcp.json` (già nel `.gitignore`)

---

## Riferimenti

| Risorsa | GitHub | Ruolo |
|---------|--------|-------|
| **n8n-MCP** | https://github.com/czlonkowski/n8n-mcp | Server MCP: documentazione nodi, template, validazione, gestione workflow via API |
| **n8n-Skills** | https://github.com/czlonkowski/n8n-skills | 7 skill: sintassi, pattern, configurazione nodi, validazione, codice JS/Python |

---

## Come usarmi

Descrivi cosa vuoi automatizzare (es. “webhook che invia a Slack”, “scheduled workflow che legge un API e scrive su Google Sheet”). Userò MCP e skill per progettare, validare e deployare il workflow — e ti restituirò il link diretto.
