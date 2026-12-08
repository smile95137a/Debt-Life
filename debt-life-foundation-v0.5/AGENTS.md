# Debt Life 工程規範
開發前閱讀 docs/BASELINE.md、docs/DECISIONS.md、docs/TRACEABILITY.md。
未核准規格不得實作。每次變更需列需求、規格、BDD、測試、程式及 Skills 影響；不適用須說明。禁止任意修改測試預期值、隱藏失敗、使用真實財務資料。先 Red 再 Green 再 Refactor，保存實際執行證據。最多五輪修正，未通過則停止並回報。金融公式、同步、資安變更須人工審核。不得自動部署或合併。

建檔及編輯任務須閱讀 docs/specifications/debt-entry-edit.md 與 docs/bdd/debt-entry-edit.feature。未核准細則不得實作。
付款、逾期、核對及結清任務須閱讀 docs/specifications/payment-reconciliation.md 與 docs/bdd/payment-reconciliation.feature。

提前還款、預繳、契約變更及整合任務須閱讀 docs/specifications/prepayment-contract.md 與 docs/bdd/prepayment-contract.feature。
