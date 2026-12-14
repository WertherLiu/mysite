---
title: "财务会计中的销货退回与折让（Sales Returns and Allowances）"
slug: sales-returns-allowances
date: 2026-12-14
author: 刘亚林
categories: ["经济学"]
---

销货退回与折让（Sales Returns and Allowances）是商品销售业务中用于记录退货和价格减让的会计科目。理解这一知识点的关键是区分收入抵减与费用，以及理解为何企业不直接冲减 Sales Revenue（销售收入）。

## 1. 销货退回与销货折让的区别

| 概念 | 中文含义 | 经济含义 |
|---|---|---|
| Sales Returns | 销货退回 | 买方将商品退还给卖方 |
| Sales Allowances | 销货折让 | 买方保留商品，但卖方给予一定的价格减让 |

例如，企业以 500 美元的价格出售一件商品，客户收到商品后发现质量问题。若客户退回商品，卖方退还或免除 500 美元货款，则属于销货退回；若客户保留商品，卖方给予 100 美元的价格减让，则属于销货折让。

课件将 Sales Returns and Allowances 称为 Purchase Returns and Allowances 的 “Flipside”（另一面）。同一笔退货或折让交易，从买方角度看是购货退回与折让，从卖方角度看则是销货退回与折让。

## 2. 收入抵减账户（Contra-revenue Account）

Sales Returns and Allowances 是收入抵减账户，其正常余额方向为借方（Debit），与 Sales Revenue 的正常余额方向相反。

| Account | 科目性质 | 正常余额方向 |
|---|---|---|
| Sales Revenue | 收入 | Credit（贷方） |
| Sales Returns and Allowances | 收入抵减 | Debit（借方） |

收入抵减账户并不是费用账户。它的作用是抵减销售收入，以反映企业实际取得或应取得的销售收入净额。

在不考虑销售折扣（Sales Discounts）的情况下：

$$
\begin{aligned}
\text{Net Sales}={}&\text{Sales Revenue}\\
&-\text{Sales Returns and Allowances}
\end{aligned}
$$

## 3. 永续盘存制下的会计分录

假设企业赊销一件售价为 500 美元、成本为 300 美元的商品，采用永续盘存制（Perpetual Inventory System），且客户尚未付款。以下分别讨论退货与折让两种独立情形。

### 销货退回（Sales Return）

客户退回整件商品时，第一笔分录抵减销售收入及应收账款：

| Account | Debit | Credit |
|---|---:|---:|
| Sales Returns and Allowances | 500 | |
| Accounts Receivable | | 500 |

假设退回的商品完好，可以按原成本重新计入存货，则第二笔分录为：

| Account | Debit | Credit |
|---|---:|---:|
| Merchandise Inventory | 300 | |
| Cost of Goods Sold | | 300 |

商品重新成为企业的存货资产，因此需要冲销此前确认的销售成本。若退回商品已受损，则不能机械地按原成本恢复存货价值。

### 销货折让（Sales Allowance）

若客户保留商品，而卖方同意减免 100 美元货款，则会计分录为：

| Account | Debit | Credit |
|---|---:|---:|
| Sales Returns and Allowances | 100 | |
| Accounts Receivable | | 100 |

由于商品没有被退回，因此这笔折让不需要调整 Merchandise Inventory（商品存货）和 Cost of Goods Sold（销售成本）。

## 4. 为什么不直接借记 Sales Revenue？

从净销售收入的计算结果来看，直接借记 Sales Revenue 与通过收入抵减账户核算可以得到相同的净额。但课件指出，直接冲减 Sales Revenue 会掩盖销货退回与折让相对于销售总额的重要性，也可能影响不同会计期间销售总额的比较。

假设一家企业连续两年的经营数据如下：

| 项目 | 第一年（美元） | 第二年（美元） |
|---|---:|---:|
| Sales Revenue（销售总额） | 100,000 | 120,000 |
| Sales Returns and Allowances（销货退回与折让） | 5,000 | 25,000 |
| Net Sales（净销售收入） | 95,000 | 95,000 |
| 销货退回与折让占比 | 5.00% | 20.83% |

销货退回与折让占比的计算公式为：

$$
\text{Returns and Allowances Ratio}
=\frac{\text{Sales Returns and Allowances}}{\text{Sales Revenue}}\times100\%
$$

如果只记录冲减后的销售收入，两年的金额均为 95,000 美元，便难以从销售收入账户本身识别经营结构的变化。

实际上，销售总额增长了 20%，销货退回与折让金额增长了 400%，其占销售总额的比例由 5% 上升至约 20.83%。这可能提示产品质量、客户满意度或销售政策等方面发生变化，但具体原因仍需要进一步分析。

独立设置收入抵减账户有两个主要作用：

- 便于经营分析：衡量销货退回与折让占销售总额的比例。
- 便于跨期比较：区分销售总额的变化与退货、折让产生的影响。

**核心结论：** Sales Returns and Allowances 是正常余额在借方的收入抵减账户，而非费用账户。独立核算能够在正确计算净销售收入的同时，保留具有经济意义的经营信息。

*学习资料：财务会计课程 Chapter 5，课件第 5-28 页。会计分录与跨期比较案例为结合课件所作的学习拓展。*
