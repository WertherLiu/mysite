---
title: "财务会计中的结账分录（Closing Entries）"
slug: closing-entries
date: 2026-12-14
author: 刘亚林
categories: ["经济学"]
---

结账分录（Closing Entries）是会计循环（Accounting Cycle）期末的一个重要环节。其目的是将收入、费用及收入抵减等临时性账户的余额清零，并将本期净利润或净亏损结转至留存收益（Retained Earnings），为下一会计期间做好准备。

以下结合财务会计课程 Chapter 5 的例题 E5-8 (b)，说明商品销售企业如何进行结账。

## 1. 第一步：结转收入账户

| Account | Debit | Credit |
|---|---:|---:|
| Sales | 350,000 | |
| Income Summary | | 350,000 |

Sales（销售收入）的正常余额在贷方，因此需要借记 Sales 350,000，使其余额归零，同时贷记 Income Summary 350,000。

Income Summary（本期损益汇总账户）是结账过程中使用的临时性账户，用于汇总本期收入、费用及收入抵减项目。完成第一笔分录后，其贷方余额为 350,000。

## 2. 第二步：结转费用及收入抵减账户

| Account | Debit | Credit |
|---|---:|---:|
| Income Summary | 341,600 | |
| Cost of Goods Sold（销售成本） | | 218,600 |
| Freight-out（销货运费） | | 7,000 |
| Insurance Expense（保险费用） | | 12,000 |
| Rent Expense（租金费用） | | 20,000 |
| Salary Expense（工资费用） | | 61,000 |
| Sales Discounts（销售折扣） | | 10,000 |
| Sales Returns（销货退回） | | 13,000 |
| **Total** | **341,600** | **341,600** |

上述各项费用和收入抵减账户的正常余额均在借方，因此需要贷记这些账户，使其余额归零，同时借记 Income Summary。

需要注意，Sales Discounts 和 Sales Returns 虽然与费用一起结转，但它们属于 Contra-revenue Accounts（收入抵减账户），并不是费用账户。Cost of Goods Sold 则属于费用账户，但通常在利润表中与经营费用分开列示。

完成前两笔结账分录后，Income Summary 的 T 型账户如下：

| Debit | Credit |
|---:|---:|
| 341,600 | 350,000 |

其贷方余额为 8,400，代表本期净利润：

$$
\text{Net Income}=350{,}000-341{,}600=8{,}400
$$

如果 Income Summary 在结转收入和费用之后呈现借方余额，则代表本期净亏损（Net Loss）。

## 3. 第三步：将净利润结转至留存收益

| Account | Debit | Credit |
|---|---:|---:|
| Income Summary | 8,400 | |
| Retained Earnings | | 8,400 |

借记 Income Summary 8,400，使其余额归零；贷记 Retained Earnings 8,400，将本期净利润转入留存收益。

Retained Earnings 属于所有者权益（Equity）账户，增加时记在贷方。若本期发生净亏损，则结转方向相反，即借记 Retained Earnings、贷记 Income Summary。

## 4. 结合利润表理解结账分录

将例题中的数据按照多步式利润表（Multiple-step Income Statement）的结构重新列示：

| Income Statement | Amount |
|---|---:|
| Sales（销售总额） | 350,000 |
| Less: Sales Discounts（销售折扣） | 10,000 |
| Less: Sales Returns（销货退回） | 13,000 |
| **Net Sales（净销售收入）** | **327,000** |
| Less: Cost of Goods Sold（销售成本） | 218,600 |
| **Gross Profit（毛利润）** | **108,400** |
| Less: Freight-out | 7,000 |
| Less: Insurance Expense | 12,000 |
| Less: Rent Expense | 20,000 |
| Less: Salary Expense | 61,000 |
| **Total Operating Expenses（经营费用合计）** | **100,000** |
| **Net Income（净利润）** | **8,400** |

净销售收入、毛利润及净利润的计算关系为：

$$
\begin{aligned}
\text{Net Sales}&=350{,}000-10{,}000-13{,}000\\
&=327{,}000\\
\text{Gross Profit}&=327{,}000-218{,}600\\
&=108{,}400\\
\text{Net Income}&=108{,}400-100{,}000\\
&=8{,}400
\end{aligned}
$$

利润表与结账分录反映的是同一经营成果，但用途不同：利润表用于呈现经营成果，结账分录则用于清零临时性账户并结转经营成果。

## 5. 结账前后的账户余额

| 账户 | 结账前余额 | 完成上述三笔分录后的余额 |
|---|---:|---:|
| Sales | 350,000（贷方） | 0 |
| 费用及收入抵减账户 | 341,600（借方） | 0 |
| Income Summary | 0 | 0 |
| Retained Earnings | 原有余额 | 原有余额 + 8,400 |

结账过程可以概括为：收入、费用及收入抵减账户 → Income Summary → Retained Earnings。

收入、费用和收入抵减账户属于临时性账户（Temporary Accounts），需要在期末结账时清零；资产、负债及所有者权益账户则属于永久性账户（Permanent Accounts），其余额继续结转至下一会计期间。

作为一般结账规则的补充，如果企业本期还有股利（Dividends），则通常另作一笔分录，借记 Retained Earnings、贷记 Dividends，将股利账户清零。本课件例题没有涉及股利金额，因此不另行编制该分录。

**核心结论：** 结账的本质是将临时性账户记录的本期经营成果转入永久性账户，使本期净利润或净亏损体现于累积所有者权益之中。结账本身不会产生新的收入、费用或现金流。

*学习资料：财务会计课程 Chapter 5，课件第 5-37 页，例题 E5-8 (b)。利润表对照、T 型账户及股利结转规则为帮助理解结账过程所作的补充。*
