---
ki-id: PDR-KI-TOOL-GIT-ALMANAC-001
title: 'Git Almanac command and report contract'
date: 2026-10-05
ki-status: current
ki-decision-type: product
ki-decision-type-url: https://knowledgeislands.info/specifications/decision-records/pdr
ki-decision-depends-on: ["GDR-KI-TOOL-GIT-ALMANAC-001"]
---

# PDR-KI-TOOL-GIT-ALMANAC-001: Git Almanac command and report contract

## Context

Git Almanac combines a local activity-calendar engine with author inventories, contribution rankings, and a coherent static report. These views share repository discovery, history selectors, counting semantics, and normalized data. Standalone commands remain pipe-friendly, while multi-file output requires a predictable owned workspace and safeguards against overwriting unrelated files.

## Decision

Git Almanac adopts the following product contract:

- `git-almanac` is the executable, naturally invoked as `git almanac`, and `ALMANAC` is the stable roadmap scope.
- `calendar`, `authors`, and `contributors` are standalone local-history views; `report` assembles all or one named view; `config`, `ignore`, and `init` manage optional repository-local defaults and report hygiene, while `repair` previews a recognised configuration repair and writes only with explicit `--apply`.
- Shared history options select one repository, ref, date interval, date field, author pattern, pathspec set, and merge policy. `commits` is the only accepted metric, with one counting contract shared across the views.
- Author identity is the exact raw Git `Name <email>` pair. Git Almanac does not guess identity equivalence or apply a separate mailmap policy.
- Single-file commands write to standard output unless `--output` is present. A recognised output extension infers HTML, SVG, or JSON when `--format` is absent; an explicit format wins. Calendar sets require `--output-dir`.
- Managed static reports live under `<repository-root>/reports/git-almanac/`. A versioned manifest records the effective repository, revision, selectors, timezone, identity, metric, theme, sections, and managed paths. A complete report rebuilds all managed sections when that contract changes, removes stale owned paths, and preserves unowned files. Partial updates require a compatible manifest; missing, invalid, or unsafe ownership prevents overwrite.
- Optional `<repository-root>/.git-almanac.toml` defaults apply after built-ins and before CLI arguments. `ignore` adds the broad `/reports/` rule only when safe and otherwise adds `/reports/git-almanac/`; `init` configures defaults and ignore behavior without generating a report.
- Repository inspection remains read-only and offline. Release, publication, hosted reporting, forge APIs, identity consolidation, and metrics other than commits remain outside this contract.

## Consequences

Every analytical command can reuse one argument-safe Git history traversal and one normalized counting contract. Users can pipe standalone output, generate deterministic contributor calendar sets deliberately, and rebuild or incrementally refresh a protected local report. The manifest makes each report's effective props inspectable and limits replacement to owned paths. Exact identities can appear separately when Git history contains aliases, and commit shares describe selected history rather than productivity. Configuration stays safe to commit because it contains repository defaults only, while report artifacts can be ignored without hiding unrelated reports.

## References

- [GDR-KI-TOOL-GIT-ALMANAC-001](GDR-KI-TOOL-GIT-ALMANAC-001-adopting-decision-records.md) — establishes the Decision Record collection governing this product record.
