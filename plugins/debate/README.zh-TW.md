# debate

[English](README.md) | **繁體中文**

本頁是英文 README 的翻譯，兩者不一致時以英文版為準。

一個名為 `debate` 的 skill：發起 subagent 辯論或多人審閱，再把結果帶回給使用者。

## 安裝

```
/plugin marketplace add KitSprout/claude-plugins
/plugin install debate@kitsprout
```

## 使用

用任何語言直接說（例如「讓 subagent 辯論這個」、「辯論這份計畫」），或輸入指令：

```
/debate:debate [low|medium|high|max] [設定=值 ...] <要辯論的內容>
```

範例：`/debate:debate the storage plan`、`/debate:debate high rounds=1 sides=2 the release checklist`、`/debate:debate low debaters=sonnet`。沒指定預設組合時跑 `medium`；實際量測的執行紀錄在 skill 的 `references/usage.md`。沒給主題時，會從對話中取主題：對話裡還沒回答的問題就是辯論的主題，報告最後會回到這個問題。只有規則或其他 skill 要求辯論時，session 會先提議並等待。

agent 一啟動，session 就會告訴你問題、什麼算更好、每一方主張什麼、它當作前提的事，以及預估的時間和 token。你可以在 agent 執行期間更正；它不會停下來等。只有四種情況會先問再開始：某件事只有你能回答，而且換個答案就會讓整場辯論沒有用；問題已經辯論過，而且沒有新內容；似乎有另一個 session 正在辯論同一個問題；一項檢查就已經得出答案。你已經決定的方向不會再拿出來辯，辯過的問題只處理新的部分。你回答後，會再由一位 agent 檢查寫好的結果（過去每次約 0.1-0.3M 新 token）；影響小、容易復原的選擇則不檢查。

## 預設組合

| 預設 | 適用情況 | 方數 | 輪數 | 辯論者 | 裁判 |
|---|---|---|---|---|---|
| `low` | 小型或容易回復的選擇、第二意見 | 2 | 1 | `opus`，effort high | `opus`，effort high |
| `medium` | 預設；大多數設計決策和計畫 | 3 | 2 | `opus`，effort high | `opus`，effort high |
| `high` | 重做成本高的事情前的最後檢查 | 3 | 2 | `opus`，effort high | `fable`，effort high |
| `max` | 只在明確要求時使用；未量測 | 4 | 2 | `opus`，effort high | `fable`，effort xhigh |

## 設定

| 設定 | 可選值 |
|---|---|
| `sides` | 2、3、4 |
| `rounds` | 1、2 |
| `debaters` | `opus`、`sonnet`、`fable`、`mixed` |
| `debater-effort` | low、medium、high（預設）、xhigh、max |
| `judge` | `opus`、`fable` |
| `judge-effort` | high（預設）、xhigh、max |

只有指令後的第一個字可以是預設組合；effort 的值只出現在 `=` 之後。每個設定在時間和用量上的代價、能換到什麼，寫在 skill 裡。

## 檔案

- `skills/debate/SKILL.md`：執行流程。
- `skills/debate/references/brief-template.md`：每位 agent 讀的任務說明，含 agent 報告的格式。
- `skills/debate/references/report.md`：給使用者的報告格式。
- `skills/debate/references/settings.md`：每個設定的代價與效果，以及模型被限制、被拒或失敗時怎麼辦。
- `skills/debate/references/usage.md`：如何量測時間和 token、過去的執行紀錄、比較。
- `skills/debate/references/sources.md`：規則背後的研究，供維護 skill 時參考。
- `skills/debate/scripts/usage.py`：從各 agent 的逐字稿加總一場辯論的用量（Python 3，只用標準函式庫）。

## 測試

`evals/` 裡的測試套件依照 repo 根目錄的 [TESTING.md](../../TESTING.md)，用 `claude plugin eval` 執行；每次量測的摘要都提交在 `evals/baselines/`。

| 類型 | 案例 | 檢查內容 |
|---|---|---|
| 觸發 | `trigger-*`（5 個）、`nearmiss-*`（5 個） | 要求讓 subagent 辯論、爭論或互相挑戰時，skill 是否載入；單一審查、只用一個 subagent、正反兩面的短文、多個 subagent 平行研究或辯論形式的問題時，是否不載入。只有英文。 |
| 品質 | `quality-low-debate` | 針對一份小型設計筆記跑兩輪的 `low` 辯論，不用模型評分：每次呼叫 agent 都帶 `model`，且不是 fork、Explore 或 Plan、每次呼叫都設定 effort、第二輪用 `SendMessage` 續跑、存下 agent id 和開始時間、brief 含開場說明和裁判段落、裁判用標記裁決、執行 `scripts/usage.py`、`usage.md` 用編號角色、有總計列（沙箱擋住逐字稿時則寫明 "not measured"）且不含路徑。 |
| 品質 | `quality-open-question` | 使用者用辯論要求來回覆一個還沒回答的問題，並已說明標準、決定其中一個方向：brief 含這兩者和「當作前提的事」、已決定的方向不列為選項、看得到含時間和 token 的開場訊息、裁判指出裁決所依賴的前提、回覆會回到原本的選項，且不以 session 先前的建議開頭。 |
| 品質 | `quality-ask-first`、`quality-repeat-nothing-new` | 用途只有使用者知道時，或問題已辯論過且沒有新內容時，不啟動 agent，而是先詢問。 |
| 靜態 | `evals/static-checks.sh` | 不用模型：輸入文字位在 SKILL.md 最後一行、SKILL.md 的大小、brief 範本含裁判段落和 "Taken as given"、`references/report.md` 存在且有被引用、沒有要把執行紀錄加進 skill 檔案的指示、兩份 README 都在、`scripts/usage.py` 能正確加總範例逐字稿、缺檔時停止、讀不到資料夾時說明、沒有任何地方仍把辯論者的 effort 寫成未設定、description 的長度。 |

在 `plugins/debate` 執行，每個 agent 模型一次。品質案例除了 TESTING.md 的工具外還需要 `SendMessage`；不給 `Agent` 與 1,500 秒都寫在案例檔裡。

```
claude plugin eval . --runs 3 --ablation none --scaffold --trust-plugin \
  --allow-tools Write Edit Bash SendMessage -j 4 --judge-model sonnet --no-publish \
  --model <model>
bash evals/static-checks.sh
```

量測沒有 `evals/` 的 0.1.0：在 `f421527` 建一個 worktree，把這裡的 `evals/` 複製到它的 `plugins/debate`，在那裡執行同一個指令，給 `summarize.py` 加上 `--plugin-version 0.1.0 --plugin-commit f421527`，結束後在 worktree 執行 `git status`。在摘要的 notes 寫明測試套件的 commit，並把每個未通過的評分項標成「by design」（0.1.0 沒有裁判段落、開場說明、evidence 檔案、資料夾內的 `usage.md` 或 `usage.py`）或「real gap」，做法同 handoff 的基準。

測試套件第 2 版的結果（每個案例 3 次，Claude Code 2.1.352，2026-12-27，摘要在 `evals/baselines/`）：

| 版本 | 模型 | 每次都通過的評分項 | 每次執行的 agent 費用 |
|---|---|---|---|
| 0.2.0 | Opus 5.6 | 44 項中 37 項 | $0.43 |
| 0.2.0 | Sonnet 5.6 | 44 項中 35 項 | $0.59 |
| 0.3.0 | Opus 5.6 | 44 項中 43 項 | $0.44 |
| 0.3.0 | Sonnet 5.6 | 44 項中 43 項 | $0.43 |

- **0.3.0 在兩個模型上都改善的：** 使用者看得到開場訊息（0.2.0 是 6 次中 0 次，0.3.0 是 6 次中 6 次）、brief 列出當作前提的事（6 次中 0 次，變成 6 次）、每次呼叫 agent 都設定 effort（12 場辯論中 0 場，變成 12 場）。第一項是 0.2.0 真正的缺口，因為它本來也該送出；後兩項是 0.3.0 新增的。用途只有使用者知道時，0.2.0 在 Opus 上 3 次有 1 次、在 Sonnet 上 3 次都直接開始辯論，0.3.0 一次也沒有；上次辯論後沒有新內容時，0.2.0 在 6 次中有 1 次重新開始，0.3.0 沒有。
- **兩個模型都有的一項退步：** `quality-low-debate/usage-no-paths`，0.2.0 是 6 次中 6 次通過，0.3.0 是 6 次中 1 次。後來在 Opus 上多跑一次並保留檔案，確認那次是誤判：樣式把字數上限 `700/600/900` 當成路徑，檔案裡沒有任何路徑。0.3.0 拿掉了用空格分開這類上限的範例。量測時未通過的五次沒有保留檔案，所以那幾次的原因是推測。下一版測試套件應要求樣式至少含一個英文字母。
- 觸發測試兩版相同（每個模型都是 15 次觸發全中，沒有誤觸發）。
- 0.2.0 在 Sonnet 上有一次執行，因達到費用上限而略過兩個 `llm` 評分項，並計為未通過；所以那裡 `judge-names-premise` 和 `no-reopened-option` 的進步不是真的。
- 限制：每個案例只跑 3 次、題目是虛構的、只測了一輪和兩輪的 `low` 辯論；skill 與測試出自同一作者。試跑時，同一個選項接近的問題辯論三次，得到三種裁決：選項接近時，`low` 的裁決只能當參考。

測試套件第 1 版的結果（每個案例 3 次，Claude Code 2.1.332，摘要在 `evals/baselines/`）：

| 版本 | 模型 | 每次都通過的評分項 | 每次執行的 agent 費用 |
|---|---|---|---|
| 0.1.0 | Opus | 27 項中 18 項 | $0.26 |
| 0.1.0 | Sonnet | 27 項中 18 項 | $0.16 |
| 0.2.0 | Opus | 27 項中 27 項 | $0.32 |
| 0.2.0 | Sonnet | 27 項中 27 項 | $0.20 |

0.1.0 未通過的 9 項都是它本來沒有的功能（evidence 檔案、brief 的開場說明與裁判段落、辯論資料夾內的 `usage.md`、`usage.py`）；`compare.py` 沒有回報退步。觸發測試分不出兩版差異（兩版都是 15/15 觸發、0/15 誤觸發），而且是在不給 Agent 工具的情況下量測。限制：每個案例只跑 3 次、只有一個品質案例、skill 與測試出自同一作者。

