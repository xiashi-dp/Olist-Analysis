# Olist 巴西电商经营分析与用户增长诊断

## 项目概述
基于 Olist 巴西电商公开数据集，围绕销售增长、用户价值及用户留存等维度开展经营分析，独立完成数据处理、业务诊断与可视化看板开发。

**数据集：** 约 10 万订单、9.9 万客户、11 万支付记录，时间跨度 2016-2018 年

## 分析框架

```
数据获取 → 数据清洗 → 多维度分析 → 业务诊断 → 策略建议
```

## 分析方法与核心发现

| 分析维度 | 方法 | 核心发现 |
|---------|------|---------|
| 销售趋势 | GMV 按月聚合 | 总 GMV R$ 1,359 万，2017 年 11 月达峰值 |
| 用户分层 | RFM 模型 | 复购率仅 3%，高价值用户占比不足 1% |
| 用户留存 | Cohort 分析 | 首月留存率 5.5%，长期留存不足 1% |
| 商品品类 | 销售额排行 | Top 5 品类贡献 40.3% 销售额 |
| 评价分析 | 评分分布 | 平均评分 4.09，好评率 77.1% |
| 支付分析 | 支付方式分布 | 信用卡占 73.9% |

## 项目结构

```
olist-project/
├── notebook/
│   └── Olist_Analysis.ipynb    # 完整分析 Notebook（Python + SQL 双版本）
├── sql/
│   ├── 01_gmv_trend.sql         # GMV 趋势分析
│   ├── 02_rfm_segmentation.sql  # RFM 用户分层
│   ├── 03_category_analysis.sql # 品类分析
│   └── 04_cohort_retention.sql  # 留存分析
├── dashboard/
│   ├── dashboard_preview.png    # Power BI 看板截图
│   └── olist_dashboard.pbix     # Power BI 看板文件
└── README.md
```

## 看板展示

![Power BI 看板截图](dashboard/image.png)

## 工具链

- **SQL**：数据提取与多表关联
- **Python（Pandas、NumPy、Matplotlib）**：数据清洗与统计分析
- **Power BI**：可视化看板开发

## 业务建议

1. **提升复购率**：建立新客 7 天召回机制
2. **唤醒沉睡用户**：对沉睡高价值用户做定向推送召回
3. **优化体验**：关注 1-2 星差评订单，定位配送或商品质量问题
