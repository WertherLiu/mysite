---
title: "期中复习题目"
slug: accounting-midterm-review
date: 2026-12-15
author: 刘亚林
categories: ["经济学"]
---

本题根据财务会计复习课件《Review for MIDI》第2页的 Transaction 案例整理。要求根据13笔交易编制 Journal（日记账）、Ledger（分类账）和 Income Statement（利润表）。

## 1. 题目（Transaction Cases）

以下金额单位均为千（Thousands）。

| No. | Transaction（原题交易内容） |
|---:|---|
| 1 | Shareholders invest 3,200 to start a business. |
| 2 | The company borrows 5,100 from the bank for six months. |
| 3 | Purchases PPE for 5,700. |
| 4 | Purchases land for 150. |
| 5 | Purchases raw materials for 2,400, pays 1,600 in cash, and will pay the balance next year. |
| 6 | Produces finished goods valued at 3,600, consuming raw materials costing 2,400 and paying labor costs of 1,200 in cash. |
| 7 | Makes revenue of 4,300 with COGS of 3,100; receives cash of 3,000 and will receive the balance next year. |
| 8 | Pays 150 in cash for next year's purchase of raw materials. |
| 9 | Pays administrative expenses of 150 and selling expenses of 250 in cash. |
| 10 | Pays research and development expenses of 50 in cash. |
| 11 | Pays bank interest of 130 in cash. |
| 12 | Pays income taxes of 100 in cash. |
| 13 | Pays cash dividends of 100. |

原题将第1–2笔归为 Financing Activities，第3–4笔归为 Investing Activities，第5–13笔列在 Operating Activities 下。该分组不等同于正式现金流量表分类；例如现金股利通常可列入筹资活动。

**解题假设：** 公司期初各账户余额为零；第3、4笔假定为现金购买；采用永续盘存制，简化生产成本结转，不单列在产品账户；不考虑题目未给出的折旧、应计利息或其他期末调整。

## 2. Journal（日记账）

| No. | Account Title | Debit | Credit |
|---|---|---:|---:|
| 1 | Cash | 3,200 | |
| | Share Capital | | 3,200 |
| 2 | Cash | 5,100 | |
| | Short-term Notes Payable | | 5,100 |
| 3 | Property, Plant and Equipment (excluding land) | 5,700 | |
| | Cash | | 5,700 |
| 4 | Land | 150 | |
| | Cash | | 150 |
| 5 | Raw Materials Inventory | 2,400 | |
| | Cash | | 1,600 |
| | Accounts Payable | | 800 |
| 6 | Finished Goods Inventory | 3,600 | |
| | Raw Materials Inventory | | 2,400 |
| | Cash | | 1,200 |
| 7(a) | Cash | 3,000 | |
| | Accounts Receivable | 1,300 | |
| | Sales Revenue | | 4,300 |
| 7(b) | Cost of Goods Sold | 3,100 | |
| | Finished Goods Inventory | | 3,100 |
| 8 | Advances to Suppliers (Prepaid Expenses) | 150 | |
| | Cash | | 150 |
| 9 | Administrative Expenses | 150 | |
| | Selling Expenses | 250 | |
| | Cash | | 400 |
| 10 | Research and Development Expenses | 50 | |
| | Cash | | 50 |
| 11 | Interest Expense | 130 | |
| | Cash | | 130 |
| 12 | Income Tax Expense | 100 | |
| | Cash | | 100 |
| 13 | Dividends | 100 | |
| | Cash | | 100 |
| | **Total** | **28,480** | **28,480** |

### 关键交易解析

- **Transaction 6：生产产品。** 原材料成本 2,400 与直接人工成本 1,200 共同构成产成品成本 3,600。人工成本在此计入存货，而不是直接确认为当期费用。为简化分录，省略 Work in Process（在产品）中间账户。
- **Transaction 7：销售商品。** 永续盘存制下须同时记录销售收入和销售成本。即使有 1,300 尚未收到，也应确认全部销售收入 4,300；销售成本 3,100 从产成品存货转入 COGS。
- **Transaction 8：预付采购款。** 150 对应下一年的原材料采购，应确认为预付资产（Advances to Suppliers），不是本期费用。
- **Transaction 13：支付股利。** Dividends 是向股东分配利润，不属于费用，不影响本期净利润。

## 3. Ledger（分类账）

以下为结账前分类账，括号内为交易编号。Dr. 表示借方余额，Cr. 表示贷方余额。

### Assets（资产）

| Account | Debit postings | Credit postings | Ending Balance |
|---|---|---|---:|
| Cash | 3,200 (1); 5,100 (2); 3,000 (7) | 5,700 (3); 150 (4); 1,600 (5); 1,200 (6); 150 (8); 400 (9); 50 (10); 130 (11); 100 (12); 100 (13) | 1,720 Dr. |
| Accounts Receivable | 1,300 (7) | — | 1,300 Dr. |
| Raw Materials Inventory | 2,400 (5) | 2,400 (6) | 0 |
| Finished Goods Inventory | 3,600 (6) | 3,100 (7) | 500 Dr. |
| Advances to Suppliers | 150 (8) | — | 150 Dr. |
| PPE (excluding land) | 5,700 (3) | — | 5,700 Dr. |
| Land | 150 (4) | — | 150 Dr. |
| **Total Assets** | | | **9,520** |

以 Cash 的 T-account 为例：

| Debit | Credit |
|---:|---:|
| 3,200 | 5,700 |
| 5,100 | 150 |
| 3,000 | 1,600 |
| | 1,200 |
| | 150 |
| | 400 |
| | 50 |
| | 130 |
| | 100 |
| | 100 |
| **11,300** | **9,580** |
| **Ending balance: 1,720 Dr.** | |

### Liabilities（负债）

| Account | Debit postings | Credit postings | Ending Balance |
|---|---|---|---:|
| Short-term Notes Payable | — | 5,100 (2) | 5,100 Cr. |
| Accounts Payable | — | 800 (5) | 800 Cr. |
| **Total Liabilities** | | | **5,900** |

### Stockholders' Equity（股东权益）

| Account | Debit postings | Credit postings | Ending Balance |
|---|---|---|---:|
| Share Capital | — | 3,200 (1) | 3,200 Cr. |
| Dividends | 100 (13) | — | 100 Dr. |

### Revenue（收入）

| Account | Debit postings | Credit postings | Ending Balance |
|---|---|---|---:|
| Sales Revenue | — | 4,300 (7) | 4,300 Cr. |

### Expenses（费用）

| Account | Debit postings | Credit postings | Ending Balance |
|---|---|---|---:|
| Cost of Goods Sold | 3,100 (7) | — | 3,100 Dr. |
| Administrative Expenses | 150 (9) | — | 150 Dr. |
| Selling Expenses | 250 (9) | — | 250 Dr. |
| Research and Development Expenses | 50 (10) | — | 50 Dr. |
| Interest Expense | 130 (11) | — | 130 Dr. |
| Income Tax Expense | 100 (12) | — | 100 Dr. |
| **Total Expenses** | **3,780** | | **3,780 Dr.** |

试算平衡（Trial Balance）：借方余额合计为 9,520 + 100 + 3,780 = 13,400；贷方余额合计为 5,900 + 3,200 + 4,300 = 13,400。

## 4. Income Statement（利润表）

采用多步式利润表（Multi-step Income Statement）。

| Items | Amount (Thousands) |
|---|---:|
| Sales Revenue（销售收入） | 4,300 |
| Less: Cost of Goods Sold（销售成本） | (3,100) |
| **Gross Profit（毛利润）** | **1,200** |
| Operating Expenses（营业费用） | |
| Administrative Expenses | (150) |
| Selling Expenses | (250) |
| Research and Development Expenses | (50) |
| Total Operating Expenses | (450) |
| **Operating Income（营业利润）** | **750** |
| Less: Interest Expense | (130) |
| **Income Before Tax（税前利润）** | **620** |
| Less: Income Tax Expense | (100) |
| **Net Income（净利润）** | **520** |

| Profitability Ratio | Calculation | Result |
|---|---|---:|
| Gross Profit Margin（毛利率） | 1,200 ÷ 4,300 | 27.91% |
| Operating Profit Margin（营业利润率） | 750 ÷ 4,300 | 17.44% |
| Net Profit Margin（净利率） | 520 ÷ 4,300 | 12.09% |

## 5. 会计恒等式验证（Accounting Equation）

期初留存收益为零，期末 Retained Earnings = Net Income − Dividends = 520 − 100 = 420。

| Assets | Amount | Liabilities & Equity | Amount |
|---|---:|---|---:|
| Cash | 1,720 | Short-term Notes Payable | 5,100 |
| Accounts Receivable | 1,300 | Accounts Payable | 800 |
| Inventory | 500 | Share Capital | 3,200 |
| Advances to Suppliers | 150 | Retained Earnings | 420 |
| PPE (excluding land) | 5,700 | | |
| Land | 150 | | |
| **Total Assets** | **9,520** | **Total Liabilities & Equity** | **9,520** |

Assets = Liabilities + Stockholders' Equity，即 9,520 = 5,900 + 3,620，会计恒等式成立。

**补充说明：** 若13笔交易严格按题目顺序发生，第6笔结束后现金余额暂为 −350，意味着存在资金周转缺口。题目没有提供额外融资记录，因此不自行增加融资分录，保留原题数据。期末现金余额仍为 1,720。
