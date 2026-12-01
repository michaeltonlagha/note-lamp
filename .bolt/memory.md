# Project memory

## Product intent & audience

- Bible reading and study app with translations, search, bookmarks, verse sharing/copying, and Scripture toolkit.
- Audience: individual Bible readers wanting a production-quality digital scripture experience.

## Brand personality & voice

- Practical and honest; surfaces gaps directly rather than glossing over them.
- User-facing explanations are concise and option-oriented.

## Visual design & UX direction

- Version picker exposed in three locations: Bible reader header (tap label like "KJV"), Scripture toolkit popup, and Settings.
- Reader header displays the active translation label; labels also appear in search results, copied verses, and bookmarks.
- Settings communicates installed-text status (e.g., "KJV installed — all 66 books available").
- Built with Vite + React, JSX, Tailwind CSS, React hooks, and Lucide React icons. Use `@/` path alias for `src/` imports.

## Decisions, constraints & rationale

- Only KJV text is bundled offline; NKJV, ESV, NIV, NLT options exist in the picker but display the same KJV text.
- Rationale for gap: licensed translations (ESV, NIV, NLT, NKJV) require rights; free public-domain alternatives are limited (e.g., ASV).
- User translation choice persists to account and syncs across devices.
- No extra UI/icon/theme packages beyond the template defaults unless explicitly requested.

## Open questions & assumptions

- Resolve version-switch honesty: either implement real public-domain translations (e.g., ASV) or API integration, or mark non-KJV versions as "coming soon" in the UI.
- Assumption: the current single-text behavior is a known gap to fix, not a permanent design choice.