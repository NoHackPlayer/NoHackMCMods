# NoHackMC Coin Conversion Loop Audit（2026-12-18，離線模擬，未上 Drive／未掂 server PC）

單位：下表金額為 **coins**（100c = 1 coin）。約定：賣價 = 原料成本 +1% 工藝費；機器轉換／lootbox 回收價不應高於投入值。

## 方法
- 由 Drive Server Side 下載 10 個 jar（real-ores 7.9.1、TechReborn patched、BuildCraft+Slim、TConstruct、Farmer's Delight、cobblemon-balanced、Grand Casino 1.3.59、backpack、RebornCore）離線解析。
- ModEconomy bytecode 反編譯模擬：269 個 explicit 價、fallback 規則、12-pass dynamic recipe 定價（ingredient 取 tag 最低價、**忽略 stack count**、explicit/base-raw 不被 dynamic 覆蓋）。
- 掃描 3,666 條可解析配方（已排除現有 UU datapack 停用的 55 條），逐條計 output 賣值 − input 值（含機率產出期望值）；另計 scrapbox（178 條 uniform random）同電腦 lootbox（12 個 case）EV。
- 修復後用同一模擬器重掃驗證（overrides + datapack 停用清單套入）。

## 最嚴重 loops（修復前，按可行性／利潤排序）

| # | Loop | 投入 | 產出賣值 | 利潤 | 倍率 | 備註 |
|---|---|---:|---:|---:|---:|---|
| 1 | **Wear multiplier ×1.45（全域）**：任何可損耗裝備全新賣出 = 基礎價（已含+1%）×1.45。例 iron chestplate 成本 64.6 → 賣 94.7；diamond chestplate 1,292.8 → 1,874.6 | — | — | +46% | ×1.46 | 電腦賣出 + casino sell slot 都中；手工藝即印錢，最高可行性 |
| 2 | **Scrapbox**：EV 18.75／箱，成本 scrap_box 賣價 0.45；recycler 54 件垃圾 ≈67.5 秒／箱 | 0.45 | EV 18.75 | EV +18.3 | ×41.7 | ≈1,000 coins/h／recycler，可並行擴展；最高產出 bauxite/titanium dust 304 |
| 3 | **Industrial lootbox（電腦 case）**：售價 1,500，EV 2,019 | 1,500 | EV 2,019 | EV +519 | ×1.35 | 其餘 case EV/價 0.69–0.89 正常；black_market 售價 0（5 event tokens）EV 508 |
| 4 | Chemical reactor：1 wither rose + 8 skeleton skull → 8 wither skeleton skull | 660 | 9,600 | 8,940 | ×14.55 | 400 ticks；理論 1.6M coins/h，實際受 skull 供應限制 |
| 5 | Assembling machine：16 phantom membrane + 3 end rod → elytra | 81 | 2,800 | 2,719 | ×34.61 | explicit loot 價被機器平價生產 |
| 6 | Chemical reactor：8 gold block + apple → enchanted golden apple | 1,164 | 3,500 | 2,336 | ×3.01 | 同上 |
| 7 | Chemical reactor：iron sword + 4 prismarine shard → trident | ~170 | 250 | 226 | ×10.24 | 同上 |
| 8 | **跨 mod 鈦價差**：TR titanium ingot 動態價 269 vs randomoredrop 606；用 TR 錠造 randomoredrop 鈦甲／compressor 出 plate 606 | 2,154 | 4,896 | 2,742 | ×2.27 | platinum 同模式 |
| 9 | **Raw tungsten 壓縮震盪**：storage block 動態價 6,336（應為 14,400），wall/slab/stairs fallback 14,544/7,272；6 block → 6 wall | 38,016 | 87,264 | 49,248 | ×2.30 | 12-pass dynamic 壓縮循環震盪，絕對金額最大（需大量鎢存貨） |
| 10 | **礦石翻倍**：ancient debris 800 → industrial grinder（mercury）3 netherite scrap 2,429；tungsten/bauxite/iridium ore 同模式 ×2.0–3.0 | 800 | 2,429 | 1,629 | ×3.04 | 礦價 = 1 份產出，機器出 2–3 份 |
| 11 | Alloy smelter：10 gold + 10 scrap → 3 netherite ingot（原版 4+4→1） | 8,242 | 9,989 | 1,747 | ×1.21 | Implosion 用 9 netherite nugget（fallback 1.2／粒）→ ingot ×18.65 |
| 12 | TConstruct 合金（90mb=1 ingot）：queens_slime/hepatizon/knightslime/rose_gold 等產出價 > 投入/2 | — | — | 55–192／次 | ×1.5–2.9 | plate fallback 181.8、battlesign/melting_pan 1,818 flat |
| 13 | Farmer's Delight cutting：熟肉 fallback 0.3 → cuts 3.0 + bone meal；furnace_minecart 0.3 → minecart 40.8 | 0.3 | 3.2 | ~2.9 | ×10.7 | 刀不消耗，可農場化；FD 食材 flat 3.0 vs 原版食物 0.3 |
| 14 | Extractor/sawmill/centrifuge 小 loop：lava_bucket 0.3 → bucket 24.5；planks → 8 saw_dust 9.7；lava cell → tungsten small dust 177.8 | — | — | 小 | ×3–80 | `*_cell` flat 2.5、filled bucket 未計桶價係根源 |

其他已查、無 loop：BuildCraft assembly 全部 ×1.01（count 被 dynamic 忽略只會令產出平，唔會賺）；BC fluid bucket 3.5 < 空桶 24.5；Cobblemon balanced 已停用 305 條配方，contract 估價有 cap 1,500 coins 且精靈被消耗；casino sell slot = ModEconomy 全價（wear/contract 都計，修 wear 即修埋）；UU datapack 1.1.0 已停用礦物配方。

## 修復方案（最少入侵）

**ModEconomy 7.9.1 無任何 config/datapack 定價 override hook**（jar 內只有 recipes/tags/loot/worldgen；`setExternalCents` 係 putIfAbsent、無 caller，改唔到已有價）。所以需要 **patched real-ores jar 或 companion**，三部分：

1. **Code patch（7.9.2）**：
   - `getWearMultiplier` 上限 1.0（全新 = 基礎價 raw+1%，損耗折扣保留）——修 loop #1，價格 override 修唔到。
   - 加 override JSON loader：`config/randomoredrop_price_overrides.json`，喺 `recalculateFromRecipes` 之後 put 入 `DYNAMIC_RECIPE_CENTS` + `EXPLICIT_CENTS`（最高優先級）。
   - Industrial case 唔使加價：overrides 套入後 EV 自動跌返 1,049（×0.70）。
2. **`price-overrides.json`（316 項，cents）**：機器產出 cap 至投入值、手工藝 cap 至投入×1.01、跨 mod parity 拉齊（TR titanium 全鏈 → randomoredrop 價、raw_tungsten block → 14,400、netherite nugget → 369.95、filled bucket = bucket、原版肉食 → 3.0、`*_cell` 統一 1.45、礦價升至最高產出值上限 ×2.05）。
3. **`coin-loops-datapack-src/`（116 條 barrier 停用配方）**：explicit loot 機器配方（elytra、enchanted apple、wither skull、trident、alloy netherite、fusion iridium ore、shulker shell 平價配方）、scrapbox 產出 >10 coins 嘅 46 條、多產出 centrifuge/electrolyzer/grinder 高倍率配方。清單見 `coin-loops-disabled-recipes.json`。

合法 +1% 工藝利潤全部保留（手工藝 cap = 投入×1.01，explicit 原料+1% 價不動）。

## 模擬驗證（同一模擬器，修復前 → 後）

| 指標 | 修復前 | 修復後 |
|---|---:|---:|
| 掃描配方 | 3,666 | 3,550（116 停用） |
| 正利潤轉換（多數係合法 +1%） | 1,493 | 1,115 |
| 倍率 ≥1.05 且利潤 ≥10 coins | **239** | **4**（最大 34.1 coins，electrolyzer/centrifuge 多產出殘餘） |
| 倍率 >1.03 且利潤 >0.5 coins（不計 scrapbox） | 450 | 38（最大 34.1 coins） |
| Scrapbox EV | 18.75／箱 | **1.39／箱**（132 條，成本 0.45+54 件垃圾） |
| Industrial case EV/價 | 1.35 | **0.70** |
| Wear 全新賣出 | ×1.45 | ×1.00（code patch） |

## 殘餘／待 Cheng 決定
- **礦價上升**：ancient debris、tungsten/bauxite/iridium ore 等賣價升至產出值（最高 ×2.05）——挖礦收入同步上升；唔想通脹就改為停用 grinder 翻倍配方，二選一。
- 殘餘 38 條小 loop（≤34.1 coins／次，多產出機器 byproduct 定價取捨），再 cap 會傷正常產出價，建議接受。
- 離線模擬限制：dynamic 定價對 TR/FD/BC 自訂配方嘅可見性係由 reflection code 推斷，未喺 server 實測；原版配方/tag 用近似（部分投入價 0 嘅 false positive 已剔除）；rarity 假設 COMMON；流體投入（mercury 等）未定價；deep_sea case EV 解析不可靠（~0.37）；Endgame shop／villager trade／computer upgrade 未深查買賣差價。
- 未上 Drive、未掂 server PC；部署 = patched jar + overrides JSON + datapack 三件一齊上，full restart，之後 in-game 抽查 wear 賣價、scrapbox、industrial case。
