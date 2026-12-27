---
name: hiqa
description: Use when implementing or debugging any feature, new functionality, API endpoint, UI flow, or bugfix in a HiQA-connected project, maintaining Product Pillars and protected invariants, proposing test cases or executable Web/API checks, triggering targeted generation, or running managed tests via HiQA CodeMode MCP.
metadata:
  version: "0.4.0"
---

# HiQA

HiQA MCP endpoint: `POST https://app.hiqa.ru/mcp` (`Authorization: Bearer hiqa_agt_<token>`). Always communicate with project members and write human-readable draft text in the project `agent_locale` reported in `initialize.instructions` / `hiqa.agentLocale`, keeping tool names, operation IDs, JSON field names, verbatim quotes, and selectors/URLs literal.

## Tools and prompts

- `search`: read-only JS/TS query `(spec) => ...` over the role-filtered OpenAPI catalog (`spec.operations`).
- `execute`: `async () => ...` with frozen `hiqa` (`hiqa.projectId`, `hiqa.agentLocale`, `hiqa.agent.role`) and `await hiqa.call(operationId, input)`. Omitting `project` defaults to `hiqa.projectId`. Omitting `requestKey` on `PUT` operations (`pillars.upsert`) auto-generates a deterministic `Idempotency-Key`. Responses return `{ result, receipts, logs, advisories }`.
- Prompts (`prompts/list`, `prompts/get`): `hiqa-feature` (`feature_slug`, optional `summary`), `hiqa-bugfix` (`symptom`, optional `pillar_key`), `hiqa-pillar-audit`.

## Proactive Pillars & Protected Invariants Recipe

1. **Orient before editing:** Call `pillars.list` and `pillars.invariants` (filter `status` for `violated`, `unprotected`, `pending_acceptance`, or `manual_only`) in parallel via `Promise.all` to see which goals and invariants govern the code you are about to change.
2. **Update Pillars by construction:** As part of every feature, new functionality, or bugfix, call `pillars.upsert` (`pillar`, `merge: true`, `expected_version` when updating) to record `kind` (`feature` or `subsystem`), `title`, `summary`, `goals` (`[{code, statement, priority}]`), protected `invariants` (`[{code, statement, severity, kind, rationale}]`), `components`, `entrypoints`, `evidence_refs`, and any custom `extensions`.
3. **Bind new drafts in one call:** When proposing cases or checks (`cases.propose`, `checks.propose`, `hypotheses.save`), pass `pillar_invariants: [{ pillar_key, invariant_code }]`. HiQA immediately marks the invariant `pending_acceptance` and atomically promotes `draft_id -> case_id` when a person accepts the draft in Inbox (or cleans it up if rejected).
4. **Close protection gaps:** Use `hypotheses.check` for quick black-box checks, `checks.propose` for declarative Web/API checks, or `generation.create` with `target_pillar_keys: ["<pillar_key>"]` (default `scope: "both"`). Never attempt `drafts.accept`, `drafts.reject`, or `environments.create` (`person_required` — ask a person to review in the browser).
5. **Run and act on advisories:** Trigger accepted test plans via `runs.start_plan` (`plan_id`, `environment_id`, `requestKey`), poll `runs.get` / `runs.report`, and address every item in `advisories` (`pillar_sync_recommended`, `pillar_bootstrap_needed`, `pillar_invariants_attention`, `pillar_next_bind_checks`) before finishing your task.
