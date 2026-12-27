---
ki-id: KI-TOOL-GIT-ALMANAC-CLI-009
ki-area: CLI
title: Trend view
ki-project: tools-burndown
ki-priority: low
ki-size: m
ki-assignee: work/ki.tools
ki-status: cancelled
ki-resolution: rejected
ki-blocks: []
ki-blocked-by: []
ki-baseline-ref: null
ki-created-at: 2026-11-26T02:55:00Z
ki-updated-at: 2026-12-27T13:15:30Z
---

# KI-TOOL-GIT-ALMANAC-CLI-009: Trend view

## Goal

Git Almanac shows activity over time at the level of a single repository or of a single user, each existing calendar grid with a line graph beside it on the same spacing.

## Context

Kris asked for this ([legacy line](https://github.com/krisb/ki-cairn-store/blob/b759e7b4506da8df0c4ca680f577bae82f7cfe57/work-legacy/batch-01-initial/ki/ki.sop.tools/folded/ki.prj.tools-burndown/messages.md?plain=1#L63)): Git Almanac to work "at a single Git repo level, or ... on a single user level", each existing calendar grid or a line graph on the same spacing, captured in tools-git-almanac and planned with him. At 0.2.0 (3218a8c) the tool draws calendars, authors and contributors for one repository, filtered by `--author`, `--path` and dates, with no trend view. Captured as triage from the ki.tools reset map ([4.1](https://github.com/krisb/ki-cairn-store/blob/d28c5faeca6ddcf069354dea49e8a645a37d7efb/work/ki/ki.tools/13-reset-map.change.md#41-kisoptools-legacy-10), N12).

## Boundary

- **In:** a trend view for one repository and for one author, aligned with the calendar grid, in the text, SVG, HTML and JSON outputs as planning decides.
- **Out:** aggregating across repositories or a forge; any network request.

## Cancelled

Declined: this work is not carried forward.

## Discussion

Kris asked to plan it with him: which outputs carry the line, and whether "single user" means one author across one repository or across several. Captured as triage for Kris to adopt or cancel.
