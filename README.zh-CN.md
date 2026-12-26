# Quadrant Sidebar

[English](README.md) · [构建与安装](#构建与安装) · [恢复内置前端](#恢复内置前端)

**一个窗口看全部会话，另一个窗口只看上线清单。** 把不同项目的会话按重要性和紧急程度分成四组，再为每个窗口单独选择要显示的分区。

Quadrant Sidebar **v0.1.0** 是适用于 T3 Code 桌面版 **v0.1.18** 的第三方自定义前端补丁。本项目独立开发，与 T3 Tools, Inc. 无关联，也未获其背书或维护。

![窗口 A 展示四个象限中的 7 条会话，窗口 B 只展示上线清单中支付和移动端的 4 条会话。](docs/windows.png)

## 构建与安装

需要 Bash、Git、`mktemp`、Node.js（上游指定 **26.15.1**）和 **pnpm 12.26.0**。运行前请先检查[构建脚本](build.sh)和[补丁](quadrant-sidebar.patch)。下载上游源码和本机未缓存的依赖需要联网。

```bash
git clone --branch v0.1.0 --depth 1 https://github.com/qqz717/quadrant-sidebar.git
cd quadrant-sidebar
mkdir -p "$HOME/quadrant-builds"
TMPDIR="$HOME/quadrant-builds" bash build.sh
```

桌面应用每次启动都会重新加载前端目录。系统可能清理默认临时目录，因此示例把 `TMPDIR` 指向可长期保留的位置。脚本每次都会新建子目录，校验上游提交和打补丁后的源码，运行相关测试，构建成功后打印 **Frontend directory**。脚本不会自动更改桌面设置。

如果本机已有 [v0.1.18 对应提交](https://github.com/pingdotgg/t3code/commit/54edf6af83e72fefa86c2977afdd762b9075101c)的干净上游仓库，可把最后一行替换为下面的命令。脚本会将仓库克隆到构建目录。若源仓库存在本地改动或未跟踪文件，脚本会停止。

```bash
TMPDIR="$HOME/quadrant-builds" bash build.sh /path/to/clean-upstream
```

> **权限提醒**　自定义前端及其后续更改都能访问已连接的环境，并以你的权限运行命令。请确保只有你信任的人能修改构建目录。

1. 在桌面应用中打开 **View → Use Custom Frontend…**。
2. 点击 **Browse…**，选择脚本打印的 **Frontend directory**，也就是包含 `index.html` 的 `dist` 文件夹。确认信任源码后再点 **Trust and Use**。
3. 点击侧栏搜索框旁的 **Group by priority**，右键单击会话，选择 **Set priority**。未设置优先级的会话归入 **Other (unset)**。

## 用两个窗口试试

| 建立上线清单 | 只看一个分区 |
| --- | --- |
| 在象限下点击 **+ → New section** 创建上线清单，再在清单内点击 **+ → New subsection**，分别添加支付和移动端两个子分区。 | 在第二个窗口打开 **Filter**，把鼠标移到上线清单上，点击 **Only**。也可以逐项勾选，或点击 **Show all** 恢复全部分区。 |
| ![上线清单的加号菜单可新建会话、项目和子分区。](docs/sections.png) | ![隐藏移动端后，支付分区仍可见。父级复选框里的横线表示只显示部分内容。](docs/filter.png) |

截图使用真实侧栏组件和紧凑的会话行布局。项目和会话均为虚构示例，窗口标题和对比说明是图注。

## 数据保存在哪里

- **当前窗口**的分区筛选保存在 `sessionStorage`，刷新窗口后仍然有效。隐藏分区会保留其中的会话。
- **当前客户端**将优先级视图开关、分区名、顺序和折叠状态保存在 `localStorage`。使用同一本地存储的窗口共享布局。
- **已连接的环境**保存会话上的 `priority:*` 标签。设置或清除优先级会调用 `thread.tag.set`，需要 `orchestration:operate` 权限。能访问同一会话的其他客户端也能看到这些标签。

## 恢复内置前端

选择 **View → Restore Bundled Frontend** 即可切回内置界面。已保存的布局和会话标签会保留。若要移除某条会话的优先级，请在切回前使用 **Set priority → Clear priority**。升级桌面应用前，请先核对补丁与新版本是否兼容。

[上游原提案 · Ideas #56062](https://github.com/pingdotgg/t3code/discussions/56062) · [补丁对应源码分支](https://github.com/qqz717/t3code/tree/priority-sidebar-v0.1.18) · [自定义前端指南](https://t3.codes/docs/custom-frontends)

本项目采用 [MIT 许可](LICENSE)，保留 T3 Tools, Inc. 原始版权声明。许可适用于源码，不授予[上游商标或品牌](https://github.com/pingdotgg/t3code/blob/v0.1.18/TRADEMARK.md)使用权。
