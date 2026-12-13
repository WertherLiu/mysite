---
title: "会计工作底稿中净利润的填列（Net Income in a Worksheet）"
slug: net-income-worksheet
date: 2026-12-13
author: 刘亚林
categories: ["经济学"]
---

在编制会计工作底稿（Worksheet）时，净利润（Net Income）需要同时填入利润表（Income Statement）的借方和资产负债表（Balance Sheet）的贷方。理解这一规则的关键在于区分工作底稿的借贷平衡与正式会计分录的借贷记账规则。

## 1. 为什么净利润填入利润表的借方？

在工作底稿的利润表部分，收入（Revenues）通常列于贷方，费用（Expenses）通常列于借方。

净利润的计算公式为：

$$
\text{Net Income}=\text{Revenues}-\text{Expenses}
$$

假设一家企业当期收入为 10,000 美元，费用为 7,000 美元，则净利润为 3,000 美元。

| Income Statement | Debit | Credit |
|---|---:|---:|
| Revenues | | 10,000 |
| Expenses | 7,000 | |
| Subtotal（小计） | 7,000 | 10,000 |
| **Net Income** | **3,000** | |
| Total（合计） | 10,000 | 10,000 |

企业盈利时，贷方合计大于借方合计。因此，将净利润填入借方，可以补足两列之间的差额，使利润表部分的借贷金额相等。

**这并不意味着净利润属于费用，也不意味着净利润具有借方余额。** 这里的借方填列仅用于平衡工作底稿。

## 2. 为什么净利润填入资产负债表的贷方？

根据会计恒等式：

$$
\text{Assets}=\text{Liabilities}+\text{Equity}
$$

对于股份公司，净利润会增加留存收益（Retained Earnings），进而增加所有者权益（Equity）。在不考虑其他权益变动的情况下：

$$
\text{Ending Retained Earnings}
=\text{Beginning Retained Earnings}+\text{Net Income}-\text{Dividends}
$$

所有者权益增加的方向为贷方。因此，工作底稿的资产负债表部分需要将净利润填入贷方。

延续上面的例子，假设资产为 20,000 美元，负债为 5,000 美元，尚未计入本期净利润的权益为 12,000 美元，暂不考虑股利及其他权益变动。

| Balance Sheet | Debit | Credit |
|---|---:|---:|
| Assets | 20,000 | |
| Liabilities | | 5,000 |
| Equity（未计入本期净利润） | | 12,000 |
| Subtotal（小计） | 20,000 | 17,000 |
| **Net Income** | | **3,000** |
| Total（合计） | 20,000 | 20,000 |

将净利润填入贷方后，资产负债表部分也实现了借贷平衡。

## 3. 净亏损（Net Loss）的填列方向

如果费用大于收入，企业便出现净亏损。此时利润表部分的借方合计大于贷方合计，需要将净亏损填入贷方以实现平衡；同时，净亏损减少所有者权益，因此在资产负债表部分填入借方。

| 经营结果 | Income Statement | Balance Sheet |
|---|---|---|
| Net Income（净利润） | Debit（借方） | Credit（贷方） |
| Net Loss（净亏损） | Credit（贷方） | Debit（借方） |

## 4. 工作底稿与正式会计分录的区别

在工作底稿中填列净利润并不是一笔正式的会计分录（Journal Entry），不会直接改变总分类账（General Ledger）的账户余额。工作底稿是编制财务报表的辅助工具；收入和费用账户的余额将在后续结账分录（Closing Entries）中结转。

**核心结论：** 净利润填入工作底稿的利润表借方，是为了补足收入与费用之间的差额；填入资产负债表贷方，则是为了体现净利润增加所有者权益的经济含义。因此，课件复习题的正确选项为 D（Income Statement Debit Column and Balance Sheet Credit Column）。

*学习资料：财务会计课程 Chapter 4，课件第 4-15 页。以上金额为说明填列规则而设定的示例。*
