# 杀戮尖塔 2 — 免 Steam 登录便携版（9 MOD · EXE 直接启动）

游戏版本：v0.115.0（public-beta，2026-12-10）
离线包大小：1,600,459,765 字节，合并后的 ZIP SHA-256：
`22dd734f6de3b0ef3368068ef5d3b16c7619c6002ef1a61b79e196ca76a7c249`

## 下载与合并

1. 下载本仓库全部 16 个分卷：`SlayTheSpire2-Portable.zip.001` 到 `.016`，放在同一文件夹。
   前 15 卷每卷 100 MiB，最后一卷 27,595,765 字节。
2. 双击本仓库的 `合并分卷.cmd`，得到 `SlayTheSpire2-Portable.zip`（此脚本只负责拼合下载分卷）。
3. 解压 ZIP，进入 `SlayTheSpire2-Portable` 文件夹，**双击 `SlayTheSpire2.exe` 直接启动**。

不需要 `离线启动.cmd`，新版已移除原先的两个离线启动 CMD。

也可以在命令行手动合并：
`copy /b SlayTheSpire2-Portable.zip.001+SlayTheSpire2-Portable.zip.002+...+SlayTheSpire2-Portable.zip.016 SlayTheSpire2-Portable.zip`

## EXE 默认离线启动是怎么做的

- 根目录的 `SlayTheSpire2.exe` 已换成 7.5 KB 的无控制台启动器；原版游戏本体改名为 `SlayTheSpire2.real.exe`。
- 双击 `SlayTheSpire2.exe` 后，启动器用 `--main-pack` 指定原版 `SlayTheSpire2.pck`，并传入游戏自带的 `--force-steam off`。
- 启动器只在子进程内把 `APPDATA` / `LOCALAPPDATA` 指向 `PortableData`，所以存档跟着文件夹走。
- 没有修改原版游戏本体的二进制；不要改名或删除 `SlayTheSpire2.real.exe`、`SlayTheSpire2.pck`、`data_sts2_windows_x86_64` 或 `PortableData`。直接运行 `.real.exe` 不会进入离线模式。

## 这个包是什么

- 只安装以下 **9 个当初在 Steam 本地启用的创意工坊 MOD**：
  - `sts2_lan_coop` — STS2 LAN Co-op / 局域网联机
  - `WhoCarried` — Who Carried? 2.0
  - `STS2-ShowPlayerHandCards` — 显示队友手牌
  - `JmcModLib`
  - `TeamHandView` — 联机时查看队友手牌
  - `RandomForeseer` — 随机数预测
  - `STS2-RitsuLib` — RitsuLib
  - `BaseLib`
  - `intentgraph2` — 意图状态机
- 未启用的创意工坊项目和原来的本地 MOD 均未放入。
- MOD 存档位已重置为新档；旧 32 MOD 存档依赖已停用的 SparringPartnerMod，不能在这 9 个 MOD 下直接载入。
- Steam 联机、创意工坊更新、云存档和排行榜不可用；局域网功能未做联机验证。

完整操作说明见 `使用说明.txt`。原游戏版权归 Mega Crit 所有，仅供个人离线备份与游玩。
