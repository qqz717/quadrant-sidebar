# Agent Install Guide · Quadrant Sidebar

[English README](README.md) · [简体中文 README](README.zh-CN.md)

Runbook for AI coding agents building **Quadrant Sidebar v0.1.0** for **T3 Code desktop v0.1.18**.

> **Branch note:** This guide lives on `main` (`https://github.com/qqz717/quadrant-sidebar/blob/main/AGENT_INSTALL.md`) and is not in the `v0.1.0` tag. Read this guide from `main`, then clone pinned tag **`v0.1.0`** to build.

## Hard rules

- **Build and verify only.** Never edit T3 Code settings, app bundles, or session data.
- **Never click UI dialogs** or accept trust prompts for the user, and never claim the frontend enables automatically without manual approval.
- **Stop on any mismatch or failure.** Do not edit `build.sh`, skip checks or tests, or silently swap tool versions.

## Step 1: Check T3 Code desktop version

Confirm the installed T3 Code desktop app is **v0.1.18** (upstream tag `v0.1.18`, commit `54edf6af83e72fefa86c2977afdd762b9075101c`).

- On macOS, inspect `CFBundleShortVersionString` in the app's `Info.plist` if accessible; otherwise ask the user to confirm.
- **Stop immediately** if the desktop app is not **v0.1.18**.

## Step 2: Check tools and network

```bash
bash --version
git --version
command -v mktemp
node --version
pnpm --version
```

- Required tools: `bash`, `git`, `mktemp`, `node`, `pnpm`.
- **`pnpm` version:** must be exactly **`12.26.0`** (`build.sh` exits on any other version).
- **Node.js version:** upstream pins **`26.15.1`**. Verify compatibility before running.
- **Network access:** needed to clone this release repo (unless already cloned locally), fetch upstream `v0.1.18`, and download any uncached pnpm dependencies. Passing a clean local upstream checkout skips cloning upstream `t3code` only; you still need the release repo and any uncached dependencies.
- **Stop immediately** if any tool is missing, `pnpm` is not `12.26.0`, or required sources cannot be fetched.

## Step 3: Clone `v0.1.0` and verify release integrity

T3 Code desktop reloads the custom frontend folder on every startup, so build inside a persistent folder under the user's control (such as `$HOME/quadrant-builds`), never `/tmp`.

```bash
mkdir -p "$HOME/quadrant-builds" &&
git clone --branch v0.1.0 --depth 1 \
  https://github.com/qqz717/quadrant-sidebar.git \
  "$HOME/quadrant-builds/quadrant-sidebar-v0.1.0" &&
cd "$HOME/quadrant-builds/quadrant-sidebar-v0.1.0"
```

If that clone path already exists, do not delete it—verify it is a clean checkout at the pinned commit below, or choose a fresh sibling directory under `$HOME/quadrant-builds`.

Verify the pinned release commit and `build.sh` checksum **before** running `build.sh`:

```bash
git rev-parse HEAD
node -e '
const fs = require("node:fs"), c = require("node:crypto");
console.log(c.createHash("sha256").update(fs.readFileSync("build.sh")).digest("hex"));
'
```

- **Pinned release commit (`v0.1.0`):** `539f40ad2de35961021ffa3f2fab9d06a7e140f6`
- **`build.sh` SHA-256:** `179a757b4d5134c753c11743a2ff2e257d50151ea389e2d2290701515eeb7ffb`

Inspect `build.sh` and `quadrant-sidebar.patch`. **Stop immediately** if either hash differs.

## Step 4: Run `build.sh` and verify output

```bash
TMPDIR="$HOME/quadrant-builds" bash build.sh
```

If the user has a clean local upstream checkout at `v0.1.18` (`54edf6af83e72fefa86c2977afdd762b9075101c`), pass it as the single argument (`TMPDIR` must be outside that checkout, with no local edits or untracked files):

```bash
TMPDIR="$HOME/quadrant-builds" bash build.sh /path/to/clean-upstream
```

Confirm exit code `0` and every check inside `build.sh`:

1. **Patch SHA-256:** `5198f01acb68a47bb0bfa9b7a4733345abc10827f039cae8e1af681708f2db81`
2. **Upstream commit:** `54edf6af83e72fefa86c2977afdd762b9075101c` (`v0.1.18`)
3. **Patched Git tree:** `37fca78c4c258cfcb9418e5a2575690e228834cd`
4. **Dependencies:** `pnpm --filter . --filter '@t3tools/web...' install --frozen-lockfile --ignore-scripts`
5. **Unit tests:** all **4 targeted test files** pass (`Sidebar.logic.test.ts`, `priorityVisibility.test.ts`, `CommandPalette.logic.test.ts`, `contextMenuFallback.test.ts`)
6. **Build artifact:** `dist/index.html` exists and is non-empty (`[[ -s dist/index.html ]]`), and the script prints `Frontend directory: <path>/dist` and `Entry point: <path>/dist/index.html`.

If any step fails, **stop immediately** and report the exact error.

## Step 5: Hand off for manual enablement

Return the printed **`Frontend directory`** (`.../dist`), confirm `dist/index.html` is non-empty, remind the user to keep that build folder in place and under their control, and instruct them to complete these **3 steps manually**:

1. Open **View → Use Custom Frontend…** in T3 Code desktop.
2. Click **Browse…** and select the printed `dist` directory (containing `index.html`).
3. Confirm trust in the code, then click **Trust and Use**.

Then click **Group by priority** beside the sidebar search box and right-click a thread to choose **Set priority**.

## Switch back

1. Open **View → Restore Bundled Frontend** in T3 Code desktop.
2. Saved layouts (`localStorage`) and `priority:*` thread tags stay in place.
3. To clear a thread's priority before switching back, right-click it and choose **Set priority → Clear priority**.
4. Check version compatibility before upgrading T3 Code desktop past **v0.1.18**.
