Feature: 債務建檔與編輯（待評審）
  Scenario: DEBT-004 快速與完整模式計算一致
    Given 兩種模式輸入相同有效契約資料
    When 產生還款計畫
    Then 計算結果一致
    And 切換模式保留債務識別碼及資料

  Scenario: DEBT-005 缺少必要利率
    Given 本息攤還債務未提供利率
    When 使用者嘗試完成快速建檔
    Then 提示缺少必要資訊
    And 不得假定零利率

  Scenario: DEBT-006 取消金融變更
    Given 每月應繳為 6000 元
    When 使用者預覽改為 4500 元後取消
    Then 原債務及日曆不變

  Scenario: DEBT-007 確認未來契約變更
    Given 每月應繳為 6000 元且存在歷史付款
    When 使用者確認自下期改為 4500 元
    Then 適用的未付日曆事件更新
    And 歷史付款保留
    And 舊模擬標記需重新試算

  Scenario: PAY-004 非現金本金修正
    Given 剩餘本金為 100000 元且現金為 50000 元
    When 使用者確認本金輸入錯誤並校正為 80000 元
    Then 剩餘本金為 80000 元
    And 現金仍為 50000 元
    And 保存本金調整紀錄

  Scenario: PAY-005 實際提前還本金
    Given 剩餘本金為 100000 元且現金為 50000 元
    When 使用者確認實際支付本金 20000 元且無額外費用
    Then 剩餘本金為 80000 元
    And 現金為 30000 元
    And 保存付款紀錄
