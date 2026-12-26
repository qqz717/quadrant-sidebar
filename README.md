# Quadrant Sidebar

[简体中文](README.zh-CN.md) · [Build and install](#build-and-install) · [Switch back](#switch-back)

**Keep the full list in one window and just the launch checklist in another.** Group threads across projects by importance and urgency, then choose which sections each window shows.

Unofficial custom frontend patch for T3 Code desktop **v0.1.18**. Quadrant Sidebar **v0.1.0** is independent of T3 Tools, Inc. and is neither endorsed nor maintained by it.

![Window A shows seven threads across four priorities. Window B shows only the four launch tasks in Payments and Mobile.](docs/windows.png)

## Build and install

Use Bash, Git, `mktemp`, Node.js (upstream pins **26.15.1**) and **pnpm 12.26.0**. Review [build.sh](build.sh) and the [patch](quadrant-sidebar.patch) before running them. The build needs network access to fetch upstream and any uncached dependencies.

```bash
git clone --branch v0.1.0 --depth 1 https://github.com/qqz717/quadrant-sidebar.git
cd quadrant-sidebar
mkdir -p "$HOME/quadrant-builds"
TMPDIR="$HOME/quadrant-builds" bash build.sh
```

The desktop app loads this folder again at startup. The example uses a persistent directory because the system may clear its default temporary folder. Each build creates a fresh subdirectory, checks the upstream commit and patched source, runs targeted tests, then prints **Frontend directory**. The script leaves desktop settings unchanged.

Already have a clean upstream checkout at [v0.1.18](https://github.com/pingdotgg/t3code/commit/54edf6af83e72fefa86c2977afdd762b9075101c)? Replace the last line with the following command. The script clones the checkout into the build directory and rejects local edits or untracked files.

```bash
TMPDIR="$HOME/quadrant-builds" bash build.sh /path/to/clean-upstream
```

> **Trust matters.** A custom frontend and future changes to its files can access connected environments and run commands with your permissions. Keep the build folder under your control.

1. In the desktop app, open **View → Use Custom Frontend…**.
2. Choose **Browse…** and select the printed **Frontend directory** (the `dist` folder containing `index.html`). Select **Trust and Use** only if you trust the code.
3. Click **Group by priority** beside the sidebar search box. Right-click a thread and choose **Set priority**. Threads without a priority appear under **Other (unset)**.

## Try it in two windows

| Build a launch checklist | Focus on one section |
| --- | --- |
| Click **+ → New section** under a priority. Use **+ → New subsection** inside the checklist for Payments and Mobile. | In the second window, open **Filter**. Hover over Launch checklist and click **Only**. Use the checkboxes to fine-tune the list or **Show all** to reset it. |
| ![The plus menu on Launch checklist offers New thread, New project and New subsection.](docs/sections.png) | ![Mobile is hidden while Payments remains visible. A dash marks a partially visible parent.](docs/filter.png) |

The screenshots show the sidebar component with fictional projects and threads in a compact row layout. The window labels and captions are annotations.

## What gets saved

- **In this window** — Section filters use `sessionStorage`. Reloading the window keeps its filter. Hiding a section leaves its threads intact.
- **In this client** — The priority view, section names, ordering and collapsed state use `localStorage`. Windows sharing that storage share the layout.
- **In the connected environment** — Setting or clearing priority updates `priority:*` thread tags through `thread.tag.set` and requires `orchestration:operate`. Other clients with access to the same thread can see those tags.

## Switch back

Choose **View → Restore Bundled Frontend**. This switches the interface back and leaves saved layouts and thread tags in place. To remove a priority, use **Set priority → Clear priority** before switching back. Check version compatibility before upgrading the desktop app.

[Original proposal · Ideas #56062](https://github.com/pingdotgg/t3code/discussions/56062) · [Patched source branch](https://github.com/qqz717/t3code/tree/priority-sidebar-v0.1.18) · [Custom frontend guide](https://t3.codes/docs/custom-frontends)

[MIT license](LICENSE). The original copyright notice for T3 Tools, Inc. is preserved. The license covers source code and grants no rights to [upstream trademarks or branding](https://github.com/pingdotgg/t3code/blob/v0.1.18/TRADEMARK.md).
