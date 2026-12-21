# Design index

Start with [project status](status.md) when resuming. This folder is the source of truth for Hard Time Elsewhere. The December 20, 2026 pivot continues the existing project in place.

| Page | Owns |
| --- | --- |
| [Project status](status.md) | Phase, implementation baseline, recent decisions, open questions, next work and audits |
| [Premise and world](premise.md) | Salvager, corporation, drone, shifting origin, cloning and story direction |
| [Interconnected world and shifting](levels.md) | Shared geography, blending rules, traversal and landmark |
| [Combat and stealth](combat.md) | Combat feel, controls, weapons in combat and detection |
| [Progression, powers and weapons](progression.md) | Permanent power learning, finisher, equipment, ammunition, recovery, saves and endings |
| [Prototype and release targets](scope.md) | Proposed cathedral test, success criteria, boundaries and provisional 1.0 target |
| [Cathedral art review](art-review.md) | Run the unchanged build, tune controls, replace art and test traversal |
| [Environment reference library](environment-references.md) | Modular architecture, textures, dimension art and historical references |
| [Character reference library](character-references.md) | Salvager workwear, harness, first-person hardware and intake details |
| [Concept history and archive](concept-history.md) | Earlier directions, superseded decisions, pinned pre-pivot documents and working names |

**Confirmed** means agreed design, not necessarily implemented. **Provisional** means a proposed rule or test target. **Open** means a decision is still needed. **Deferred** means outside the current phase; **Superseded / Archived** means historical material, not an active requirement. See status for what the code actually contains.

## Maintenance

Read the status page and relevant design pages. Discuss, decide, document, and verify in that order. Keep each decision and its rationale in one place and link from related pages. Update affected documentation and code together as the project evolves. Review related docs, links, and dependencies with every commit, then push and verify the remote changes.

Run a full consistency audit at major milestones and every 20 commits. Record the exact audited commit in [project status](status.md) and use `git rev-list --count <audited-commit>..HEAD` to count from it.
