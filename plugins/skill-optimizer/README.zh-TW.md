# skill-optimizer

[English](README.md) | **繁體中文**

本頁是英文 README 的翻譯，兩者不一致時以英文版為準。

一個名為 `skill-optimizer` 的 skill：依最新的官方指南與實測經驗，審查並改進現有的 Claude Code skill。只有在您輸入指令時才會執行。

## 安裝

```
/plugin marketplace add KitSprout/claude-plugins
/plugin install skill-optimizer@kitsprout
```

## 使用

```
/skill-optimizer:skill-optimizer <skill 資料夾路徑> [想改進的地方]
```

範例：`/skill-optimizer:skill-optimizer plugins/debate/skills/debate shorter description`。

這個 skill 設定了 `disable-model-invocation: true`：Claude 不會自行啟動它，它的描述也不佔 skill 清單的空間。

## 它做什麼

1. 讀取目標 skill 的檔案與歷史紀錄，記下已有的決定與量測到的退步。
2. 執行免費的靜態檢查：`claude plugin validate`、名稱與描述規則、檔案大小。
3. 您說已經決定的修改會立即套用，並附上差異與前後大小。
4. 把評估交給一個全新的 subagent：它拿到目標的檔案和規則，而不是 session 的結論；回報問題，每個重要問題至少附兩種做法。
5. 回原始資料查證 subagent 的說法，再把問題、選項與建議交給您，等您選擇後才繼續（若還有項目可選）。對步驟 3 已套用的修改若發現問題，會附上還原的選項。若無法啟動 subagent，會先說明並詢問，才在本 session 中評估，並標註為非獨立評估。
6. 套用您另外選的項目，並附上差異與前後大小。
7. 修改可能影響觸發或行為、或 repo 規則要求時才提議測試；測試前先估算費用，等您同意才執行。
8. 報告改了什麼、前後大小、量測了什麼，以及尚未測試的部分。

評估套件（`evals/`）以確定性的檢查規則驗證各步驟的結果；它不評判問題本身的品質，也不評判回原始資料查證的品質。

## 規則

規則放在 `skills/skill-optimizer/references/`，每條都標註出處：

| 檔案 | 內容 |
|---|---|
| `description.md` | 名稱、frontmatter、描述（先寫使用情境、長度上限不是目標、語氣） |
| `body-and-structure.md` | 是否適合做成 skill、內文、大小、參考檔、壓縮後的行為 |
| `testing.md` | 靜態檢查、觸發與行為測試、實務上遇過的陷阱、費用 |

來源：Anthropic 的 skill 撰寫最佳實務、Claude Code 關於 skills、subagents 與 plugin evals 的文件、Anthropic 的 skill-creator，以及優化 `handoff` 與 `debate` 外掛時的觀察。來源互相矛盾時，檔案會寫明採用哪一條及原因。依 2026-12-02 的 Claude Code 2.1.332 核對。

## 與 skill-creator 的關係

skill-creator 用來建立 skill，並有自己的評估與描述優化流程。兩者不同之處，本外掛依 Claude Code 文件：Claude Code 中描述最多 1,536 字元（只是上限）、允許 Claude Code 的 frontmatter 欄位、任何一次 `Skill` 呼叫都算觸發、規則精簡而不長篇解釋。量測時仍可使用 skill-creator 的腳本；`testing.md` 說明了它的分數有何不同。

## 授權

MIT，請見 [LICENSE](LICENSE)。
