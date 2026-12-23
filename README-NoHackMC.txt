NoHackMC 模組總覽（2026-12-19 整理）
================================================
Minecraft 26.3 Fabric。Server：NoHackServer（OneDrive\Desktop\NoHackServer）。

資料夾
- NoHackMcMods Server Side：84 jars —— server mods\ 全部放呢度，
  AutoModpack 自動同步俾玩家。
- NoHackMcMods Client Side：14 jars —— 純 client 模組，人手裝入
  client instance：C:\Users\14523\curseforge\minecraft\Instances\NoHackMC (1)\mods
  （Xaero 兩個 jar 同 Server Side 各有一份，係俾人手安裝用，唔係重複錯誤。）
- ResoursePack：10 個資源包 zip（2026-12-19 已清理 3 個重複舊版），放 server resourcepacks\ 同步。
- Server Config：設定檔、datapack 同說明（見下面）。

唔好入 client 嘅 3 個純 server jar（喺 Server Side，client 載入唔到／唔需要）：
- discordbridge-1.3.5.jar
- nohack-backup-scheduler-26.3-1.0.1.jar
- nohack-integrations-26.3-1.0.0.jar

重點自家／改版模組現行版本
- Grand Casino 1.3.76（純相機 POV、派彩板 30 秒、賽場常駐；評分 50 起步、負磅跟班次尺度；入閘全場一齊去＋入閘深度按橫移距離散開＋雙向滑行道，唔再塞成一團）
- Sophisticated Backpacks Fabric 1.6.4
- TaCZ-DynamicWorldEvents 1.0.9-dwe（事件完自動清 boss/miniboss）
- nohack-mobs 1.1.0（新怪，重做模型）
- nohack-anticheat 1.1.8
- Real Ores and Shards 7.9.4
- TechReborn 6.2.2+nohack.1（本體剔除隱身裝置／量子胸甲）
- Xaero Minimap 26.6.3+nohack.1 / WorldMap 1.47.3+nohack.1（洞穴模式＋雷達已剔除）
- DeeperDarker / Aquamirae / Bosses of Mass Destruction +nohack.1（OP 怪削弱版）
- BuildCraft 8.0.34 + Slim 1.0.6；Robot Remade 1.0.5（Client Side）
- TConstruct 2.1.1（單 jar，唔好加 Companion）

Server Config 入面
- simplebackups\common.toml + README-backup.txt：每日 00:00 備份去
  「Minecraft world backup」資料夾，只保留 3 份（詳情睇 README-backup.txt）
- nohackmc-techreborn-uu-nerf-1.1.0.zip：datapack，放 world\datapacks\
- nohackmc-coin-loops-1.0.0.zip：金幣定價 datapack
- aquamirae_unified.json / bosses_of_mass_destruction.json5：削弱版 config
- luckperms-flan-setup.txt：權限／領地設定步驟
- servercore-config.yml、antixray 參考、其他 README

規矩
- 換 jar 必須停 server，刪舊版先放新版，唔好兩版並存。
- 唔好用鏡像同步工具（舊 Sync bat 已刪）：會刪走本地多出嘅 jar。
- 世界備份喺另一個資料夾「Minecraft world backup」，唔喺呢度。
