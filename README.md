# Hematite for T3 Code

A darker, red-accented custom frontend for the [T3 Code](https://github.com/pingdotgg/t3code) desktop app. Hematite keeps T3's behaviour, swaps the chrome for a near-black shell with one deep red accent, and turns threads, side panels and pages into aligned rounded cards.

Built for T3 Code `0.1.18-nightly.20261222.6614` (tag `v0.1.18-nightly.20261222.6614`).

![Hematite running in T3 Code](docs/screenshot.png)

> Unofficial project. Not affiliated with, endorsed by, or sponsored by T3 Tools, Inc. or Anysphere, Inc. "T3 Code" and "Cursor" are trademarks of their respective owners. The patch is distributed under the MIT license carried by the upstream project.

## What it changes

- **A more consistent UI, with quality-of-life clean-ups:** Hematite standardises cards, headers, dialogs, sidebar spacing, focus behaviour, utility-page navigation, terminal placement, resize handles and loading states across the app, and strips distracting motion except for the live-response shimmer, live activity sweep and Thinking Orb responding indicator. The goal is a calmer, more coherent shell rather than a reskin alone.
- **Cursor 3.35 palette, one step darker:** outer canvas and sidebar `#070707`, cards and content `#0F0F0F`, text `#F5F5F5`, borders at `rgba(245, 245, 245, 0.07)`, using Cursor's translucent `#F5F5F5` overlay tiers for hover and selection.
- **Hematite red accent:** `#DC143C` fills, `#E54861` focus and text accent, `#BE123C` hover, white ink on fills.
- **Exact Cursor syntax colours:** all 68 token roles the Highlights lexer can emit (comments, strings, regex, numbers, operators, keywords, functions, classes, built-in types, JSON keys, CSS selectors, Markdown and diff tokens) are mapped from Cursor 3.35.11's shipped `cursor-dark-color-theme.json` with its TextMate precedence. Alpha colours are flattened over Cursor's `#191919` editor background, and the syntax palette is left at Cursor's brightness instead of being darkened with the UI.
- **Card layout:** the thread, right-hand panel surface and the Pull requests, Issues and Usage pages each sit in a `12px` rounded card with the same fill and border. The header stays on the outer canvas in upstream's `52px` row, so its top and bottom padding are equal and the T3 Code branding, back/forward controls and desktop traffic lights share the same vertical centre. Cards start directly beneath that row with no extra top gap, with `8px` gaps between cards beside each other and a `10px` outer frame.
- **Quiet motion:** dialogs, menus, popovers, hovers, panel chrome and the sidebar layout switch instantly. Collapsing or expanding Working, Snoozed, Settled or a thread group never animates rows. Only the live-response shimmer, live activity sweep, Thinking Orb and rotating spinner verbs keep moving; everything else is motion-free.
- **Responding indicator:** while an agent is responding, the responding row always sits at the very bottom of the thread, below live reasoning, thinking, tool calls and streaming text. It shows a Thinking Orb from [Thinking Orbs](https://www.thinkingorbs.com/), a rotating spinner verb drawn from 196 verbs on [Claude Code Spinner Words](https://alxandrws.com/claude-code-spinner-words/) (retired verbs included, while Claude-based words and "Spinning" are left out), and the elapsed timer. The orb stays in one fixed Thinking Orbs `working` state where it simply spins, so its look never changes as the thread moves between reasoning, tools, waiting or compacting. The composer's busy button uses the same orb. Sidebar working rows show the same orb beside the Working label and elapsed timer in the same neutral colours instead of the blue dashed status; compact sub-sections (outline rows, thread groups and project folders) show the orb alone. Rotating spinner verbs stay in the thread responding row. The shimmer sweep over generating text is smoother and wider.
- **Settled thread sound:** when a thread moves to the Settled shelf, whether by hand or by automatic settlement, a sound plays. Choose **Off**, **Chime**, **Alert**, **Whoosh** or **Click** under **Settings → General → Notifications → Settled thread sound**, preview any sound from the menu, and change it whenever you like. It works independently of Thread notifications while T3 Code is open.
- **Sidebar rhythm:** upstream tree geometry is kept intact. Single-line rows are `32px`, titles are `13px / 18px`, cards are padded once with an `8px` radius, group connector rails and folder indents stay aligned, and Working / Snoozed / Settled shelves remain pinned to the bottom when there is room. Threads with an unsent draft use a subtle red tint instead of orange. Dragging the sidebar width now matches the right-panel handle: a `1px` edge line, the `col-resize` cursor at the edge, and a red line while resizing. The sidebar collapse button is hidden while the sidebar is expanded; it appears as the expand button only when collapsed, and the top bar reserves the correct inset so the native traffic lights and expand button never overlap the breadcrumb.
- **Settled shelf drag and drop:** drag threads to reorder them inside Settled, drag them into or out of thread groups there, and drag them between Settled, Active and Pinned. Group membership uses T3's existing server command, so it syncs across devices; the settled order is saved per device in `localStorage` under `t3code:sidebar:settled-order:v1`.
- **Right-hand panel only:** the bottom terminal drawer is removed completely: its top-bar toggle, mount, drawer component and persisted open state are gone. Terminals, project scripts, worktree-setup terminals, terminal-status clicks and the `terminal.toggle` shortcut all use the right-hand panel terminal surface. Terminal actions (split, new, close) live in the right-panel tab bar beside the layout controls, which keeps its full reserved right inset so the terminal actions, window controls and layout controls never overlap; terminal output fills its card from the top edge with no floating bar covering it.
- **Right-panel states share the card chrome:** browser chrome, file and diff headers, subagent/linked-thread headers, and the pull request detail header all sit in one `40px` transparent toolbar inside the floating card with a quiet hairline below it. The pull request toolbar keeps the card's `16px` inset so its crumbs line up with the title and tabs below, and its count, stack menu, merge, checkout and more controls share one `8px` rhythm with ghost controls pulled onto the same visual edge, in both the loaded card and its loading ghost. The Linked items header uses the same `40px` row and `16px` inset: it names the shared repository in the host's casing with the same text style, so switching between Linked items and a pull request keeps the repository nav in place, and its sort control sits on the right-hand action edge. The browser's address field uses the same default input style as the pull request search field, pressed tabs and toggles inside the header keep the same red fill as segmented tabs on the Usage and pull request pages, the Open in editor split control sits inset at `28px`, and the side chat drops its duplicate bordered title bar for a slim borderless action strip (Add to chat, delete, close), while the embedded chat's own card is flattened into the surface so a side chat is one card, not a card inside a card. The back button in the pull request detail header keeps its full rounded hover surface inside the clipped crumb row instead of being cut off on the left. In Linked items, the shared repository name is a link like the pull request detail crumb: it takes the foreground colour and underline on hover and opens the repository in the preview or browser.
- **Usage page:** the content column uses the same expanded width as Pull requests and Issues, so the filters, totals, charts, breakdown and header line up instead of floating in a narrow centred column. Switching periods or refreshing keeps the previous numbers opaque while the next summary loads, the period controls reserve their slot on Limits, and metric tabs no longer jump when switching between Cost, Tokens and Limits. On narrow layouts the filters and compact selects sit cleanly on their own rows.
- **Shared menu icons:** the sidebar thread menu (single and multi-select) and project folder menu use the same action icons as the thread header menu for status, edit, organize, hand-off, copy, archive and delete actions, including submenu entries. Delete reads the same in both thread menus, adding an ellipsis only while delete confirmation is on.
- **No focus rings, neutral file-tree states:** focus rings and outlines are removed from inputs, buttons, menus and focus-within wrappers across the app, so the sidebar search, Pull requests search, Settings search and dialogs all behave the same. File and diff trees use the neutral sidebar row tints for hover/selection instead of Pierre's default blue accent.
- **Utility pages:** no sidebar "Back" button on Pull requests, Issues or Usage. The sidebar footer keeps its icons and highlights the active route instead. Issues are hidden by default; restore them any time in **Settings → General → Navigation entries**.
- **Click outside closes dialogs:** every dialog and confirmation closes when you press outside its popup, matching the Settings and Usage route modal. That includes confirmation alerts and the project-action and scheduled-task editors.
- **Unified dialog footers:** every dialog footer is a lighter `#1B1B1B` action band with a top hairline and matching bottom radius, including dialogs that previously had no footer (`Add a theme`, `Add Environment`).
- **Consistent input states:** pressed toggles and segmented controls share the red fill, disabled controls keep default cursors, and every pressable control uses `cursor: pointer`.
- **Consistent red buttons:** destructive buttons, dialog actions and destructive menu items reuse the Hematite accent red (`#dc143c`) and text accent (`#e54861`), so red confirmation buttons in every dialog share one shade instead of mixing crimson primary buttons with coral destructive ones; error text keeps its own readable error red.

## Screenshots

Every screenshot below is captured from the current Hematite build at `1440 × 900`. The Issues photo has Issues enabled from **Settings → General → Navigation entries**; Issues stays hidden by default.

### Threads and sidebar

| | |
| --- | --- |
| **Main chat, project card and sidebar**<br>![Main chat with the rounded thread card, syntax-highlighted code block and sidebar row](docs/screenshots/main.png) | **Working shelf and responding indicator**<br>![Working shelf with the Thinking Orb, a rotating spinner verb, elapsed timer and busy composer](docs/screenshots/responding.png) |
| **Sidebar thread menu**<br>![Thread actions menu with shared icons and a red Delete action](docs/screenshots/sidebar-menu.png) | **Settled shelf and undo**<br>![Working and Settled shelves with an expanded settled row and undo pill](docs/screenshots/settled-shelf.png) |
| **Destructive confirmation dialog**<br>![Delete thread dialog with a lighter footer band and red Confirm button](docs/screenshots/delete-dialog.png) | **Side chat in the panel card**<br>![Side chat with the borderless action strip inside the right-panel card](docs/screenshot.png) |

### Right-hand panel

| | |
| --- | --- |
| **Side-panel terminal**<br>![Terminal filling its card from the top with actions in the tab bar](docs/screenshots/terminal.png) | **Files panel**<br>![File tree with neutral hover and selection and search header](docs/screenshots/files.png) |
| **File preview**<br>![File preview with breadcrumb header, code and the inset open-in-editor split control](docs/screenshots/file-preview.png) | **Diff panel**<br>![Changes diff with syntax-coloured code, totals and card toolbar controls](docs/screenshots/diff.png) |
| **Browser preview**<br>![Browser card with the standard address field and a local page rendered in the preview](docs/screenshots/browser.png) | **Linked items**<br>![Linked items card with the host-cased repository header and a linked pull request row](docs/screenshots/linked-items.png) |
| **Pull request detail**<br>![Pull request detail card with the matching 40px header, repository crumbs, description and summary tab](docs/screenshots/pull-request.png) | |

### Pages and settings

| | |
| --- | --- |
| **Pull requests page**<br>![Pull requests page with the expanded card layout, filters and pull request rows](docs/screenshots/pull-requests.png) | **Issues page**<br>![Issues page with the expanded card layout and issue rows](docs/screenshots/issues.png) |
| **Usage page**<br>![Usage page with period and metric controls, daily cost chart, totals and model breakdown](docs/screenshots/usage.png) | **Settings**<br>![Settings General showing Notifications including Settled thread sound and Sidebar controls](docs/screenshots/settings.png) |
| **Settled thread sound menu**<br>![Settled thread sound menu with Off, Chime, Alert, Whoosh, Click and play buttons](docs/screenshots/settings-sound.png) | |

## Install

Prerequisites: T3 Code desktop at `0.1.18-nightly.20261222.6614`, Git, and [Vite+](https://viteplus.dev/guide/) (`vp`). Node is pinned by the upstream repository.

```sh
git clone https://github.com/frasergriffiths/t3code-hematite.git
cd t3code-hematite
./install.sh
```

The script clones upstream T3 Code at the matching tag into `~/.t3/custom-frontends/hematite-src`, applies `patches/hematite.patch`, installs dependencies with `vp i`, builds `apps/web`, and prints the folder to select.

Then in T3 Code Desktop:

1. Open **View → Use Custom Frontend…**
2. Select `~/.t3/custom-frontends/hematite-src/apps/web/dist` (or paste its absolute path).
3. Choose **Trust and Use**.

T3 Code reloads the window. Your servers, agents, threads and connections stay as they are.

To switch back, use **View → Restore Bundled Frontend**.

## Manual build

```sh
git clone --depth 1 --branch v0.1.18-nightly.20261222.6614 https://github.com/pingdotgg/t3code.git t3code-src
cd t3code-src
git apply /path/to/t3code-hematite/patches/hematite.patch
vp i
cd apps/web
vp build
```

Select `t3code-src/apps/web/dist` in **View → Use Custom Frontend…**. For live edits run `vp run dev:web` from the repository root instead and use the printed Local URL.

## Repository layout

| Path | Purpose |
| --- | --- |
| `patches/hematite.patch` | Unified diff against tag `v0.1.18-nightly.20261222.6614` (79 files across web, shared, contracts and the lockfile: layout, theme, sidebar, terminal, settled sound, right-panel card states, pull request detail and linked-items headers, context-menu icons, dialog dismissal, responding orb, spinner verbs, syntax mapping and tests) |
| `install.sh` | Clone, patch, build and print the frontend folder |
| `docs/screenshot.png` | Hero screenshot of the side chat inside the right-panel card |
| `docs/screenshots/` | Gallery screenshots: main chat, responding state, sidebar menu, settled shelf, confirmation dialog, terminal, Files, file preview, Diff, browser preview, Linked items, pull request detail, Pull requests, Issues, Usage, Settings and the settled thread sound menu |

## Where to customise

- **Palette, syntax and theme CSS:** `packages/shared/src/themePalettes.ts` → `HEMATITE_THEME` (`id: "hematite"`). Colours are the 61 T3 theme roles; `css` holds the layout and behaviour overrides.
- **Default theme routing:** `apps/web/src/themePalette.ts` maps the stock System/Light/Dark preference to `hematite`.
- **Hidden navigation default:** `apps/web/src/hooks/useHiddenNavigationEntries.ts`.
- **Sidebar utility nav and active state:** `apps/web/src/components/sidebar/SidebarChrome.tsx`.
- **Sidebar toggle and collapsed top-bar layout:** `apps/web/src/components/AppSidebarLayout.tsx` and `packages/shared/src/themePalettes.ts`.
- **Usage provider colours:** `apps/web/src/components/usage/usageProviders.ts`.
- **Usage page layout:** `apps/web/src/components/usage/UsagePage.tsx`.
- **Top bar height:** `packages/shared/src/themePalettes.ts` leaves `--workspace-topbar-height` at upstream's `52px` instead of overriding it to `40px`, so the branding, history controls, breadcrumb and window controls share one vertically centred row; every header consumer reads that variable. The thread, right-panel and page cards also sit flush under that row (`margin-top: 0`) so the top bar has equal visual top and bottom padding instead of an extra `8px` gap.
- **Sidebar drag, resize rail, settled order and motion:** `apps/web/src/components/Sidebar.tsx`, `Sidebar.logic.ts`, `Sidebar.motion.ts`, and the sidebar resize rules in `HEMATITE_THEME.css`.
- **Side-panel terminal-only flow:** `apps/web/src/components/chat/useChatTerminalActions.ts`, `PanelLayoutControls.tsx`, `ThreadTerminalDrawer.tsx`, `PersistentThreadTerminals.tsx`.
- **Responding indicator:** `apps/web/src/components/chat/RespondingIndicator.tsx` holds `SPINNER_VERBS` (196 verbs from the list, with Claude-based words and "Spinning" excluded), `SpinnerVerb`, `RespondingOrb` (one fixed Thinking Orbs `working` state) and `RespondingStatus` (orb + label or verb, or spinner-only). `TimelineWorkGroupRows.tsx` renders it in `WorkingTimelineRow`, `ComposerPrimaryActions.tsx` shows the orb while sending, `placeRespondingRowAtEnd` in `MessagesTimeline.logic.ts` keeps the indicator at the bottom, and the sidebar uses it in `SidebarThreadRow.tsx`, `SidebarThreadGroup.tsx` and `SidebarProjectFolderHeader.tsx`.
- **Stock spinner:** `apps/web/src/components/ui/spinner.tsx` is left at upstream for the remaining loading states, and the `HEMATITE_THEME.css` allow-list matches both `.visible-animate-spin` and `motion-safe:visible-animate-spin` so they keep spinning under the theme's no-motion rule.
- **Settled thread sound:** `apps/web/src/components/settings/SettledThreadSoundSettings.tsx`, the `settledThreadSoundEnabled` / `settledThreadSound` fields in `packages/contracts/src/settings.ts`, playback in `apps/web/src/threadNotifications.ts`, and Settled transition detection in `apps/web/src/components/ThreadNotificationCoordinator.tsx`.
- **Right-panel state chrome:** the shared in-card toolbar and right-panel card rules in `HEMATITE_THEME.css`, plus the browser address field in `apps/web/src/components/preview/PreviewChromeRow.tsx`; the side chat action strip lives in `apps/web/src/components/chat/SideThreadPane.tsx`, `SubagentPaneHeader` carries `data-surface-subheader`, the pull request detail top bar (`data-pr-header`, `PullRequestDetailPanel.tsx` and `PullRequestGhosts.tsx`) uses the same card-header height and hairline at the card's `16px` inset, with action spacing in `PullRequestThreadLinks.tsx`, `PullRequestStackMenu.tsx` and `PullRequestActionsMenu.tsx`, and the Linked items header (`data-linked-items-header`, `ThreadPullRequestsPanel.tsx`, with repository casing from `pullRequestRepositoryDisplayName` in `pullRequestDetail.logic.ts`) mirrors it.
- **Shimmer animation:** `apps/web/src/index.css` (`live-activity-focus` and `live-tool-shine`) and the animation allow-list in `HEMATITE_THEME.css`.
- **Unsent draft tint:** `apps/web/src/components/sidebar/SidebarThreadRow.tsx` (`draftSurfaceClassName`, `draftPenClassName`).
- **Exact Cursor syntax mapping:** `packages/shared/src/vscodeThemeImport.ts` (`SYNTAX_SCOPES`) and the generated `syntax.dark` object in `HEMATITE_THEME`.

## Updating

When T3 Code updates, check **About T3 Code**, start the patch branch from that release tag and re-apply or rebase `patches/hematite.patch`, then rebuild `apps/web`. The custom frontend expects the installed desktop app to supply the matching desktop bridge and server API.

## Known limits

- The frontend only changes the web UI. The desktop shell and server stay stock, apart from what the upstream tag itself ships.
- The terminal lives only in the right-hand panel now; there is no bottom drawer. `terminal.toggle` shows or hides the side-panel terminal surface.
- Settled ordering is per device; thread-group membership is sent to the server.
- Prompt suggestions depend on the provider. The setting is T3 Code's **Settings → Chat → Suggest next prompt**, and only providers that emit suggestions (such as Claude Code or Codex) show one.
- Tested primarily on macOS. The Windows/Linux window-controls overlay may need extra spacing tweaks around the top bar.

## Credits

- Built on [T3 Code](https://github.com/pingdotgg/t3code) (MIT).
- [Thinking Orbs](https://www.thinkingorbs.com/) by Yogesh Arc (`@yogesharc/thinking-orbs`, MIT).
- Spinner verb list: [Every Word Claude Code Says While It Thinks](https://alxandrws.com/claude-code-spinner-words/) by Alex Andrews.
- Colour reference: Cursor 3.35's shipped dark theme files.
- Patch and layout: Fraser Griffiths.
