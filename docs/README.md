# Design index

Start with [project status](status.md) when resuming. This folder is the source of truth for Hard Time Elsewhere.

| Page | Owns |
| --- | --- |
| [Project status](status.md) | Phase, milestone, recent decisions, open questions, and next work |
| [Cathedral art review](art-review.md) | Run the first build, tune controls, replace art and test traversal |
| [Premise and world](premise.md) | Player role, tone, and story beats. Contains a marked story spoiler. |
| [Combat and stealth](combat.md) | Movement, weapons, detection, and assassination |
| [Progression and execution](progression.md) | Weapon roster, pickups, ranks, stolen powers, and gear persistence |
| [Levels and hub](levels.md) | Run structure, theme transitions, and hub access |
| [Prototype and release targets](scope.md) | Proposed prototype questions, success criteria, and 1.0 boundaries |
| [Environment reference library](environment-references.md) | Image references and modular art notes for the monastery slice and hub |
| [Character reference library](character-references.md) | Salvager workwear, harness, first-person hardware, and intake details |
| [Concept history](concept-history.md) | Earlier directions, design references, and working titles |

**Confirmed** means agreed design. **Provisional** means a proposed rule or test target. **Open** means a decision is still needed. **Deferred** means the current design phase sets the idea aside.

## Maintenance

Read the status page and relevant design pages. Discuss, decide, document, and verify in that order. Keep each decision and its rationale in one place and link from related pages. Update affected documentation and code together as the project evolves. Review related docs, links, and dependencies with every commit, then push and verify the remote changes.

Run a full consistency audit at major milestones and every 20 commits. Record the exact audited commit in [project status](status.md) and use `git rev-list --count <audited-commit>..HEAD` to count from it.
