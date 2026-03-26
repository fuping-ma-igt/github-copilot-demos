# Training-Safe Adaptation Plan

This plan applies selected production patterns from `Gaming-Architecture.ArchDocs` without introducing enterprise-level complexity too early in training.

## Goal

Help attendees understand Copilot features faster by keeping the core demo simple while adding a small set of high-value production patterns.

## Target Mix

- Core training simplicity: 70 to 80%
- Production pattern exposure: 20 to 30%

## What We Adopted

### Module 1 (Prompt Files)

- Keep the original one-off vs prompt-file comparison.
- Add evaluation focus on prompt structure quality:
  - clear task definition
  - explicit input requirements
  - output validation expectations

### Module 2 (Custom Instructions)

- Keep enabled vs disabled comparison with the same prompt.
- Add evaluation focus on instruction layering effects:
  - output consistency
  - predictable naming and error handling
  - stable testing and logging expectations

### Module 3 (Custom Agents)

- Keep current scoped-agent workflow and real GitHub PR creation.
- Add evaluation focus on lightweight RPI behavior:
  - small research step
  - explicit plan/decomposition
  - implementation with verification and summary quality

## What We Explicitly Deferred

- Full Epic/Story/Subtask authoring workflow
- Heavy domain governance and compliance content
- External enterprise integrations as baseline training requirements

## Applied Repository Changes

- Updated `README.md` to include this plan in run order and training mode notes.
- Updated `LIVE_DEMO_RUNBOOK.md` to include:
  - beginner-safe core flow
  - optional advanced overlays per module
- Updated `COMPARISON_MATRIX.md` to capture production-pattern signals without adding process overhead.

## Instructor Guidance

1. Run the core script first with no advanced overlays.
2. If audience is comfortable, add one advanced overlay per module.
3. End each module with a short "why this scales to production" explanation.
4. Keep integration-heavy topics for follow-up sessions.

## Success Criteria

- Attendees can explain differences between one-off prompts, prompt files, custom instructions, and scoped agents.
- Attendees can identify at least one production pattern that improves reliability for each module.
- Session stays within 45 to 60 minutes for core mode.
