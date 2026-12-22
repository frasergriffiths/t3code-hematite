# Cursor Crimson for T3 Code

A darker, Cursor-inspired custom frontend for the [T3 Code](https://github.com/pingdotgg/t3code) desktop app. It keeps T3's behaviour, swaps the chrome for a Cursor-derived dark shell with a crimson accent, and turns threads, side panels and pages into aligned rounded cards.

Built for T3 Code `0.1.18-nightly.20261222.6614` (tag `v0.1.18-nightly.20261222.6614`).

![Cursor Crimson running in T3 Code](docs/screenshot.png)

> Unofficial project. Not affiliated with, endorsed by, or sponsored by T3 Tools, Inc. or Anysphere, Inc. "T3 Code" and "Cursor" are trademarks of their respective owners. The patch is distributed under the MIT license carried by the upstream project.

## What it changes

- **Cursor 3.35 palette, one step darker:** outer canvas and sidebar `#070707`, cards and content `#0F0F0F`, text `#F5F5F5`, borders at `rgba(245, 245, 245, 0.07)`, using Cursor's translucent `#F5F5F5` overlay tiers for hover and selection.
- **Crimson accent:** `#DC143C` fills, `#E54861` focus and text accent, `#BE123C` hover, white ink on fills.
- **Cursor syntax colours:** mapped from Cursor's shipped VS Code theme through T3 Code's own importer.
- **Card layout:** the thread, right-hand panel surface and the Pull requests, Issues and Usage pages each sit in a `12px` rounded card with the same fill and border. The header stays on the outer canvas in one `40px` row, with `8px` gaps between cards and a `10px` outer frame.
- **Quiet motion:** dialogs, menus, popovers, hovers and panel chrome switch instantly, and the sidebar disables its layout-motion layer so collapsing or expanding Working, Snoozed, Settled or a thread group never animates rows.
- **Sidebar rhythm:** upstream tree geometry is kept intact. Single-line rows are `32px`, titles are `13px / 18px`, cards are padded once with an `8px` radius, group connector rails and folder indents stay aligned, and Working / Snoozed / Settled shelves remain pinned to the bottom when there is room. The sidebar collapse button is hidden while the sidebar is expanded; it appears as the expand button only when collapsed, and the top bar reserves the correct inset so the native traffic lights and expand button never overlap the breadcrumb.
- **Settled shelf drag and drop:** drag threads to reorder them inside Settled, drag them into or out of thread groups there, and drag them between Settled, Active and Pinned. Group membership uses T3's existing server command, so it syncs across devices; the settled order is saved per device in `localStorage` under `t3code:sidebar:settled-order:v1`.
- **Right-hand panel only:** the bottom terminal drawer is removed completely: its top-bar toggle, mount, drawer component and persisted open state are gone. Terminals, project scripts, worktree-setup terminals, terminal-status clicks and the `terminal.toggle` shortcut all use the right-hand panel terminal surface. The side-panel terminal reserves a top strip so its floating action buttons no longer cover the first terminal line.
- **Side chat fits the panel card:** the embedded chat's own card is flattened inside the right-panel surface so a side chat is one card with its header, messages and composer, not a card inside a card.
- **Utility pages:** no sidebar "Back" button on Pull requests, Issues or Usage. The sidebar footer keeps its icons and highlights the active route instead. Issues are hidden by default; restore them any time in **Settings → General → Navigation entries**.
- **Usage as a full page** with a responsive toolbar: filters sit on their own row when narrow, compact period/metric selects and refresh sit below; wide layouts stay on one row. Provider colours for OpenCode, Pi and Muse Code were moved off blue/teal so no cool accents remain on the page. Usage opens as a real page instead of a modal.
- **Unified dialog footers:** every dialog footer is a lighter `#1B1B1B` action band with a top hairline and matching bottom radius, including dialogs that previously had no footer (`Add a theme`, `Add Environment`).
- **Consistent input states:** pressed toggles and segmented controls share the crimson fill, disabled controls keep default cursors, and every pressable control uses `cursor: pointer`.

## Install

Prerequisites: T3 Code desktop at `0.1.18-nightly.20261222.6614`, Git, and [Vite+](https://viteplus.dev/guide/) (`vp`). Node is pinned by the upstream repository.

```sh
git clone https://github.com/frasergriffiths/t3code-cursor-crimson.git
cd t3code-cursor-crimson
./install.sh
```

The script clones upstream T3 Code at the matching tag into `~/.t3/custom-frontends/cursor-crimson-src`, applies `patches/cursor-crimson.patch`, installs dependencies with `vp i`, builds `apps/web`, and prints the folder to select.

Then in T3 Code Desktop:

1. Open **View → Use Custom Frontend…**
2. Select `~/.t3/custom-frontends/cursor-crimson-src/apps/web/dist` (or paste its absolute path).
3. Choose **Trust and Use**.

T3 Code reloads the window. Your servers, agents, threads and connections stay as they are.

To switch back, use **View → Restore Bundled Frontend**.

## Manual build

```sh
git clone --depth 1 --branch v0.1.18-nightly.20261222.6614 https://github.com/pingdotgg/t3code.git t3code-src
cd t3code-src
git apply /path/to/t3code-cursor-crimson/patches/cursor-crimson.patch
vp i
cd apps/web
vp build
```

Select `t3code-src/apps/web/dist` in **View → Use Custom Frontend…**. For live edits run `vp run dev:web` from the repository root instead and use the printed Local URL.

## Repository layout

| Path | Purpose |
| --- | --- |
| `patches/cursor-crimson.patch` | Unified diff against tag `v0.1.18-nightly.20261222.6614` (27 web/shared files, including the removed bottom terminal drawer) |
| `install.sh` | Clone, patch, build and print the frontend folder |
| `docs/screenshot.png` | Screenshot of the custom frontend |

## Where to customise

- **Palette, syntax and theme CSS:** `packages/shared/src/themePalettes.ts` → `CURSOR_CRIMSON_THEME` (`id: "cursor-crimson"`). Colours are the 61 T3 theme roles; `css` holds the layout and behaviour overrides.
- **Default theme routing:** `apps/web/src/themePalette.ts` maps the stock System/Light/Dark preference to `cursor-crimson`.
- **Hidden navigation default:** `apps/web/src/hooks/useHiddenNavigationEntries.ts`.
- **Sidebar utility nav and active state:** `apps/web/src/components/sidebar/SidebarChrome.tsx`.
- **Sidebar toggle and collapsed top-bar layout:** `apps/web/src/components/AppSidebarLayout.tsx` and `packages/shared/src/themePalettes.ts`.
- **Usage provider colours:** `apps/web/src/components/usage/usageProviders.ts`.
- **Usage page layout:** `apps/web/src/components/usage/UsagePage.tsx`.
- **Sidebar drag, settled order and motion:** `apps/web/src/components/Sidebar.tsx`, `Sidebar.logic.ts`, `Sidebar.motion.ts`.
- **Side-panel terminal-only flow:** `apps/web/src/components/chat/useChatTerminalActions.ts`, `PanelLayoutControls.tsx`, `ThreadTerminalDrawer.tsx`, `PersistentThreadTerminals.tsx`.

## Updating

When T3 Code updates, check **About T3 Code**, start the patch branch from that release tag and re-apply or rebase `patches/cursor-crimson.patch`, then rebuild `apps/web`. The custom frontend expects the installed desktop app to supply the matching desktop bridge and server API.

## Known limits

- The frontend only changes the web UI. The desktop shell and server stay stock, apart from what the upstream tag itself ships.
- The terminal lives only in the right-hand panel now; there is no bottom drawer. `terminal.toggle` shows or hides the side-panel terminal surface.
- Settled ordering is per device; thread-group membership is sent to the server.
- Prompt suggestions depend on the provider. The setting is T3 Code's **Settings → Chat → Suggest next prompt**, and only providers that emit suggestions (such as Claude Code or Codex) show one.
- Tested primarily on macOS. The Windows/Linux window-controls overlay may need extra spacing tweaks around the top bar.

## Credits

- Built on [T3 Code](https://github.com/pingdotgg/t3code) (MIT).
- Colour reference: Cursor 3.35's shipped dark theme files.
- Patch and layout: Fraser Griffiths.
