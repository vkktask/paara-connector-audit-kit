# PAARA Connector Audit — MCP Server

mcp-name: io.github.vkktask/paara-connector-audit

A dependency-free (Python 3.9+ standard library only) MCP server that
exposes the **PAARA seven-factor connector scoring rule** and the
published **13-connector audit** as tools any MCP client can call.

PAARA (Privacy-Aware AI Risk Architecture) treats the connector —
OAuth/API permissions, MCP servers, retrieval pipelines — as the unit
of AI governance. Each connector is coded **Y / N / U** on seven
factors and scored as a band (lower bound: undocumented = absent;
upper bound: undocumented = present), because undocumented is not
evidence of absence.

| Factor | Meaning |
|---|---|
| F1 | Sensitive-data reach |
| F2 | Cross-system aggregation |
| F3 | Non-user-bound credentials |
| F4 | Absent logging (N = logging documented) |
| F5 | Prompt-injection exposure |
| F6 | External sharing |
| F7 | Agentic action capability (write / send / delete / execute) |

## Tools

- `score_connector` — score any connector from its F1–F7 codes.
- `lookup_connector` — look up one of the 13 coded connectors by name.
- `list_connectors` — list the 13 coded connectors with their bands.

In the published audit (documentation retrieved 9 Nov 2026), **9 of 13
connectors score Critical** on the favourable assumption and **12 of
13** on the unfavourable one; none reaches Low.

## Run

```bash
pip install paara-connector-audit
paara-connector-audit            # stdio MCP server
# or
uvx paara-connector-audit
```

Example client configuration:

```json
{
  "mcpServers": {
    "paara-connector-audit": {
      "command": "uvx",
      "args": ["paara-connector-audit"]
    }
  }
}
```

## Method and sources

- Kumar, V., "Privacy-Aware AI Risk Architecture (PAARA)", SSRN,
  DOI 10.2139/ssrn.6784078.
- Full kit (scanner, checklist, DPIA template, coding sheet):
  https://github.com/vkktask/paara-connector-audit-kit
- Archived kit and dataset (Zenodo concept DOI):
  https://doi.org/10.5281/zenodo.24325766

Scores describe **documentation**, not behaviour; coding of the
13-connector dataset is single-coder with no inter-rater reliability
reported. See the kit README for the full limitations list.

## Licence

MIT
