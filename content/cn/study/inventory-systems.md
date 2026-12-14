---
title: "财务会计中的永续盘存制与定期盘存制（Inventory Systems）"
slug: inventory-systems
date: 2026-12-14
author: 刘亚林
categories: ["经济学"]
---

存货核算制度（Inventory Systems）分为永续盘存制（Perpetual Inventory System）和定期盘存制（Periodic Inventory System）。二者的核心区别在于企业何时更新商品存货（Merchandise Inventory）以及何时确认销售成本（Cost of Goods Sold, COGS）。

## 1. 永续盘存制（Perpetual System）

永续盘存制在每次商品购入、销售等交易发生时，持续更新存货及销售成本的账面记录。

### 购入商品

假设企业以现金购入价值 1,000 美元的商品：

| Account | Debit | Credit |
|---|---:|---:|
| Merchandise Inventory | 1,000 | |
| Cash | | 1,000 |

进货运费（Freight-in）增加存货成本，购货退回与折让（Purchase Returns and Allowances）、购货折扣（Purchase Discounts）减少存货成本，均直接影响 Merchandise Inventory 账户。

### 销售商品

假设企业以现金销售一件售价为 500 美元、成本为 300 美元的商品。需要同时记录两笔分录：

| Account | Debit | Credit |
|---|---:|---:|
| Cash | 500 | |
| Sales Revenue | | 500 |
| Cost of Goods Sold | 300 | |
| Merchandise Inventory | | 300 |

前两行确认销售收入，后两行确认销售成本并减少存货。企业因此可以持续获得账面存货余额和累计销售成本。

期末仍需进行实物盘点（Physical Count），核实账面存货与实际存货是否一致，并识别存货损耗及记录错误。

## 2. 定期盘存制（Periodic System）

定期盘存制在会计期间内不逐笔更新存货成本账户，而在期末进行实物盘点，确定期末存货，并据此计算销售成本。

### 购入商品

同样以现金购入价值 1,000 美元的商品：

| Account | Debit | Credit |
|---|---:|---:|
| Purchases | 1,000 | |
| Cash | | 1,000 |

此时使用临时性的 Purchases（购货）账户，而不是 Merchandise Inventory。进货运费、购货退回与折让、购货折扣通常也分别记录在独立账户中。

### 销售商品

同样以现金出售售价为 500 美元、成本为 300 美元的商品：

| Account | Debit | Credit |
|---|---:|---:|
| Cash | 500 | |
| Sales Revenue | | 500 |

销售时仅确认销售收入，不逐笔确认销售成本或冲减存货账户。

### 期末计算销售成本

期末存货数量通过实物盘点确定，再结合存货计价方法确定其金额。销售成本计算公式为：

$$
\begin{aligned}
\text{COGS}={}&\text{Beginning Inventory}\\
&+\text{Net Cost of Purchases}\\
&-\text{Ending Inventory}
\end{aligned}
$$

其中净购货成本等于购货金额减去购货退回、折让和折扣，再加上进货运费。

以课件第 5-9 页为例：

| 项目 | 金额（美元） |
|---|---:|
| Beginning Inventory（期初存货） | 100,000 |
| Purchases, net（净购货成本，按课件简化列示） | 800,000 |
| Goods Available for Sale（可供销售商品成本） | 900,000 |
| Less: Ending Inventory（期末存货） | 125,000 |
| **Cost of Goods Sold（销售成本）** | **775,000** |

$$
\text{COGS}=100{,}000+800{,}000-125{,}000=775{,}000
$$

需要注意，定期盘存制下未被单独识别的存货损耗也可能包含在上述差额中。

## 3. 两种制度的比较

| 比较项目 | 永续盘存制 | 定期盘存制 |
|---|---|---|
| 购货时使用的账户 | Merchandise Inventory | Purchases |
| 销售时确认收入 | 是 | 是 |
| 销售时确认销售成本 | 是 | 否 |
| 销售时减少存货账户 | 是 | 否 |
| 账面存货余额 | 持续更新 | 期末更新 |
| 销售成本 | 逐笔确认 | 期末统一计算 |
| 实物盘点的主要目的 | 核实账面存货 | 确定期末存货 |
| 日常存货管理 | 更便于实时监控 | 账面成本信息相对滞后 |

## 4. 直观案例

假设一家超市期初有 100 瓶饮料，本期购入 80 瓶，销售了 120 瓶，每瓶成本均为 5 元，且不存在存货损耗。

永续盘存制：每卖出一瓶饮料，就减少 5 元存货并确认 5 元销售成本。销售 120 瓶后，累计销售成本为 600 元，账面剩余存货为 300 元。

定期盘存制：期末盘点发现还剩 60 瓶饮料，再倒推出销售成本：

$$
\text{COGS}=(100+80-60)\times5=600
$$

两种制度在此例中得到相同的销售成本与期末存货。在不存在损耗差异且采用相同成本计价结果的条件下，两种制度可以得出相同的结果。

**核心结论：** 永续盘存制通过逐笔交易记录确定账面剩余存货与销售成本；定期盘存制通过期末实物盘点确定剩余存货，再倒推出本期销售成本。

*学习资料：财务会计课程 Chapter 5，课件第 5-8、5-9 页。购销分录及饮料案例为辅助理解而设定的示例。*
