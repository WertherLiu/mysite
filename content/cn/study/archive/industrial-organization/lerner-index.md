---
title: "Lerner’s Formula 与 Lerner’s Index：市场势力的衡量"
slug: lerner-index
date: 2026-12-16
author: 刘亚林
categories: ["经济学"]
---

> 本文为原始笔记。[阅读《产业组织理论》对应章节](/books/industrial-organization/chapters/02-lerner-index.html)

## 1. Lerner’s Index（勒纳指数）

勒纳指数衡量企业价格偏离边际成本的相对程度，是市场势力（Market Power）的一个指标。

`\[\boxed{L=\frac{p-MC}{p}}\]`

当价格等于边际成本时，L = 0；当价格相对边际成本越高时，L 越大。在 p > 0 且 0 ≤ MC ≤ p 的条件下，L 介于 0 与 1 之间。

例如，价格为 200 元、边际成本为 100 元时，L = 0.5。该指数衡量相对于价格的加成（Mark-up），而非企业净利润率，因为固定成本等并未计入。

## 2. 垄断市场（Monopoly）

设逆需求函数为 P(q)，边际成本恒为 c，企业选择产量以最大化利润：

`\[\max_q\ \pi(q)=P(q)q-cq\]`

内部最优解的一阶条件为：

`\[\underbrace{P'(q)q}_{\text{Price Effect}}+\underbrace{P(q)}_{\text{Quantity Effect}}-\underbrace{c}_{\text{Cost Effect}}=0\]`

增加产量会降低所有已售商品的价格（价格效应），同时增加销量收入（数量效应）与生产成本（成本效应）。最优产量使这三种边际效应相互抵消。

根据需求价格弹性 ε(p) = Q'(p)p/Q(p)，以及反函数求导法则，在可微、向下倾斜的需求曲线上，内部最优价格满足：

`\[\frac{p^*-c}{p^*}=-P'(q^*)\frac{q^*}{p^*}=-\frac{1}{\epsilon(p^*)}\]`

即 **Lerner’s Formula（勒纳公式）**，又称逆弹性法则（Inverse Elasticity Rule）：

`\[\boxed{L=\frac{1}{|\epsilon(p^*)|}}\]`

需求相对越缺乏弹性，企业能够获得的最优相对价格加成越大。注意弹性是在最优价格处计算的；若 c > 0，内部最优解必有弹性绝对值大于 1。

### 2.1 三级价格歧视中的应用（Third-degree Price Discrimination）

讲义第 15 页（Example 1.7 和 Takeaway 1.3）将勒纳公式应用于分组定价（Group Pricing）。假设垄断企业可以对不同市场独立定价，且各市场的边际成本均为 c。

对于每个存在内部最优解的市场 i，分别应用逆弹性法则：

`\[\boxed{\frac{p_i-c}{p_i}=\frac{1}{|\epsilon_i(p_i)|}}\]`

**例：美国与欧洲的图书市场（Example 1.7）。** 两个市场的需求均为常弹性需求：

`\[Q_u(p)=p^{-b_u},\qquad Q_e(p)=p^{-b_e},\qquad b_e>b_u\]`

其需求弹性分别为 −b_u 与 −b_e。讲义设边际成本 c > 0；以下内部最优定价公式还需要 b_e > b_u > 1（这是由正边际成本下的利润最大化条件得到的补充限制）。

允许价格歧视时：

`\[\frac{p_u-c}{p_u}=\frac{1}{b_u},\qquad \frac{p_e-c}{p_e}=\frac{1}{b_e}\]`

整理得到：

`\[p_u=\frac{b_u}{b_u-1}c,\qquad p_e=\frac{b_e}{b_e-1}c\]`

因为欧洲市场需求更富有弹性，所以美国市场的最优价格更高。

不允许价格歧视时，企业面对总需求：

`\[Q(p)=p^{-b_u}+p^{-b_e}\]`

总需求弹性为两个市场需求弹性的销量加权平均值：

`\[\epsilon(p)=-b_u\frac{p^{-b_u}}{p^{-b_u}+p^{-b_e}}-b_e\frac{p^{-b_e}}{p^{-b_u}+p^{-b_e}}\]`

设最优统一价格为 p_{nd}，则：

`\[\frac{p_{nd}-c}{p_{nd}}=\frac{1}{b_u\frac{p_{nd}^{-b_u}}{p_{nd}^{-b_u}+p_{nd}^{-b_e}}+b_e\frac{p_{nd}^{-b_e}}{p_{nd}^{-b_u}+p_{nd}^{-b_e}}}\]`

由于总需求弹性的绝对值介于 b_u 和 b_e 之间，而相对价格加成 (p−c)/p 随价格递增，因此：

`\[\boxed{p_e<p_{nd}<p_u}\]`

**一般结论（Takeaway 1.3）：** 当需求并非常弹性需求时，不能脱离价格直接比较弹性。应在共同的最优统一价格处进行比较。在讲义所述的适当条件下（尤其是弹性绝对值随价格递增，且相关最优解存在），有：

`\[|\epsilon_2(p_{nd})|>|\epsilon_1(p_{nd})|\quad\Rightarrow\quad p_2<p_{nd}<p_1\]`

经济学直觉是：价格歧视使企业能够在需求较缺乏弹性的市场提高价格，在需求较富有弹性的市场降低价格。前者的消费者受到损害，后者的消费者获益，但总体消费者剩余及总社会剩余的变化方向并不确定。

相关笔记：[三级价格歧视的福利效应]({{< relref "third-degree-price-discrimination-welfare.md" >}})。

## 3. 古诺寡头市场（Cournot Oligopoly）

假设 N 家企业生产同质产品，同时决定产量。市场总产量为 Q，逆需求为 P(Q)，企业 i 的恒定边际成本为 c_i，市场份额为 s_i。

`\[Q=\sum_{j=1}^{N}q_j,\qquad s_i=\frac{q_i}{Q}\]`

每家企业将其他企业的产量视为给定，选择自身产量：

`\[\max_{q_i}\ \pi_i=P(Q)q_i-c_iq_i\]`

对于正产量的企业，均衡一阶条件为：

`\[P'(Q)q_i+P(Q)-c_i=0\]`

利用市场需求弹性重新整理：

`\[\boxed{L_i=\frac{p-c_i}{p}=-P'(Q)\frac{q_i}{p}=\frac{s_i}{|\epsilon(p)|}}\]`

这是寡头版本的 Lerner’s Formula（讲义式 2.9）。

**经济学直觉：** 在给定市场需求弹性时，市场份额越大的企业，对市场价格的影响越大，其均衡价格加成也越高；给定市场份额，需求越缺乏弹性，价格加成越高。

如果所有企业成本相同且处于对称均衡，则每家企业的市场份额为 1/N：

`\[\boxed{L_i=\frac{1}{N|\epsilon(p)|}}\]`

## 4. 行业价格加成与 HHI

根据市场份额计算行业加权平均勒纳指数，并定义加权平均边际成本：

`\[\bar L=\sum_{i=1}^{N}s_iL_i,\qquad \bar c=\sum_{i=1}^{N}s_ic_i\]`

代入古诺模型中的企业价格加成，得到讲义式（2.11）：

`\[\frac{p-\bar c}{p}=\frac{\sum_{i=1}^{N}s_i^2}{|\epsilon(p)|}\]`

定义赫芬达尔—赫希曼指数（Herfindahl-Hirschman Index, HHI）：

`\[HHI=\sum_{i=1}^{N}(100s_i)^2\]`

于是：

`\[\boxed{\bar L=\frac{HHI}{10000|\epsilon(p)|}}\]`

| 市场结构 | HHI |
|---|---:|
| 垄断 | 10000 |
| 对称双寡头 | 5000 |
| N 家对称企业 | 10000/N |
| 无限多家对称企业（极限） | 0 |

在古诺模型中，给定市场需求弹性，行业集中度越高，行业加权平均价格加成越高。但 HHI 不是市场势力的充分统计量：需求弹性及竞争方式同样重要。

## 5. 完全竞争与伯特兰竞争

完全竞争中，企业是价格接受者（Price Taker）。对具有正产量的内部最优解，利润最大化要求：

`\[p=MC_i,\qquad \boxed{L_i=0}\]`

单个企业面对的需求曲线是水平的（完全弹性），但整个市场的需求弹性通常不是无限大。

在标准对称古诺模型中，若市场需求弹性绝对值不趋于零等适当条件成立，随着企业数量趋于无穷：

`\[N\to\infty,\quad s_i\to0,\quad L_i\to0\]`

同质产品、相同恒定边际成本、没有产能约束的标准伯特兰（Bertrand）竞争中，即使只有两家企业，均衡也可以实现 p = c、L = 0。因此，企业数量并非决定市场势力的唯一因素。

## 6. 统一比较：从垄断到完全竞争

考虑讲义 §2.1.4 的线性逆需求 P(Q) = A − BQ，A > c > 0，B > 0，所有企业的边际成本为 c。

N 家企业的对称古诺均衡为：

`\[q_i^*=\frac{A-c}{B(N+1)},\quad Q^*=\frac{N(A-c)}{B(N+1)},\quad p^*=\frac{A+Nc}{N+1}\]`

由此可进一步推导：

`\[\boxed{L(N)=\frac{A-c}{A+Nc}}\]`

N = 1 时对应垄断；N 增大时，价格与勒纳指数下降，产量上升；N 趋于无穷时，价格趋于边际成本，勒纳指数趋于零。

| 市场结构 | Lerner’s Formula / Index |
|---|---|
| 垄断 | L = 1/abs(ε) |
| 古诺寡头 | L_i = s_i/abs(ε) |
| 对称古诺寡头 | L_i = 1/[N abs(ε)] |
| 古诺行业加权平均 | L̄ = HHI/[10000 abs(ε)] |
| 完全竞争 | L_i = 0 |
| 标准同质产品伯特兰竞争 | L_i = 0 |

表中的 abs(ε) 表示均衡价格处的市场需求弹性绝对值。

**核心区别：** Lerner’s Index 衡量价格相对边际成本的偏离；Lerner’s Formula 则从企业的利润最大化条件出发，解释这种偏离与需求弹性、市场份额及市场结构之间的关系。

相关笔记：[经济学中的弹性（Elasticity）]({{< relref "elasticity.md" >}})。

**参考讲义：** Chen Lyu, *Lecture Notes on Industrial Organization*, November 16, 2026，§1.2.1（式 1.6）、§1.3.1（正文第15页，PDF第14页，Example 1.7、Takeaway 1.3）、§2.1.4、§2.1.6（式 2.9–2.11）、§2.2。完全竞争的一阶条件、一般可微需求下的推导、常弹性需求的显式最优价格与内部解条件及 L(N) 为基于讲义模型的补充整理。
