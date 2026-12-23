NoHackMC 每日自動備份說明（2026-12-19 更新）
================================================

每日香港時間 00:00 自動備份成個世界去 Google Drive 資料夾
「Minecraft world backup」
https://drive.google.com/drive/folders/1hRvBU1F5PLh0ZWD8F30NJqSjDW8ehsZK
只保留最新 3 份，舊嘅自動刪除。

組成（全部喺 Drive「Minecraft mods / NoHackMcMods Server Side」）：
- simplebackups-fabric-26.3.2.jar（備份本體）
- nohack-backup-scheduler-26.3-1.0.1.jar（每日 00:00 觸發，server-only）
  1.0.1 起：server 停機錯過 00:00，12 小時內重開會自動補做一次，唔會重複。
- Chunky-Fabric-1.5.116.jar（預先生成地圖）
- spark-1.10.199-fabric.jar（查 lag）

安裝／更新做法（唔好再用舊嘅 Sync-NoHackMC-Mods.bat，已刪除——
鏡像同步會刪走本地唔喺 Drive 嘅 jar）：
1. 停 server。
2. 人手將要換嘅 jar 複製去 server 嘅 mods\（刪舊版、放新版）。
3. 設定檔：將 Server Config\simplebackups\common.toml 複製去
   server 嘅 config\simplebackups\common.toml。
   outputPath 已 set 做 "G:/My Drive/Minecraft world backup"，唔使改。
4. 完全重啟 server，log 應該見到
   [NoHackBackup] next backup scheduled at ... 00:00:00 HKT

注意：唔好直接喺 G: Drive 串流資料夾入面行 server／放世界；
世界放本地硬碟，備份先寫去 Drive。

測試：server console 打 /nohackbackup status 睇下次時間，
/nohackbackup now 即刻備份一次，完成後去「Minecraft world backup」
資料夾睇 world\<日期時間>\full.zip。
