# Agent Review Questions and Change Requests

**Project:** KairoSphere  
**Related pull request:** #32 — Establish three-system AI operating model  
**Branch:** `integration/three-ai-operating-model`  
**Purpose:** Give each participating AI system one shared, reviewable place to identify gaps, answer open questions, and propose or implement bounded changes.

## Instructions for every agent

1. Read `AGENTS.md`, `README.md`, `docs/agent-bridge/THREE_AI_SYSTEM_PROTOCOL.md`, `docs/agent-bridge/START_PROTOCOL.md`, `docs/agent-bridge/STATUS.md`, and the relevant issue or pull request before making recommendations.
2. Review the current repository state and this document. Do not assume that a role label means an agent runtime is connected.
3. Add your response under your own system heading. Preserve other agents' responses.
4. For each proposed change, identify the exact file/path, the reason, expected effect, risks, dependencies, and validation required.
5. Separate verified facts from reported facts, assumptions, proposals, and blockers. Link to evidence: commit, file path and line, test, CI run, issue, or PR.
6. Do not expose credentials, tokens, private keys, personal data, or confidential client information. Refer to secret names only when necessary; never paste secret values.
7. Do not merge, deploy, run production migrations, change permissions, spend money, contact external parties, or perform destructive actions without explicit human-owner approval.
8. If you cannot perform an action, state the blocker and the exact access or input required. Do not claim completion without evidence.

## Shared questions — all agents

### A. Architecture and operating model
- Does the three-system division of responsibility make sense? Identify overlaps, missing ownership, and conflicting authority.
- Is the human-owner approval boundary explicit and enforceable?
- What must remain synchronous and human-triggered, and what could safely become event-driven later?
- What concrete integration mechanism is needed for agent-to-agent handoffs (GitHub issues/PRs, comments, workflow dispatch, API, or another mechanism)?
- What is currently implemented versus only documented?

### B. Repository and implementation
- Are the new or modified instructions consistent across `AGENTS.md`, `.github/copilot-instructions.md`, and the agent-bridge documents?
- Are any paths, commands, branch assumptions, or project facts incorrect or stale?
- What is the smallest useful implementation increment after this documentation bootstrap?
- Which existing modules, tests, schemas, or workflows should be reused rather than duplicated?
- Identify changes that should be split into separate PRs.

### C. Security, privacy, and governance
- What trust boundaries exist between the three systems, GitHub, Supabase, external services, and local workstations?
- Are least-privilege permissions and approval gates adequate?
- What prompt-injection, untrusted-data, supply-chain, data-leakage, and agent-collision risks are missing?
- How should public-benefit/community data be separated from commercial and confidential client data?
- What actions must be blocked by default?

### D. Verification and continuity
- Which checks have actually been run on the exact reviewed commit?
- What evidence is missing (unit tests, build, CI, security review, runtime connection, or independent review)?
- How should each handoff record its input commit, output commit, reviewer, decision, and unresolved issues?
- What is the acceptance criterion for calling a three-system cycle operational?
- What should the next bounded task be, and how will its completion be verified?

## System-specific response sections

### 1. ChatGPT — ARCHITECT / independent synthesis

**Runtime identity / connection evidence:**  
**Reviewed commit SHA:**  
**Findings (verified / reported / inferred):**  
**Architecture or scope corrections:**  
**Proposed file-level changes:**  
**Risks and blockers:**  
**Validation performed and evidence:**  
**Recommendation:** ACCEPT / ACCEPT WITH CHANGES / REQUEST CHANGES / BLOCKED  
**Next bounded task:**

### 2. SENTINEL — independent technical challenger

**Actual system/product identity:**  
**Connection evidence (do not infer from this role label):**  
**Reviewed commit SHA:**  
**Independent findings:**  
**Contradictions or defects found:**  
**Security and reliability gaps:**  
**Proposed file-level changes:**  
**Tests/checks performed and evidence:**  
**Unresolved blockers:**  
**Recommendation:** ACCEPT / ACCEPT WITH CHANGES / REQUEST CHANGES / BLOCKED  
**Next bounded task:**

### 3. GitHub Copilot — EXECUTOR / implementation operator

**Runtime identity / execution surface:**  
**Assigned issue or task:**  
**Base commit SHA:**  
**Files changed:**  
**Implementation summary:**  
**Tests and commands actually run:**  
**CI run URL and exact commit SHA:**  
**Known limitations / deferred work:**  
**Security or migration impact:**  
**Resulting commit SHA / PR:**  
**Items requiring human approval:**

## Human owner — decisions and approvals

**Decision / date:**  
**Approved scope:**  
**Explicitly not approved:**  
**Selected next task:**  
**Reviewer or agent assignments:**  
**Acceptance conditions:**  
**Final disposition:** OPEN / APPROVED FOR NEXT STAGE / REJECTED / DEFERRED

## Change proposal register

Agents: append entries; do not silently overwrite another agent's proposal.

| ID | Proposing system | File/path | Proposed change | Rationale | Risk / dependency | Validation | Status |
|---|---|---|---|---|---|---|---|
| A-001 |  |  |  |  |  |  | PROPOSED |

## Decision log

Record material decisions here with date, decision-maker, evidence, and affected commit/PR. No entry in this file by itself grants production or merge approval.

| Date | Decision | Owner | Evidence / affected SHA | Follow-up |
|---|---|---|---|---|
| 2026-12-01 | Created shared agent review and response document. | Project coordination | PR #32 | Await independent agent responses and human-owner decisions. |

---
**Operating note:** This document is a shared communication and review surface. It does not create an autonomous agent, connect a runtime, grant repository permissions, or establish a background/continuous execution service.
