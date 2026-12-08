# 草案：方向驗收，尚未執行
Feature: Debt Life v0.6
  @V6-001
  Scenario: 僅知道月付
    Given 使用者只知道每月應繳 5000 元
    When 保存債務
    Then 可記錄月付 5000 元而不要求完整契約
  @V6-002
  Scenario: 校正計算結果
    Given 系統計算月付 5661 元
    When 使用者確認實際月付為 5800 元
    Then 後續月付顯示使用 5800 元
  @V6-003
  Scenario: 到期提醒
    Given 已設定繳款日期
    When 到期
    Then 提醒使用者更新實付而非自動確認付款
  @V6-004
  Scenario: 信用卡建檔
    Given 使用者知道信用卡應繳金額
    When 建檔
    Then 不要求消費明細
  @V6-005
  Scenario: 月度收支
    Given 使用者知道本月支出總額
    When 登記支出
    Then 不要求逐筆明細
  @V6-006
  Scenario: 月度對帳
    Given 預期現金 20000 元
    When 使用者填入實際現金 12500 元
    Then 顯示差額 -7500 元並允許自由填寫原因
  @V6-007
  Scenario: 離線匯出
    Given 沒有網路
    When 要求匯出 PDF
    Then 不允許匯出
  @V6-008
  Scenario: 未取得廣告獎勵
    Given 未完成獎勵式廣告
    When 要求匯出 Excel
    Then 不允許匯出
  @V6-009
  Scenario: 核心操作
    Given 使用者正在登記付款
    Then 不插入全螢幕廣告
  @V6-010
  Scenario: 安全鎖
    Given 使用者已啟用安全鎖
    When 開啟受保護畫面
    Then 必須通過身分驗證
  @V6-011
  Scenario: 匿名離線
    Given 未註冊且沒有網路
    When 使用核心理債功能
    Then 不要求登入
