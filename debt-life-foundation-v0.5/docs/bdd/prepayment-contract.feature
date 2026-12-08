Feature: 提前還款與契約變更（待評審）
  @PRE-001
  Scenario: 模擬不改帳本
    Given 一筆本金 200000 的債務
    When 模擬提前還本 50000
    Then 真實本金仍為 200000 且無實際付款
  @PRE-002
  Scenario: 確認縮短期數
    Given 12 期未來未付義務及歷史付款
    When 確認新契約剩餘 8 期
    Then 日曆僅顯示 8 期新義務且歷史保留
  @PRE-003
  Scenario: 預繳不重扣
    Given 未來兩期各 10000 且契約允許預繳
    When 實付 20000 並確認分配至兩期
    Then 現金僅減少 20000 且兩期到期不再扣款
    And 不自行縮短契約到期日
  @PRE-004
  Scenario: 同一債務協商
    Given 債務有契約 V1 及歷史付款
    When 確認同一債務的新契約 V2
    Then 保留債務 ID 與 V1 及歷史付款且不生成虛構付款
  @PRE-005
  Scenario: 整合不足額
    Given 舊債 A 本金 100000 與舊債 B 本金 50000 且無費用
    When 新貸款直接代償 A 100000 與 B 20000
    Then B 剩餘本金 30000 且 A 待確認結清
    And 新債本金 120000 且可用現金不增加
  @PRE-006
  Scenario: 原子更新失敗
    Given 原契約與還款計畫
    When 新契約更新過程發生儲存失敗
    Then 原契約與計畫及付款和同步佇列均不變
  @PRE-007
  Scenario: 舊欠款保留
    Given 舊期未繳 3000 且新契約未涵蓋該欠款
    When 更新未來還款計畫
    Then 原欠款識別與 3000 餘額保留且不重複建立
