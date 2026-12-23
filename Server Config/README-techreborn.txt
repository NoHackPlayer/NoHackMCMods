NoHackMC TechReborn P1-6（2026-12-18）
====================================

UU-matter 整礦停用 datapack
檔案：nohackmc-techreborn-uu-nerf-1.0.0.zip（Minecraft 26.3，data pack format 121）
安裝（server 端，唔使玩家下載，唔入 AutoModpack）：
1. 將 zip 原封不動放入 server 世界資料夾嘅 datapacks/（即 <world>/datapacks/，唔好解壓）
2. 重啟 server（或喺 console 行 /reload；重啟最穩陣）
3. Console 行：datapack list enabled
應見到 [file/nohackmc-techreborn-uu-nerf-1.0.0.zip (world)]
驗證（JEI）：搜尋 diamond ore / ancient debris / iridium ore，UU-matter 合成配方已消失
（配方被覆寫成 barrier→barrier，同 real-ores 封 chunk loader/quarry 同一手法；JEI 可能顯示一條 barrier 配方，屬正常）
停用咗乜（共 53 條）：UU 整全部礦石 43 條（鑽石/綠寶石/遠古殘骸/金/鐵/銅/煤/青金/紅石/下界金/石英
+ TechReborn 全部礦連深板岩版）、raw 原礦 5 條（銅/鉛/錫/鎢/鈾）、貴金屬粉塵 4 條
（鋁/鉻/鉑/鈦 dust）、netherite nugget 1 條。
保留：UU 整建材/植物/食物類等低價值配方（木、樹苗、玻璃、黑曜石、末影珍珠、TNT 等）照常；
fluid replicator 照常；matter fabricator 照常生產 UU。
還原：刪走 zip 再 /reload 或重啟即可，唔影響世界存檔。
注意：已整出嚟嘅礦唔會消失，只係唔可以再用 UU 整新嘅。

Cloaking device / 量子套飛行 — 保護區禁用（現實講明）
TechReborn config（config/techreborn/items.cfg）實查：
- quantumSuitEnableFlight: 1b ← 有開關，但係全服一刀切，關咗邊度都飛唔到。
決策係保留終局飛行，所以唔好改，維持 1b。
- Cloaking device（techreborn:cloaking_device）冇 enable/disable 開關，
只有 cloakingDeviceCharge（容量）同 clockingDeviceEnergyUsage（耗電，config 入面串錯字 clocking）。
改到極端值等於全服廢咗佢，同「保留合成」決策矛盾，唔好改。
- 即係：TechReborn 本身冇「某區域禁用」功能。保護區執法靠 Flan + 規則 + anticheat 記錄。
Flan admin claim（spawn / casino / 跑道）建議設定：
- claim 類型：admin claim（/flan setAdminClaim true）
- 關閉：PvP、破壞方塊、放置方塊、開箱/容器、爆炸傷害（TNT/苦力怕）
- 開啟：行走、互動 casino 方塊/按鈕（落注要實測唔受影響）
- Flan 冇「禁隱身/禁飛行」flag，呢兩樣靠下面玩家規則；違規靠 anticheat 飛行記錄同管理員巡查，
罰則建議：第一次警告+沒收當次收益，再犯封禁入保護區/回收裝備（Cheng 定）。
玩家規則（貼 spawn/casino 告示）：
繁：保護區（出生點／賭場／跑道）禁止使用隱身裝置及量子套飛行，違者沒收收益，屢犯封禁。
簡：保护区（出生点／赌场／跑道）禁止使用隐身装置及量子套飞行，违者没收收益，屡犯封禁。
EN: No cloaking devices or quantum-suit flight in protected areas (spawn/casino/track).
Violations forfeit winnings; repeat offenders will be banned.

工業研磨倍增定價建議（唔改機器，改價）
實查配方：鑽石礦+水銀 → 2 鑽石+3 鑽石小粉塵；+水 → 1 鑽石+6 小粉塵+1 煤粉。
綠寶石礦同理；遠古殘骸+水銀 → 3 獄髓碎片+3 金粒。
小粉塵 4 粒 ≈ 1 粉塵 ≈ 1 寶石價值計，鑽石礦最高產出 ≈ 2.75 粒鑽石。
定價原則（防套利）：系統「賣出」礦石價 ≥ 最高產出總售價 × 0.9，
即鑽石礦賣價至少約 2.5× 鑽石回收價；或者礦石唔好入系統商店賣，只准回收。
coin 價喺 real-ores jar 入面（唔係 data-driven，datapack 改唔到），要改價等下次 real-ores 更新一併做，
今次冇改 real-ores 7.9.1。

更新（2026-12-18，Cheng 決定刪除隱身／量子飛行，連配方、物品一齊刪）
====================================================================
取代上面「保護區禁用」安排：兩件物品全服刪除，唔再係區域規則。
刪除物品：
- techreborn:cloaking_device（隱身裝置）
- techreborn:quantum_chestplate（量子胸甲，飛行功能喺胸甲）
保留：量子頭盔／護腿／靴（冇飛行）、量子太陽能板／儲存／坦克（唔關事）。
即係量子套冇咗胸甲，full-suit 加成唔再齊，屬預期結果。

兩個檔一齊裝：
1. nohack-techreborn-trim-26.3-1.0.0.jar → server mods/（AutoModpack 同步 client，
   client 要嚟喺 creative 分頁同 JEI 隱藏兩件物品）。完整重啟。
2. nohackmc-techreborn-uu-nerf-1.1.0.zip → <world>/datapacks/，刪走 1.0.0 zip。
   1.1.0 = 原 UU 53 條 + 隱身／量子胸甲兩條合成配方覆寫成 barrier。
   重啟（或 /reload），console：datapack list enabled 應見 1.1.0。

現有物品點處置（trim mod 自動清，log 有 [NoHackTrim] removed 記錄）：
- 玩家背包（含著緊／副手）、末影箱、開緊嘅容器、游標：每 tick 清走。
  著緊隱身被清即刻現形；著緊量子胸甲被清即刻取消飛行（創造模式除外）。
- 世界掉落物、生物／盔甲架著緊嘅：每秒清走。
- 未開嘅箱／背包模組入面收埋嘅：開箱／拎出嚟嗰刻即清，拎唔到嚟用或賣。
- /give 俾出嚟嘅都一樣，下一 tick 清走。
物品註冊本身冇刪（免存檔損壞），但合唔到、拎唔住、JEI／creative 搵唔到，
等於刪除。還原：刪 trim jar + 換返 datapack 1.0.0 + 重啟（已被清走嘅物品唔會返嚟）。

驗證（2026-12-18 本地）：TechReborn 6.2.2 + trim + datapack 1.1.0 dedicated
server boot Done；預先放隱身／量子胸甲／量子頭盔入世界再加 trim 重開，
隱身（掉落+盔甲架）同量子胸甲被清走，頭盔保留，無 recipe 載入錯誤。
玩家背包清理同 JEI／creative 隱藏未真人實測，入服試：JEI 搜 cloaking／
quantum chestplate 應搵唔到；拎住舊存貨入服應即刻消失。
