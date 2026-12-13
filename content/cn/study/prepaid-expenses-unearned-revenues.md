---
title: "财务会计中的预付费用与预收收入（Prepaid Expenses & Unearned Revenues）"
slug: prepaid-expenses-unearned-revenues
date: 2026-12-13
author: 刘亚林
categories: ["经济学"]
---

在权责发生制（Accrual Basis Accounting）下，现金的收付与收入、费用的确认并不一定发生在同一会计期间。预付费用与预收收入均属于递延项目（Deferrals），即现金收付先于费用或收入的确认。因此，企业需要在会计期末进行调整分录（Adjusting Entries）。

## 1. 预付费用（Prepaid Expenses）

预付费用是指企业已经支付款项，但尚未完全获得或消耗相应经济利益的支出。虽然名称中包含 Expenses，但尚未消耗的部分实际上属于资产（Assets）。

预付费用所对应的经济利益可以通过两种方式逐渐消耗：

| 消耗方式 | 英文 | 例子 |
|---|---|---|
| 随时间推移 | With the passage of time | 预付租金、预付保险费 |
| 随实际使用 | Through use | 办公用品、消耗性材料 |

期末调整分录具有两个目的：

- 确认本会计期间已经消耗的部分为费用（Expenses）。
- 将尚未消耗的成本（Unexpired Costs）继续保留在资产账户中。

### 案例：预付租金

假设一家企业于1月1日支付全年租金 12,000 美元，租赁服务在一年内均匀消耗。

**1月1日：支付租金**

| Account | Debit | Credit |
|---|---:|---:|
| Prepaid Rent | 12,000 | |
| Cash | | 12,000 |

此时只是将现金转化为预付租金，资产总额不变，也没有确认费用。

**1月31日：调整分录**

经过一个月，企业已消耗价值 1,000 美元的租赁服务。

| Account | Debit | Credit |
|---|---:|---:|
| Rent Expense | 1,000 | |
| Prepaid Rent | | 1,000 |

调整后，当期租金费用为 1,000 美元，预付租金资产余额为 11,000 美元。

### 不进行调整的影响

| 会计项目 | 影响 | 原因 |
|---|---|---|
| Assets（资产） | Overstated（高估） | 已消耗部分仍被记录为资产 |
| Expenses（费用） | Understated（低估） | 未确认当期费用 |
| Net Income（净利润） | Overstated（高估） | 费用被低估 |
| Equity（所有者权益） | Overstated（高估） | 净利润被高估 |

## 2. 预收收入（Unearned Revenues）

预收收入是指企业已经收到客户支付的款项，但尚未提供相应的商品或服务。例如，健身房提前收取会员费、航空公司提前收取机票费用、房东提前收取租金。

虽然名称中包含 Revenues，但在尚未履行相应义务时，预收收入属于负债（Liabilities）。负债并不一定意味着未来需要偿还现金，也可能意味着企业需要提供商品或服务。

期末调整分录具有两个目的：

- 确认已经赚取的收入（Revenue that has been earned）。
- 将尚未履行的义务继续保留在负债账户中（Liability that remains）。

这体现了收入确认原则（Revenue Recognition Principle）：企业在履行相应义务时确认收入，而不是单纯在收到现金时确认收入。

### 案例：预收会员费

假设一家健身房于1月1日收到全年会员费 1,200 美元，并在一年内均匀提供服务。

**1月1日：收到款项**

| Account | Debit | Credit |
|---|---:|---:|
| Cash | 1,200 | |
| Unearned Revenue | | 1,200 |

资产和负债同时增加 1,200 美元，所有者权益不变。

**1月31日：调整分录**

经过一个月，健身房已经提供价值 100 美元的服务。

| Account | Debit | Credit |
|---|---:|---:|
| Unearned Revenue | 100 | |
| Service Revenue | | 100 |

调整后，当期服务收入为 100 美元，预收收入负债余额为 1,100 美元。

### 不进行调整的影响

| 会计项目 | 影响 | 原因 |
|---|---|---|
| Liabilities（负债） | Overstated（高估） | 已履行的义务仍被记录为负债 |
| Revenues（收入） | Understated（低估） | 未确认已经赚取的收入 |
| Net Income（净利润） | Understated（低估） | 收入被低估 |
| Equity（所有者权益） | Understated（低估） | 净利润被低估 |

## 3. 预付费用与预收收入的比较

| 比较项目 | Prepaid Expenses | Unearned Revenues |
|---|---|---|
| 中文名称 | 预付费用 | 预收收入 |
| 现金收付 | 提前支付现金 | 提前收到现金 |
| 初始账户性质 | 资产 | 负债 |
| 调整分录借方（Debit） | Expense | Unearned Revenue |
| 调整分录贷方（Credit） | Prepaid Asset | Revenue |
| 调整的本质 | 资产减少并确认费用 | 负债减少并确认收入 |
| 调整对净利润的影响 | 减少 | 增加 |
| 未调整时资产或负债 | 资产高估 | 负债高估 |
| 未调整时净利润及权益 | 高估 | 低估 |

净利润与收入、费用之间的基本关系为：

$$
\text{Net Income}=\text{Revenue}-\text{Expenses}
$$

在其他条件不变的情况下，费用低估会导致净利润及所有者权益高估；收入低估则会导致净利润及所有者权益低估。上述高估或低估均相对于正确调整后的会计金额而言。

**核心区别：预付费用是先支付现金，后确认费用；预收收入是先收到现金，后确认收入。** 两者的期末调整均不涉及现金账户，而是为了准确划分本期与未来期间的收入、费用及相应的资产、负债。

*学习资料：财务会计课程 Chapter 3，第18、27页。*
