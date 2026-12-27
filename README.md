# Quadrant Sidebar

[简体中文](README.zh-CN.md) · [Agent install](#agent-install) · [Build and install](#build-and-install) · [Switch back](#switch-back)

**Four projects, one release. Which threads need you?** Group threads from Storefront, Payments, Dashboard, and Notifications by priority. See which agents are working, which need approval or input, and which finished or failed.

![The same threads grouped by project on the left and by priority on the right, with four quadrants and two section levels. The store thread finishes and both section counts update.](docs/en/overview.gif)

Watch the first thread under **Tonight’s release**. When it goes from **Working** to **Done**, the unread result brings the pending count from **3/5** to **4/5**. Pending includes approvals, input requests, guest requests, and unread completions. Working and failed threads don’t count toward it.

For **T3 Code desktop v0.1.18** · Unofficial frontend patch · Real sidebar, sample data and a simulated backend.

## What it solves

| When you ask… | What Quadrant Sidebar gives you |
| --- | --- |
| **How do I keep related threads together?** | Split the release section into `1.1 Duplicate charges` and `1.2 Late refunds`. Each thread stays in its original project. |
| **Where do new threads and status go?** | Create threads from `+` right into a section and see how many threads need attention. |
| **How do I jump across a busy sidebar?** | Search threads as usual, or click a quadrant in the top color legend to jump straight there. |
| **Can two windows focus on different work?** | Filter Window B down to one launch checklist while Window A keeps the full board. |

<details>
<summary><strong>Priorities & organization (5 demos)</strong> — priority dots, sections, cross-project & forks, drag, section management</summary>

#### 1. Set or clear priority & keep color dots
Right-click any thread and choose **Set priority** (**Important and urgent**, **Important and not urgent**, **Not important and urgent**, **Neither important nor urgent**) or **Clear priority** to move it back to **Other (unset)**. Turning off **Group by priority** still keeps each thread's priority dot visible in the standard sidebar list.

![Right-click a thread to set or clear priority, then toggle back to the normal list to see color dots preserved.](docs/en/priority.gif)

#### 2. Two-level sections & auto-numbering
In **In progress**, open **+ → New section** under any prioritized quadrant (`1`, `2`, …) and **+ → New subsection** inside a top-level section (`1.1`, `1.2`, …). Nesting stops at two levels.

![Create numbered level-1 sections and level-2 subsections from the plus menu.](docs/en/sections.gif)

#### 3. Cross-project grouping & same-priority forks
Group threads from multiple projects inside one quadrant or section without changing any thread's original project ownership. A forked thread with the same priority automatically appears right next to its source thread.

![Group threads from multiple projects together while preserving project ownership and keeping same-priority forks next to their source.](docs/en/projects.gif)

#### 4. Drag threads, sections, projects & quadrants
Drag threads between sections or quadrants (crossing quadrants updates the `priority:*` tag), reorder sections/subsections (max two levels—sections with subsections cannot nest deeper), and drag project containers or quadrant headings to reorder. Dragging never moves a thread to a different project.

![Drag threads, sections, projects, and quadrant headings to reorder them.](docs/en/drag.gif)

#### 5. Collapse, rename & safe delete
Click any header to collapse or expand it. Right-click a section to choose **Rename section** inline, or **Delete section** to remove only the section heading and move its child subsections, projects, and threads up to the parent—no threads are deleted.

![Collapse a section, rename it inline, and delete a section while promoting its children to the parent.](docs/en/manage.gif)

</details>

<details>
<summary><strong>Daily workflow & navigation (3 demos)</strong> — quick create, completion & pending counts, search & legend jump</summary>

#### 6. Quick create & place after sending
In **In progress**, open **+** on any prioritized quadrant or section (not **Other (unset)**) to run **New thread** or **New project**. Sending the first message in that draft automatically applies the quadrant's priority tag and places the thread into that spot.

![Create a new thread from a prioritized section and see it land in place after sending.](docs/en/create.gif)

#### 7. Complete, restore & pending counts
Each section header in **In progress** shows `pending/total` (threads awaiting approval, input, a request, or a completion you haven’t seen yet while the thread is in the `ready` state). Use **Mark section as completed** to move it to **Completed** (which shows totals), and **Move section to in progress** to bring it back. Both actions also update the completion status of threads in the section.

![Mark a section completed, inspect pending and total counts, switch to Completed, and restore it to In progress.](docs/en/complete.gif)

#### 8. Search & top legend jump
Search threads as usual in T3 Code's sidebar search box (section names are not searched). Click any quadrant in the top color legend to clear an active search, unhide and expand that quadrant, and scroll straight to its heading.

![Run thread search, then click a quadrant in the top color legend to clear search, expand it, and scroll to its heading.](docs/en/jump.gif)

</details>

<details>
<summary><strong>Multi-window focus (4 demos)</strong> — Only, tree filter, hide & restore, two windows</summary>

#### 9. Focus with Only
Open **Filter**, hover a quadrant or section, and click **Only** (or right-click a heading → **Show only this priority** / **Show only this section**) to show just that scope in this window.

![Hover a section in the Filter menu and click Only to isolate it in the current window.](docs/en/only.gif)

#### 10. Tree checkboxes
Check or uncheck quadrants, sections, and subsections in **Filter**. A dash (`-`) marks a partially visible parent; click **Show all sections** or **Show all** to reset.

![Toggle tree checkboxes in Filter, showing the dash state on partially visible parents and resetting with Show all.](docs/en/filter.gif)

#### 11. Hide & restore all
Right-click any quadrant or section heading → **Hide in this window** (threads stay intact). The filter bar counts hidden sections, and even when all sections are hidden you can restore everything with **Show all sections** / **Show all**.

![Hide sections via context menu, view the all-hidden prompt, and restore every section.](docs/en/hide.gif)

#### 12. Two windows, separate focus
Keep the full board in Window A while Window B shows only the launch checklist. Window filters stay isolated while layout edits stay shared.

![Window A displays the full priority board while Window B displays only the filtered launch checklist.](docs/en/windows.gif)

</details>

## Build and install

### Agent install

Paste this prompt into your AI coding agent (Claude Code, Codex, etc.). It reads [AGENT_INSTALL.md](AGENT_INSTALL.md) from `main` (not in tag `v0.1.0`), builds from pinned tag **`v0.1.0`**, and returns the verified `dist` path for you to enable:

```text
Read https://github.com/qqz717/quadrant-sidebar/blob/main/AGENT_INSTALL.md
(guide is on main; build from pinned tag v0.1.0 for T3 Code v0.1.18).
Verify desktop version, tools, release commit, script/patch checksums,
4 test files, and non-empty dist/index.html; stop on any mismatch.
Do not edit T3 Code settings or click dialogs. Return the dist path
for these manual steps.
1) View → Use Custom Frontend…
2) Browse… (select dist with index.html)
3) Click Trust and Use only if I trust the code.
```

Full checklist, checksums, and stop rules are in [AGENT_INSTALL.md](AGENT_INSTALL.md).

### Manual build

Requires Bash, Git, `mktemp`, Node.js (upstream pins **26.15.1**), and **pnpm 12.26.0**. Review [build.sh](build.sh) and [quadrant-sidebar.patch](quadrant-sidebar.patch) before running. Network access is needed for upstream `v0.1.18` and any uncached dependencies.

```bash
git clone --branch v0.1.0 --depth 1 https://github.com/qqz717/quadrant-sidebar.git &&
cd quadrant-sidebar &&
mkdir -p "$HOME/quadrant-builds" &&
TMPDIR="$HOME/quadrant-builds" bash build.sh
```

T3 Code reloads this folder on every startup, so keep `TMPDIR` in a persistent directory instead of an OS-cleared temp folder. Each run verifies the patch SHA-256, upstream commit, and patched tree, runs the **4 targeted unit test files**, checks non-empty `dist/index.html`, and prints **Frontend directory** without touching desktop settings.

Have a clean local upstream checkout at [v0.1.18](https://github.com/pingdotgg/t3code/commit/54edf6af83e72fefa86c2977afdd762b9075101c)? Replace the last line below (`TMPDIR` must be outside that checkout, and dirty checkouts are rejected):

```bash
TMPDIR="$HOME/quadrant-builds" bash build.sh /path/to/clean-upstream
```

### Enable in T3 Code (3 manual steps)

> **Trust matters.** A custom frontend and later edits to its files can access connected environments and run commands with your permissions. Keep the build directory under your control.

After the build finishes, enable it yourself in T3 Code desktop:

1. Open **View → Use Custom Frontend…**.
2. Click **Browse…** and select the printed **Frontend directory** (the `dist` folder containing `index.html`).
3. Confirm trust in the code, then click **Trust and Use**.

Click **Group by priority** beside the sidebar search box, right-click a thread, and choose **Set priority**. Unset threads appear under **Other (unset)**.

## Storage and permissions

- **Current view (in memory)** — The **In progress / Completed** tab resets to **In progress** on reload (unlike window filters).
- **This window (`sessionStorage`)** — Section filters (`t3code:sidebar-priority-visibility:v1`) survive window reloads in the same window and stay isolated from other windows. Hiding a section leaves its threads intact.
- **This client (`localStorage`)** — Priority view toggle (`t3code:sidebar-priority-view:v1`), section names, ordering, collapsed state, and completed section markers (`t3code:sidebar-priority-layout:v1`) are stored locally and shared across windows using the same storage.
- **Connected environment** — Setting or clearing priority writes `priority:*` tags via `thread.tag.set` and requires `orchestration:operate` (without it, **Set priority** is disabled). Other clients with access to the same thread can see those tags. Thread completion changes also persist in the connected environment when you switch back to the bundled frontend.

## Switch back

Open **View → Restore Bundled Frontend**. Saved layouts (`localStorage`) and `priority:*` thread tags remain in place. To remove a thread's priority before switching back, right-click it and choose **Set priority → Clear priority**. Check version compatibility before upgrading T3 Code desktop beyond **v0.1.18**.

[Original proposal · Ideas #56062](https://github.com/pingdotgg/t3code/discussions/56062) · [Patched source branch](https://github.com/qqz717/t3code/tree/priority-sidebar-v0.1.18) · [Custom frontend guide](https://t3.codes/docs/custom-frontends)

Unofficial custom frontend patch for T3 Code desktop **v0.1.18**. Quadrant Sidebar **v0.1.0** is independent of T3 Tools, Inc. and is neither endorsed nor maintained by it.

[MIT license](LICENSE). The original copyright notice for T3 Tools, Inc. is preserved. The license covers source code and grants no rights to [upstream trademarks or branding](https://github.com/pingdotgg/t3code/blob/v0.1.18/TRADEMARK.md).
