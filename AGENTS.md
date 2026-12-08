# Debt Life — AI 開發入口
先讀 docs/BASELINE.md、DECISIONS.md、PROJECT_STATUS.md、OPEN_QUESTIONS.md、BACKLOG.md、TRACEABILITY.md（均位於 docs/）。v0.5 目錄僅供歷史參考；衝突以 v0.6 已確認決策為準。未確認細則不得實作。每次只做一個已核准任務，列出需求、SDD、BDD、測試、程式及 Skills 影響；不適用須說明。先 RED 再 GREEN 再 REFACTOR，保存實際命令及結果；禁止改預期值掩蓋失敗、使用真實財務資料。最多五輪修正後停止回報。金融公式及資安須人工審查。不自動合併 main 或部署。讀取 .agents/skills/spec-review/SKILL.md 及任務對應歷史 Skills（忽略已延後功能）。目前僅允許規格審查，不開始產品實作。

## 問題處理與開發放行（強制）
每次開始先讀 docs/GOVERNANCE.md、docs/IMPLEMENTATION_GATE.md。規格審查依 B01 起始。先查既有決策，不重問已確認事項。技術選型在既有約束內可自行處理並記錄；涉及財務、權益、隱私、使用者行為或規格衝突須提出人工決策，不得猜測。依 OPEN_QUESTIONS.md 模板記錄，按依賴與影響排序，一次詢問一個主要問題；停止受影響任務，其他無依賴的文件工作可繼續。未取得明確人工確認不得關閉問題或把建議當規則。確認後同步更新 DECISIONS、SDD、BDD、測試規劃、TRACEABILITY、BACKLOG、PROJECT_STATUS。未通過 IMPLEMENTATION_GATE 且未取得人工放行前不得建立 Flutter 功能程式。每次交接記錄實際完成、阻塞、下一步及驗證證據。
